package GCPlugins::GCstar::GCMyAnimeListCommon;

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

use GCPlugins::GCPluginsBase;

{
    package GCPlugins::GCstar::GCMyAnimeListCommon;

    use base 'GCPlugins::GCPluginsBase';

    use GCUtils;

    sub start
    {
        my ( $self, $tagname, $attr, $attrseq, $origtext ) = @_;
        
        if ($self->{parsingList})
        {
        	if ($tagname eq 'div' && $attr->{class} && $attr->{class} eq "title")
        	{
                $self->{itemIdx}++;
                # $self->{itemsList}[$self->{itemIdx}]->{url} = "https://www.adlibris.com" . $attr->{href};
                $self->{isTitle} = 1 ;        		
        	}
        	elsif ($self->{isTitle} && $tagname eq 'a')
        	{
        		$self->{itemsList}[$self->{itemIdx}]->{url} = $attr->{href};
        	}
        }
        else
        {
        	if ($tagname eq 'h1' && $attr->{class} && $attr->{class} =~ /title-name/)
        	{
        		$self->{isTitle} = 1;
        	}
        	elsif ($tagname eq 'p' && $attr->{itemprop} && $attr->{itemprop} eq 'description')
        	{
        		$self->{isDescription} = 1;
        	}
        	elsif ($self->{isDescription} && $tagname eq 'div')
        	{
        		$self->{isDescription} = 0;
        	}
        	elsif ($tagname eq 'div' && $attr->{class} && $attr->{class} =~ /score-label/)
        	{
        		$self->{isRating} = 1;
        	}
        	elsif ($tagname eq 'h2')
        	{
        		$self->{isInformation} = 'searching';
        	}
        	elsif ($self->{isInformation} =~ /(Genres|Themes|Demographic)/ && $tagname eq 'a' && $attr->{title})
        	{
        		$self->{curInfo}->{genre} .= $attr->{title}.",";
        	}
        	elsif ($tagname eq 'img' && $attr->{itemprop} && $attr->{itemprop} eq 'image')
        	{
        		$self->{curInfo}->{image} = $attr->{'data-src'};
        	}
        	elsif ($tagname eq 'td' && $attr->{class} && $attr->{class} =~ /episode-number/)
        	{
        		$self->{episodeNumber} = $attr->{'data-raw'} if ($attr->{'data-raw'});
        	}
        }
    }

    sub end
    {
        my ( $self, $tagname ) = @_;
        
        if ($tagname eq 'div' && $self->{isInformation})
        {
        	$self->{isInformation} = 'info';
        }
        elsif ($tagname eq 'table')
        {
        	$self->{episodeNumber} = -1;
        }
        elsif ($tagname eq 'h2' && $self->{isInformation} && $self->{isInformation} ne 'info')
        {
        	$self->{isInformation} = undef;
        }
    }
    
    sub text
    {
        my ( $self, $origtext ) = @_;
        $origtext =~ s/^\s+//;
        $origtext =~ s/\s+$//;
        $origtext =~ s/\n*//g;

        return if ( $origtext eq '' );
        
        if ($self->{parsingList} && $self->{isTitle})
                
        {
        	$self->{itemsList}[$self->{itemIdx}]->{$self->{titleField}} = $origtext;
        	$self->{isTitle} = 0;
        }
        else
        {
        	if ($self->{isTitle})
        	{
                $self->{curInfo}->{$self->{seriesField}} = $origtext;
                $self->{isTitle} = 0;
        	}
        	elsif ($self->{isDescription})
        	{
        		$self->{curInfo}->{synopsis} .= $origtext;
        	}
        	elsif ($self->{isRating})
        	{
        		$self->{curInfo}->{ratingpress} = $origtext;
        		$self->{isRating} = 0;
        	}
            elsif ($self->{isInformation} eq 'searching' && $origtext eq 'Information')
            {
                $self->{isInformation} = 'info';
            }    	
        	elsif ($self->{isInformation} eq 'info')
        	{
        		$self->{isInformation} = $origtext;
        	}
            elsif ($self->{isInformation} =~ /Premiered/)
            {
                ($self->{curInfo}->{firstaired} = $origtext) =~ s/[^0-9]*(\d+).*/$1/;
            }
            elsif ($self->{isInformation} =~ /Duration/)
            {
                ($self->{curInfo}->{time} = $origtext) =~ s/(\d+).*/$1/;
            }
            elsif ($self->{isInformation} =~ /Rating/)
            {
                ($self->{curInfo}->{ages} = $origtext) =~ s/[^0-9]*(\d+).*/$1/;
            }
            elsif ($self->{isInformation} =~ /Episodes/ && ! $self->{curInfo}->{synopsis})
            {
                $self->{curInfo}->{synopsis} = $origtext." episodes\n";
                $self->{curInfo}->{nextUrl} = $self->{loadedUrl}."/episode"
                    if ($self->{loadedUrl} !~ /\/episode/);
            }
            elsif ($self->{episodeNumber} >= 0)
            {
            	if ($origtext eq 'Vote')
            	{
            		$self->{episodeNumber} = -1;
            	}
            	else
            	{
            		$self->{curInfo}->{episodes}[$self->{episodeNumber}-1] .= $origtext."\n"
            	       if ($origtext ne $self->{episodeNumber});
            	}
            }
        }
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;

        return "https://myanimelist.net/" if ! $url;
        return $url;
    }

    sub preProcess
    {
        my ($self, $html) = @_;
        
        $self->{episodeNumber} = -1;

        return $html;
    }

    sub decodeEntitiesWanted
    {
        return 0;
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        my $category = "manga";
        $category = "anime" if ($self->{searchType} eq 'tvseries');
        return "https://myanimelist.net/anime.php?q=$word&cat=$category";
    }

    sub getNumberPasses
    {
        my $self = shift;

        return(1);
    }

    sub getReturnedFields
    {
        my $self = shift;

        if ($self->{pass} == 1 && $self->{searchType} eq 'tvseries')
        {
            $self->{hasField} = {
                $self->{titleField} => 1,
                firstaired => 1,
            };
        }
        elsif ($self->{pass} == 2 && $self->{searchType} eq 'tvseries')
        {
            $self->{hasField} = {
                series => 1,
                season => 1,
                firstaired => 1,
            };
        }
        else
        {
            $self->{hasField} = {
	            title => 1,
	            authors => 1,
	            publication => 0,
	            format => 1,
	            edition => 0,
            };
        }
    }

    sub changeUrl
    {
        my ($self, $url) = @_;
        # Make sure the url is for the api, not the main movie page
        return $self->getItemUrl($url);
    }

    sub getName
    {
        return "MyAnimeList";
    }

    sub getAuthor
    {
        return 'Kerenoc';
    }

    sub siteLanguage
    {
        my $self = shift;

        return 'en-US';
    }

    sub getLang
    {
        return 'EN';
    }

    sub getCharset
    {
        my $self = shift;

        return "UTF-8";
    }
}

1;
