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
        $self->{parent} = 
        {
            options => $options
        };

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
        }

        return $self;
    }
    
    sub load
    {
        my ($self, $title) = @_;
        
        $self->{data} = [];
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
            push @{$self->{data}}, $info;
        }
        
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
        my ($self, $output) = @_;
        my $tmpFile;
        (undef, $tmpFile) = tmpnam;

        my $exportOptions = {};
        $exportOptions->{withPictures} = 0;
        $exportOptions->{file} = $tmpFile;
        $exportOptions->{collection} = $tmpFile;
        $exportOptions->{items} = $self->{data};
        $exportOptions->{defaultImage} = $ENV{GCS_SHARE_DIR}.'/no.jpg';
        $self->{exporter}->process($exportOptions);

        open IN, $tmpFile;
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
        close $tmpFile;
        unlink $tmpFile;
        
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
        return $picture;
    }
}

1;