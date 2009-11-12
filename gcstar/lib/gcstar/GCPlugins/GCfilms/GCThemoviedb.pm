package GCPlugins::GCfilms::GCthemoviedb;

###################################################
#
#  Copyright 2005-2009 Tian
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
use utf8;

use GCPlugins::GCfilms::GCfilmsCommon;

{
    package GCPlugins::GCfilms::GCPluginThemoviedb;
    
    use base 'GCPlugins::GCfilms::GCfilmsPluginsBase';
    use XML::Simple;

    sub parse
    {
        my ($self, $page) = @_;
        return if $page =~ /^<!DOCTYPE html/;
        my $xml;
        my $xs = XML::Simple->new;

        if ($self->{parsingList})
        {
            if ($page !~ m/<movie>Nothing found.<\/movie>/)
            {
                $xml = $xs->XMLin($page, ForceArray => ['movie'], KeyAttr => ['id']);
                my $movie;
            
                foreach $movie ( keys( %{ $xml -> {'movies'} -> {'movie'}} ) )
                {
                    # We only want movies, not series and everything else the api returns
                    if ($xml->{'movies'}->{'movie'}->{$movie}->{'type'} eq "movie")
                        
                    {
                         $self->{itemIdx}++;
                         $self->{itemsList}[$self->{itemIdx}]->{url} = "http://api.themoviedb.org/2.0/Movie.getInfo?id=" .
                                $movie . "&api_key=9fc8c3894a459cac8c75e3284b712dfc";    
                         $self->{itemsList}[$self->{itemIdx}]->{title} = $xml->{'movies'}->{'movie'}->{$movie}->{'name'};
                         # If the release date is missing, it will be returned as an array, so only save the release if
                         # it's not an array
                         if (!ref($xml->{'movies'}->{'movie'}->{$movie}->{'released'}))
                         {
                              $self->{itemsList}[$self->{itemIdx}]->{date} = $xml->{'movies'}->{'movie'}->{$movie}->{'released'};
                         }
                     }
                }
            }
        }
        else
        {
            $xml = $xs->XMLin($page, ForceArray => ['country', 'person', 'category'], KeyAttr => ['id']);
            
            $self->{curInfo}->{title} = $xml->{moviematches}->{movie}->{title};
            $self->{curInfo}->{webPage} = $xml->{moviematches}->{movie}->{url};
            
            # The following fields could be missing from the xml, so we need to check if they're blank
            # (in which case they'll be a array)
            $self->{curInfo}->{synopsis} = $xml->{moviematches}->{movie}->{short_overview}
                if (!ref($xml->{moviematches}->{movie}->{short_overview}));
            $self->{curInfo}->{ratingpress} = $xml->{moviematches}->{movie}->{rating}
                if (!ref($xml->{moviematches}->{movie}->{rating}));
            $self->{curInfo}->{date} = $xml->{moviematches}->{movie}->{release}
                if (!ref($xml->{moviematches}->{movie}->{release}));
            $self->{curInfo}->{time} = $xml->{moviematches}->{movie}->{runtime}." mins"
                if (!ref($xml->{moviematches}->{movie}->{runtime}));
                
            for my $country (@{$xml->{moviematches}->{movie}->{production_countries}->{country}})
            {
                $self->{curInfo}->{country} .= $country->{name}.', ';
            }     
            $self->{curInfo}->{country} =~ s/, $//;
            
            for my $person (@{$xml->{moviematches}->{movie}->{people}->{person}})
            {
                my $name = $person->{name};
                # Strip any blank spaces from start and end of name
                $name =~ s/\s*$//;
                $name =~ s/^\s*//;
                if ($person->{job} eq "director")
                {
                    $self->{curInfo}->{director} .= $name.', ';
                }
                elsif ($person->{job} eq "actor")
                {
                    if ($self->{actorsCounter} < $GCPlugins::GCfilms::GCfilmsCommon::MAX_ACTORS)
                    {
                        push @{$self->{curInfo}->{actors}}, [$name];
                        my $role = $person->{role};
                        $role =~ s/\s*$//;
                        $role =~ s/^\s*//;
                        push @{$self->{curInfo}->{actors}->[$self->{actorsCounter}]}, $role;
                        $self->{actorsCounter}++;
                    }
                }
            }     
            $self->{curInfo}->{director} =~ s/, $//;
            
            for my $category (@{$xml->{moviematches}->{movie}->{categories}->{category}})
            {
                push @{$self->{curInfo}->{genre}}, [$category->{name}];
            }            
            
            for my $poster (@{$xml->{moviematches}->{movie}->{poster}})
            {
                # Fetch either the big original pic, or just the small thumbnail pic
                if ((($self->{bigPics}) && ($poster->{size} eq "original"))
                    || (!($self->{bigPics}) && ($poster->{size} eq "thumb")))
                {
                    if (!$self->{curInfo}->{image})
                    {
                        $self->{curInfo}->{image} = $poster->{content};
                    }
                    elsif (!$self->{curInfo}->{backpic})
                    {
                        $self->{curInfo}->{backpic} = $poster->{content};
                    }
                }
            }   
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
            date => 1,
            director => 0,
            actors => 0,
        };

        return $self;
    }
    
    sub getItemUrl
    {
        my ($self, $url) = @_;
        
        if (!$url)
        {
            # If we're not passed a url, return a hint so that gcstar knows what type
            # of addresses this plugin handles
            $url = "http://www.themoviedb.org";
        }
        elsif (index($url,"api") < 0)
        {
            # Url isn't for the movie db api, so we need to find the movie id
            # and return a url corresponding to the api page for this movie       
            my $found = index(reverse($url),"/");
            if ( $found >= 0 )
            {
                my $id = substr(reverse($url), 0, $found);
                $url = "http://api.themoviedb.org/2.0/Movie.getInfo?id=" .
                    reverse($id) ."&api_key=9fc8c3894a459cac8c75e3284b712dfc";
            }
        }
        return $url;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        return $html;
    }
    
    sub decodeEntitiesWanted
    {
        return 0;
    }

    sub getSearchUrl
    {
		my ($self, $word) = @_;		

		return "http://api.themoviedb.org/2.1/Movie.search/en/xml/9fc8c3894a459cac8c75e3284b712dfc/$word";
    }
    
    sub changeUrl
    {
        my ($self, $url) = @_;
        # Make sure the url is for the api, not the main movie page
        return $self->getItemUrl($url);
    }

    sub getName
    {
        return "The Movie DB";
    }
    
    sub getAuthor
    {
        return 'Zombiepig';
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
    
    sub getSearchCharset
    {
        my $self = shift;
        
        # Need urls to be double character encoded
        return "utf8";
    }

    sub convertCharset
    {
        my ($self, $value) = @_;
        return $value;
    }

    sub getNotConverted
    {
        my $self = shift;
        return [];
    }

}

1;
