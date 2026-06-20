package GCPlugins::GCbooks::GCBookBrainz;

###################################################
#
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
use utf8;

use GCPlugins::GCbooks::GCbooksCommon;

{
    package GCPlugins::GCbooks::GCPluginBookBrainz;

    use base qw(GCPlugins::GCbooks::GCbooksPluginsBase);

    use JSON qw( decode_json );

    sub parse
    {
        my ($self, $page) = @_;
        my $xml;
 
        my $json = decode_json($page);
        (my $bbid = $self->{loadedUrl}) =~ s/.*work=//;
        if ($self->{parsingList})
        {
            if ($json->{searchResult})     # first works
            {
                foreach my $release ( @{$json->{searchResult}} )
                {
                    $self->{itemIdx}++;
                    $self->{itemsList}[$self->{itemIdx}]->{nextUrl} = "https://api.bookbrainz.org/1/edition?work=".$release->{bbid};
                    $self->{itemsList}[$self->{itemIdx}]->{title} = $release->{defaultAlias}->{name};
                }
            }
            elsif ($json->{editions})     # first works
            {
                foreach my $release ( @{$json->{editions}} )
                {
                    $self->{itemIdx}++;
                    $self->{itemsList}[$self->{itemIdx}]->{url} = "https://api.bookbrainz.org/1/author?work=".$bbid;
                    $self->{itemsList}[$self->{itemIdx}]->{title} = $release->{entity}->{defaultAlias}->{name};
                    $self->{itemsList}[$self->{itemIdx}]->{format} = $release->{entity}->{editionFormat};
                    $self->{itemsList}[$self->{itemIdx}]->{pages} = $release->{entity}->{pages};
                    $self->{itemsList}[$self->{itemIdx}]->{editionBBID} = $release->{entity}->{bbid};
                    ($self->{itemsList}[$self->{itemIdx}]->{publication} = $release->{entity}->{releaseEventDate}) =~ s/\+00//;
                    foreach my $publisher ( @{$release->{entity}->{publishers}} )
                    {
                        $self->{itemsList}[$self->{itemIdx}]->{publisher} .= $publisher->{name}.", ";
                    }
                    $self->{itemsList}[$self->{itemIdx}]->{publisher} =~ s/, $//; 
                    if ($release->{entity}->{authorCredits})
                    {
                        foreach my $name ( @{$release->{entity}->{authorCredits}->{names}})
                        {
                            $self->{itemsList}[$self->{itemIdx}]->{authors} .= $name->{name}.", ";
                        }
                        $self->{itemsList}[$self->{itemIdx}]->{authors} =~ s/, $//;
                    } 
                }
            }
        }
        else
        {
            foreach my $field ( ( "title", "format", "publisher", "pages", "publication", "authors" ) )
            {
                $self->{curInfo}->{$field} = $self->{itemsList}[$self->{wantedIdx}]->{$field};
            }
            $self->{curInfo}->{web} = "https://bookbrainz.org/edition/".$self->{itemsList}[$self->{wantedIdx}]->{editionBBID};
            foreach my $release ( @{$json->{authors}} )
            {
                $self->{curInfo}->{authors} .= $release->{entity}->{defaultAlias}->{name}.", "
                   if ($self->{curInfo}->{authors} !~  /$release->{entity}->{defaultAlias}->{name}/);
            }
            $self->{curInfo}->{authors} =~ s/, $//;

        }
    }

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        $self->{hasField} = {
            title => 1,
            authors => 1,
            publication => 1,
            format => 0,
            edition => 0,
        };

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        return $html;
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        return "https://api.bookbrainz.org/1/search?q=$word&type=work&size=50&from=0";
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;

        return $url if $url;
        return "https://musicbrainz.org/";
    }

    sub getNumberPasses
    {
        return 2;
    }

    sub getReturnedFields
    {
        my $self = shift;

        if ($self->{pass} == 1)
        {
            $self->{hasField} = {
                title => 1,
            };
        }
        elsif ($self->{pass} == 2)
        {
            $self->{hasField} = {
                title => 1,
                publisher => 1,
                format => 1
            };
        }
        else
        {
            $self->{hasField} = {
                $self->{seriesField} => 1,
                title  => 1,
                volume => 1,
                $self->{publicationField} => 1,
            };
        }
    }


    sub getCharset
    {
        my $self = shift;

        return 'UTF-8';
    }

    sub getSearchFieldsArray
    {
        return ['title'];
    }

    sub getName
    {
        return 'BookBrainz';
    }

    sub getLang
    {
        return 'EN';
    }

    sub getAuthor
    {
        return 'Kerenoc';
    }
}

1;
