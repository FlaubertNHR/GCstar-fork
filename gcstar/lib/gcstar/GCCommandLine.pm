package GCCommandLine;

###################################################
#
#  Copyright 2005-2006 Tian
#
#  This file is part of GCstar.
#
#  GCstar is free software; you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.
#
#  GCstar is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with GCstar; if not, write to the Free Software
#  Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
#
###################################################

use strict;

{
    package GCPseudoFrame;
    
    use GCUtils;
    
    sub new
    {
        my ($proto, $options, $lang) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {
                        options => $options,
                        imagePrefix => 'gcstar_',
                        lang => $lang
                    };
        bless ($self, $class);
        
        return $self;
    }

    sub getUniqueImageFileName
    {
        my ($self, $suffix, $itemTitle, $imagesDir) = @_;
    
        $imagesDir ||= $self->{options}->images;
        $imagesDir =~ s+([^/])$+$1/+;
        my $imagePrefix;
        if ($self->{options}->useTitleForPics)
        {
            $imagePrefix = GCUtils::getSafeFileName($itemTitle);
            $imagePrefix .= '_';
        }
        else
        {
            $imagePrefix = $self->{imagePrefix};
        }

        if ( ! -e $imagesDir)
        {
            mkdir($imagesDir);
        }

        my $filePrefix = $imagesDir.$imagePrefix;
        my @tmp_filenames;
        @tmp_filenames = glob $filePrefix.'*.*';
        my $sysPrefix = $filePrefix;
        $sysPrefix =~ s/\\/\\\\/g if ($^O =~ /win32/i);
        my @numbers = sort {$b <=> $a} map {
            /$sysPrefix([0-9]*)\./ && $1;
        } @tmp_filenames;
        my $mostRecent = $numbers[0] || 0;

        my $picture = $filePrefix.$mostRecent.$suffix;

        while (-e $picture)
        {
            $mostRecent++;
            $picture = $filePrefix.$mostRecent.$suffix;
        }
        return $picture;
    }
}

{

    package GCCommandExecution;

    use File::Temp qw/ :POSIX /;
    use File::Basename;
    use GCData;
    use GCDisplay;
    use GCExport;
    use GCImport;
    use GCPlugins;
    use GCModel;

    sub new
    {
        my ($proto, $options, $model, $plugin, $import, $export) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {};
        bless ($self, $class);

        GCPlugins::loadPlugins;
        GCExport::loadExporters;
        $self->{lang} = $GCLang::langs{$options->lang};
        $self->{parent} = new GCPseudoFrame($options, $self->{lang});

        my $modelFactory = new GCModelsCache($self->{parent});
        $self->{model} = $modelFactory->getModel($model);

        $self->{plugin} = $pluginsMap{$model}->{$plugin};

        if ($import)
        {
            foreach (@importersArray)
            {
                if ($_->getName eq $import)
                {
                    $self->{importer} = $_;
                    last;
                }
            }
            $self->{importer}->setModel($self->{model});
        }
        if ($export)
        {
            foreach (@exportersArray)
            {
                if ($_->getName eq $export)
                {
                    $self->{exporter} = $_;
                    last;
                }
            }
            $self->{exporter}->setModel($self->{model});
            $self->{exporter}->setLangName($options->lang);
            $self->{exportOptions} = {
                                         lang => $self->{lang}
                                     };
            foreach (@{$self->{exporter}->getOptions})
            {
                $self->{exportOptions}->{$_->{name}} = $_->{default};
            }
        }

        $self->{toBeRemoved} = [];

        $self->{data} = new GCItems($self->{parent});

        return $self;
    }
    
    sub DESTROY
    {
        my $self = shift;
        
        unlink $_ foreach (@{$self->{toBeRemoved}});
    }
    
    sub load
    {
        my ($self, $title) = @_;
        
        my @data;
        $self->{plugin}->{title} = $title;
        $self->{plugin}->{type} = 'load';
        $self->{plugin}->{urlField} = $self->{model}->{commonFields}->{url};
        $self->{plugin}->load;
        my $itemNumber = $self->{plugin}->getItemsNumber();
        $self->{plugin}->{type} = 'info';
        for (my $i = 0;
                $i < $itemNumber;
                $i++)
        {
            $self->{plugin}->{wantedIdx} = $i;
            my $info = $self->{plugin}->getItemInfo;
            foreach (@{$self->{model}->{managedImages}})
            {
                $info->{$_} = $self->downloadPicture($info->{$_});
            }
            push @data, $info;
        }
        $self->{data}->{itemArray} = \@data;
    }
    
    sub open
    {
        my ($self, $file) = @_;
    }

    sub import
    {
        my ($self, $file) = @_;
    }
    
    sub export
    {
        my ($self, $output, $prefs) = @_;
        my $tmpFile;
        (undef, $tmpFile) = tmpnam;

        $self->{exportOptions}->{parent} = $self->{parent};
        $self->{exportOptions}->{originalList} = $self->{data};
        $self->{exportOptions}->{withPictures} = 1;
        $self->{exportOptions}->{file} = $tmpFile;
        $self->{exportOptions}->{collection} = $tmpFile;
        $self->{exportOptions}->{items} = $self->{data}->{itemArray};
        $self->{exportOptions}->{defaultImage} = $ENV{GCS_SHARE_DIR}.'/no.jpg';
        $self->parsePrefs($prefs, $self->{exportOptions});

        $self->{exporter}->process($self->{exportOptions});

        open IN, $self->{exportOptions}->{file};
        if ($output)
        {
            open OUT, ">$output";
            print OUT $_ while (<IN>);
            close OUT;
        }
        else
        {
            print $_ while (<IN>);
        }
        close $self->{exportOptions}->{file};
        unlink $self->{exportOptions}->{file};
    }

    sub downloadPicture
    {
        my ($self, $pictureUrl) = @_;
    
        my ($name,$path,$suffix) = fileparse($pictureUrl, "\.gif", "\.jpg", "\.jpeg", "\.png");
        (undef, my $picture) = tmpnam;
        $picture .= $suffix;

        my $browser = LWP::UserAgent->new;
        $browser->proxy(['http'], $self->{parent}->{options}->proxy);
        $browser->agent($self->{agent});
        $browser->get($pictureUrl, ':content_file' => $picture);
        push @{$self->{toBeRemoved}}, $picture;
        return $picture;
    }
    
    sub parsePrefs
    {
        my ($self, $prefs, $cont) = @_;
        
        foreach (split /,/, $prefs)
        {
            my @option = split /=>/, $_;
            $option[0] =~ s/^\s*//g;
            $option[0] =~ s/\s*$//g;
            $option[1] =~ s/^\s*//g;
            $option[1] =~ s/\s*$//g;
            $cont->{$option[0]} = $option[1];
        }
    }
}

1;