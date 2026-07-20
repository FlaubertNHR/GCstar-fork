package GCImport::GCImportMyAnimeList;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
#  Copyright 2026 Kerenoc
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
#  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA
#
###################################################

use strict;
use GCImport::GCImportBase;

{
    package GCImport::GCImporterMyAnimeList;

    use base qw(GCImport::GCImportBaseClass);
    
    use XML::Simple;
    
    use GCUtils 'localName';

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);
        
        return $self;
    }

    sub getName
    {
        return "MyAnimeList (.xml)";
    }
    
    sub getOptions
    {
        my $self = shift;
        my @options;
        return \@options;
    }
    
    sub getFilePatterns
    {
       return (['MyAnimeList (.xml)', '.xml']);
    }
    
    #Return supported models name
    sub getModels
    {
        return ['GCTVseries','GCcomics'];
    }

    sub getModelName
    {
        my $self = shift;

        return $self->{importedModel};
    }

    sub wantsFieldsSelection
    {
        return 0;
    }
    
    sub getEndInfo
    {
        return "";
    }
    
    sub getItemsArray
    {
        my ($self, $file) = @_;

        my $xml = XML::Simple->new;
        my $data = $xml->XMLin (localName($file));
    
        my $plugin = $GCPlugins::pluginsMap{$self->{model}->getName}->{MyAnimeList};
        $plugin->{bigPics} = $self->{options}->{parent}->{options}->bigPics;

        my $titleField = $self->{model}->{commonFields}->{title};

        my @result;
        
        my $resultsDialog;

        if ($data->{anime})
        {
            $self->{importedModel} = 'GCTVseries';
            if (ref($data->{anime}) eq 'ARRAY')
            {
                foreach my $anime(@{$data->{anime}})
                {
                    my $item;
            
                    $item->{name} = $anime->{series_title};
                    $item->{rating} = $anime->{my_score};
                    $item->{id} = $anime->{series_animedb_id};
                    push @result, $item;
                }
            }
            else
            {
            	my $item;
                $item->{name} = $data->{anime}->{series_title};
                $item->{rating} = $data->{anime}->{my_score};
                $item->{id} = $data->{anime}->{series_animedb_id};                
                push @result, $item;
            }
        }
        elsif ($data->{manga})
        {
            $self->{importedModel} = 'GCcomics';
            print "[".ref($data->{manga})."]";
            if (ref($data->{manga}) eq 'ARRAY')
            {
                print "Array";
                foreach my $manga(@{$data->{manga}})
                {
                    my $item;
                    $item->{series} = $manga->{manga_title};
                    $item->{id} = $manga->{manga_mangadb_id};
                    push @result, $item;
                }
            }
            else
            {
                my $item;
                $item->{series} = $data->{manga}->{manga_title};
                $item->{id} = $data->{manga}->{manga_mangadb_id};            
                push @result, $item;
            }
        }
        else
        {
            $self->{importedModel} = 'GCerror';
        }
        my @results;
        foreach my $item(@result)
        {
            $plugin->{title} = "id".$item->{id};
            $plugin->{type} = 'load';
            $plugin->{urlField} = $self->{model}->{commonFields}->{url};
            $plugin->{searchField} = $titleField;
            #Initialize what will be pushed in the array
            my $info = {$titleField => "id".$item->{id}};
            
            $self->{options}->{parent}->setWaitCursor($self->{options}->{lang}->{StatusSearch}.' ('.$_.')');
            $plugin->load;

            my $itemNumber = $plugin->getItemsNumber;
            
            if ($itemNumber != 0)
            {
                $plugin->{type} = 'info';
                if (($itemNumber == 1) || ($self->{options}->{first}))
                {
                    $plugin->{wantedIdx} = 0;
                }
                else
                {
                    my $withNext = 0;
                    my @items = $plugin->getItems;
                    $resultsDialog->setWithNext(0);
                    $resultsDialog->setSearchPlugin($plugin);
                    $resultsDialog->setList("titre", @items);
                    $resultsDialog->show;
                    if ($resultsDialog->{validated})
                    {
                        $plugin->{wantedIdx} = $resultsDialog->getItemsIndexes->[0];
                    }
                }
                $info = $plugin->getItemInfo;
                my $title = $info->{$titleField};
                $self->{options}->{parent}->{defaultPictureSuffix} = $plugin->getDefaultPictureSuffix;
                foreach my $field(@{$self->{model}->{managedImages}})
                {
                    $info->{$field} = '' if $info->{$field} eq 'empty';
                    next if !$info->{$field};
                    ($info->{$field}) = $self->{options}->{parent}->downloadPicture($info->{$field}, $title);
                }
                                
                # Add the default value
                my $defaultInfo = $self->{model}->getDefaultValues;
                foreach my $field(keys %$defaultInfo)
                {
                    next if exists $info->{$field};
                    $info->{$field} = $defaultInfo->{$field};
                }
            }
            push @results, $info;
                 	
        }
        return \@result if (!@results);
        return \@results;
    }
}

1;