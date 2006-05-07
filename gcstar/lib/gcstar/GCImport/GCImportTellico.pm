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
                              3 => 'GCfilms'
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
        my $tellico = $xs->XMLin($xml);
        my $collection = $tellico->{collection};
	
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
    
        $result{title} = $entry->{title} if ref($entry->{title}) ne 'HASH';
        $result{format} = $entry->{medium} if ref($entry->{medium}) ne 'HASH';
        $result{date} = $entry->{year} if ref($entry->{year}) ne 'HASH';

        my $certification = $entry->{certification};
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

        if (ref ($entry->{genres}->{genre}) eq 'ARRAY')
        {
            for my $genre(@{$entry->{genres}->{genre}})
            {
                $result{genre} .= $genre.',';
            }
            $result{type} =~ s/,$//;
        }
        else
        {
            $result{genre} = $entry->{genres}->{genre};
        }

        if (ref ($entry->{nationalitys}->{nationality}) eq 'ARRAY')
        {
            for my $nat(@{$entry->{nationalitys}->{nationality}})
            {
                $result{country} .= $nat.', ';
            }
            $result{country} =~ s/, $//;
        }
        else
        {
            $result{country} = $entry->{nationalitys}->{nationality};
        }

        $result{video} = $entry->{format} if ref($entry->{format}) ne 'HASH';

        if (ref ($entry->{casts}->{cast}) eq 'ARRAY')
        {
            for my $cast(@{$entry->{casts}->{cast}})
            {
                if (ref ($cast->{column}) eq 'ARRAY')
                {
                    $result{actors} .= $cast->{column}->[0];
                    $result{actors} .= ' ('.$cast->{column}->[1].')' if ref($cast->{column}->[1]) ne 'HASH';
                    $result{actors} .= ', ';
                }
                else
                {
                     $result{actors} .= $cast->{column}.', ';
                }
            }
            $result{actors} =~ s/, $//;
        }
        else
        {
            $result{actors} = $entry->{casts}->{cast};
        }

        if (ref ($entry->{directors}->{director}) eq 'ARRAY')
        {
            for my $director(@{$entry->{directors}->{director}})
            {
                $result{director} .= $director.', ';
            }
            $result{director} =~ s/, $//;
        }
        else
        {
            $result{director} = $entry->{directors}->{director};
        }
        
        if (ref ($entry->{languages}->{language}) eq 'ARRAY')
        {
            for my $language(@{$entry->{languages}->{language}})
            {
                $result{audio} .= $language.',';
            }
            $result{audio} =~ s/,$//;
        }
        else
        {
            $result{audio} = $entry->{languages}->{language};
        }
        if (ref ($entry->{subtitles}->{subtitle}) eq 'ARRAY')
        {
            for my $subtitle(@{$entry->{subtitles}->{subtitle}})
            {
                $result{subt} .= $subtitle.',';
            }
            $result{subt} =~ s/,$//;
        }
        else
        {
            $result{subt} = $entry->{subtitles}->{subtitle};
        }

        $result{time} = $entry->{'running-time'} if ref($entry->{'running-time'}) ne 'HASH';
        $result{synopsis} = $entry->{plot} if ref($entry->{plot}) ne 'HASH';
        $result{synopsis} =~ s{(<|&lt;)br/>}{\n}g;

        my $rating = $entry->{rating};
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
        $result{borrower} = 'Unknown' if ($entry->{loaned} eq 'true');
        $result{comment} = $entry->{comments} if ref($entry->{comments}) ne 'HASH';

        #Picture management
        my $imageId = $entry->{cover};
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
            $result{image} = $self->{options}->{parent}->transformPicturePath($fileName);
        }
	    
        return \%result;
	}
}

1;