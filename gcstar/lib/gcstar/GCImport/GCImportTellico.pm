package GCImport::GCImportTellico;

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
use GCImport::GCImportBase;

{
    package GCImport::GCImporterTellico;

    use base qw(GCImport::GCImportBaseClass);
    use File::Spec;
 
    eval "use XML::Simple"; my $hasXmlSimple = $@ ? 0 : 1;    
    eval "use Archive::Zip"; my $hasZip = $@ ? 0 : 1;
    eval "use MIME::Base64"; my $hasBase64 = $@ ? 0 : 1;

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        $self->{errors} = '';

        $self->{errors} .= "XML::Simple\n" if (!$hasXmlSimple);
        $self->{errors} .= "Archive::Zip\n" if (!$hasZip);
        $self->{errors} .= "Mime::Base64\n" if (!$hasBase64);

        # Associate a Tellico type to a GCstar model
        $self->{models} = {
                              3 => 'GCfilms',
                              11 => 'GCgames'
                          };

        return $self;
    }

    sub getName
    {
        return "Tellico (.tc)";
    }
    
    sub getOptions
    {
        my $self = shift;
        my @options;
        return \@options;
    }
    
    sub getFilePatterns
    {
        my $self = shift;
    
        return (['Tellico Format (.tc)', '*.tc'], ['Tellico XML (.xml)', '*.xml']);
    }
    
    sub getModelName
    {
        my $self = shift;
        
        return $self->{extractedModel};
    }
    
    sub wantsFieldsSelection
    {
        return 0;
    }
    
    sub getEndInfo
    {
        my $self = shift;
    
        return $self->{parsingError};
    }
    
    sub getItemsArray
    {
        my ($self, $file) = @_;

        my @result;
    	
    	my $xml;
    	
    	# File type is based on suffix
    	# T is for Tellico (zipped file)
    	# X is for XML
    	$self->{type} = ($file =~ m/tc$/) ? 'T' : 'X';
    	#Then we test to be sure
    	$self->{zip} = Archive::Zip->new($file);
    	
        #First we uncompress file
        if (($self->{type} eq 'T') && ($self->{zip}))
        {
            $xml = $self->{zip}->contents('tellico.xml');
        }
        else
        {
            open XML, $file;
            $xml = do {local $/; <XML>};
            close XML;
        }
	
	    #Then we parse XML data
        my $xs = XML::Simple->new;
        my $tellico = $xs->XMLin($xml,
                                 SuppressEmpty => '',
                                 ForceArray => 1);
        my $collection = $tellico->{collection}->[0];
	
    	$self->{extractedModel} = $self->{models}->{$collection->{type}};
        #We check we know this model
        if (! $self->{extractedModel})
        {
            $self->{parsingError} = $self->getLang->{NotSupported};
            return \@result;
        }
	    
        my %tmpMap;
        # If there are no ids, we have an array in $collection
        if (ref ($collection->{entry}) eq 'ARRAY')
        {
            my $i = 0;
            #Then we prepare a map
            foreach (@{$collection->{entry}})
            {
                $tmpMap{$i} = $_;
                $i++;
            }
        }
        else
        {
            %tmpMap = %{$collection->{entry}};
        }
	    #Loop on entries
	    my $i = 0;

	    my $methodName = 'get'.$self->{model}->getName.'Item';
	    
        while (my ($id, $entry) = each (%tmpMap))
        {
            $result[$i] = $self->$methodName($entry, $collection);
            $i++;
        }
	    
        return \@result;

    }

    sub getGCfilmsItem
    {
        my ($self, $entry, $collection) = @_;
        
        my %result;
    
        $result{title} = $entry->{title}->[0];
        $result{format} = $entry->{medium}->[0];
        $result{date} = $entry->{year}->[0];
        my $certification = $entry->{certification}->[0];
        if ($certification eq 'U (USA)')
        {
            $result{age} = 1;
        }
        elsif ($certification eq 'G (USA)')
        {
            $result{age} = 2;
        }
        elsif ($certification eq 'PG (USA)')
        {
            $result{age} = 5;
        }
        elsif ($certification eq 'PG-13 (USA)')
        {
            $result{age} = 13;
        }
        elsif ($certification eq 'R (USA)')
        {
            $result{age} = 17;
        }
        $result{genre} = {'line' => []};
        for my $genre(@{$entry->{genres}->[0]->{genre}})
        {
            push @{$result{genre}->{line}}, {'col' => [$genre]};
        }
        $result{country} = {'line' => []};
        for my $nat(@{$entry->{nationalitys}->[0]->{nationality}})
        {
            push @{$result{country}->{line}}, {'col' => [$nat]};
        }
    
        $result{video} = $entry->{format}->[0];
    
        for my $cast(@{$entry->{casts}->[0]->{cast}})
        {
            $result{actors} .= $cast->{column}->[0];
            $result{actors} .= ' ('.$cast->{column}->[1].')' if $cast->{column}->[1];
            $result{actors} .= ', ';
        }
        $result{actors} =~ s/, $//;
    
        for my $director(@{$entry->{directors}->[0]->{director}})
        {
            $result{director} .= $director.', ';
        }
        $result{director} =~ s/, $//;
        
        $result{audio} = {'line' => []};
        for my $language(@{$entry->{languages}->[0]->{language}})
        {
            push @{$result{audio}->{line}}, {'col' => [$language]};
        }

        $result{subt} = {'line' => []};
        for my $subtitle(@{$entry->{subtitles}->[0]->{subtitle}})
        {
            push @{$result{subt}->{line}}, {'col' => [$language]};
        }
        $result{subt} =~ s/,$//;
    
        $result{time} = $entry->{'running-time'}->[0];
        $result{synopsis} = $entry->{plot}->[0];
        $result{synopsis} =~ s{(<|&lt;)br/>}{\n}g;
    
        my $rating = $entry->{rating}->[0];
        if ($rating =~ /^5/)
        {
            $result{rating} = 10;
        }
        elsif ($rating =~ /^4/)
        {
            $result{rating} = 7;
        }
        elsif ($rating =~ /^2/)
        {
            $result{rating} = 3;
        }
        elsif ($rating =~ /^1/)
        {
            $result{rating} = 0;
        }
        else #if ($rating =~ /^3/) || ($rating == undef)
        {
            $result{rating} = 5;
        }
    
        #$result{borrower} = 'none' if (! $entry->{loaned});
        $result{borrower} = 'Unknown' if ($entry->{loaned}->[0] eq 'true');
        $result{comment} = $entry->{comments}->[0];
    
        #Picture management
        $result{image} = $self->getPicture($collection, $entry->{cover}->[0]);
        
        return \%result;
    }
	
    sub getGCgamesItem
    {
        my ($self, $entry, $collection) = @_;
        
        my %result;
    
        $result{name} = $entry->{title}->[0];
        $result{platform} = $entry->{platform}->[0];
        $result{released} = $entry->{year}->[0];
        for my $genre(@{$entry->{genres}->[0]->{genre}})
        {
            $result{genre} .= $genre.',';
        }
        $result{type} =~ s/,$//;
        for my $nat(@{$entry->{nationalitys}->[0]->{nationality}})
        {
            $result{country} .= $nat.', ';
        }
        $result{country} =~ s/, $//;
    
        $result{video} = $entry->{format}->[0];
    
        for my $cast(@{$entry->{casts}->[0]->{cast}})
        {
            $result{actors} .= $cast->{column}->[0];
            $result{actors} .= ' ('.$cast->{column}->[1].')' if $cast->{column}->[1];
            $result{actors} .= ', ';
        }
        $result{actors} =~ s/, $//;
    
        for my $director(@{$entry->{directors}->[0]->{director}})
        {
            $result{director} .= $director.', ';
        }
        $result{director} =~ s/, $//;
        
        for my $language(@{$entry->{languages}->[0]->{language}})
        {
            $result{audio} .= $language.',';
        }
        $result{audio} =~ s/,$//;

        for my $subtitle(@{$entry->{subtitles}->[0]->{subtitle}})
        {
            $result{subt} .= $subtitle.',';
        }
        $result{subt} =~ s/,$//;
    
        $result{time} = $entry->{'running-time'}->[0];
        $result{synopsis} = $entry->{plot}->[0];
        $result{synopsis} =~ s{(<|&lt;)br/>}{\n}g;
    
        my $rating = $entry->{rating}->[0];
        if ($rating =~ /^5/)
        {
            $result{rating} = 10;
        }
        elsif ($rating =~ /^4/)
        {
            $result{rating} = 7;
        }
        elsif ($rating =~ /^2/)
        {
            $result{rating} = 3;
        }
        elsif ($rating =~ /^1/)
        {
            $result{rating} = 0;
        }
        else #if ($rating =~ /^3/) || ($rating == undef)
        {
            $result{rating} = 5;
        }
    
        #$result{borrower} = 'none' if (! $entry->{loaned});
        $result{borrower} = 'Unknown' if ($entry->{loaned}->[0] eq 'true');
        $result{comment} = $entry->{comments}->[0];
    
        #Picture management
        $result{image} = $self->getPicture($collection, $entry->{cover}->[0]);
        
        return \%result;
    }
	
    sub getPicture
    {
        my ($self, $collection, $imageId) = @_;
	   
	    my $result = undef;
        if ($imageId && (ref($imageId) ne 'HASH'))
        {
            (my $suffix = $imageId) =~ s/.*?(\.[^.]*)$/$1/;
            my $fileName = $self->{options}->{parent}->getUniqueImageFileName($suffix);
            if ((exists $collection->{images}->{image}->{$imageId}) &&
                (exists $collection->{images}->{image}->{$imageId}->{content}))
            {
                # Picture is embedded
                my $data = MIME::Base64::decode_base64($collection->{images}->{image}->{$imageId}->{content});
                open PIC, ">$fileName";
                print PIC $data;
                close PIC;
            }
            else
            {
                if ($self->{type} eq 'T')
                {
                    # Only zipped file may have external pictures
                    my $picName = 'images/'.$imageId;
                    $self->{zip}->extractMember($picName, $fileName);
                }
                else
                {
                    $fileName = '';
                }
            }
            $result = $self->{options}->{parent}->transformPicturePath($fileName);
        }
        return $result;
	}
}




1;