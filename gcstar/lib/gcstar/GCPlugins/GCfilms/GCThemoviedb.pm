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

    use base qw(GCPlugins::GCfilms::GCfilmsPluginsBase);
 
    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;
	
        $self->{inside}->{$tagname}++;

        if ($self->{parsingEnded})
        {
            return;
        }
        
        if ($self->{parsingList})
        {
          
            if ($tagname eq "movie")
            {
                $self->{itemIdx}++;
                $self->{isInsideResult} = 1;
            }
            if (($tagname eq "title") && ($self->{isInsideResult}))
            {
                $self->{isFilm} = 1;
            }
            if (($tagname eq "release") && ($self->{isInsideResult}))
            {
                $self->{isInsideRelease} = 1;
            }
            if (($tagname eq "id") && ($self->{isInsideResult}))
            {
                $self->{isInsideID} = 1;
            }

        }
        else
        {
            if ($tagname eq "title")
            {
                $self->{insideName} = 1;
            }
            elsif (($tagname eq "url") && (!$self->{urlStored}))
            {
                $self->{insideURL} = 1;
            }
            elsif ($tagname eq "release")
            {
		$self->{insideRelease} = 1;
            } 
            elsif ($tagname eq "short_overview") 
            {
		$self->{insideDescription} = 1;
            }
            elsif ($tagname eq "runtime") 
            {
		$self->{insideRuntime} = 1;
            }
            elsif (($tagname eq "poster") && ($attr->{size} eq "cover") && (!$self->{coverStored})) 
            {
		$self->{insideCover} = 1;           
            }
            elsif (($tagname eq "person") && ($attr->{job} eq "director"))
            {
		$self->{insideDirector} = 1;           
            }
            elsif (($tagname eq "name") && ($self->{insideDirector}))
            {
		$self->{insideDirectorName} = 1;           
		$self->{insideDirector} = 0;           
            }
            elsif ($tagname eq "country")
            {
		$self->{insideCountry} = 1;           
            }
            elsif (($tagname eq "name") && ($self->{insideCountry}))
            {
		$self->{insideCountryName} = 1;           
		$self->{insideCountry} = 0;           
            }
            elsif (($tagname eq "person") && ($attr->{job} eq "actor"))
            {
		$self->{insideActor} = 1;           
            }
            elsif (($tagname eq "name") && ($self->{insideActor}))
            {
		$self->{insideActorName} = 1;                    
            }
            elsif (($tagname eq "role") && ($self->{insideActor}))
            {
		$self->{insideRole} = 1;                    
            }
        }
    }

    sub end
    {
        my ($self, $tagname) = @_;	
        $self->{inside}->{$tagname}--;

	if (($self->{isInsideResult}) && ($tagname eq "movie"))
        {
            $self->{isInsideResult} = 0;
        }

        if ($tagname eq "movie")
        {
            $self->{curInfo}->{director} =~ s/(, )$//;
            $self->{curInfo}->{country} =~ s/(, )$//;
        }

        if ($tagname eq "person")
        {
            $self->{insideActor} = 0;                   
        }
    }

    sub text
    {
        my ($self, $origtext) = @_;
        
        $origtext =~ s/&#34;/"/g;
        $origtext =~ s/&#179;/3/g;
        $origtext =~ s/&#[0-9]*;//g;
        $origtext =~ s/\n//g;

        return if ($self->{parsingEnded});
        
        if ($self->{parsingList})
        {
            if ($self->{isFilm})
            {
                $self->{itemsList}[$self->{itemIdx}]->{title} = $origtext;
                $self->{isFilm} = 0;
            }
            if ($self->{isInsideRelease})
            {
                $self->{itemsList}[$self->{itemIdx}]->{date} = $origtext;
                $self->{isInsideRelease} = 0;
            }
            if ($self->{isInsideID})
            {
                $self->{itemsList}[$self->{itemIdx}]->{url} = "http://api.themoviedb.org/2.0/Movie.getInfo?id=$origtext&api_key=9fc8c3894a459cac8c75e3284b712dfc";
                $self->{isInsideID} = 0;
            }
        }
        else
        {
            if ($self->{insideName})
            {
                $self->{curInfo}->{title} = $origtext;
                $self->{insideName} = 0;
            }
            elsif ($self->{insideURL})
            {
                $self->{curInfo}->{webPage} = $origtext;
                $self->{insideURL} = 0;
                $self->{urlStored} = 1; 
            }
            elsif ($self->{insideRelease})
            {
                $self->{curInfo}->{date} = $origtext;
                $self->{insideRelease} = 0;
            }
            elsif ($self->{insideDescription})
            {
                $self->{curInfo}->{synopsis} = $origtext;
                $self->{insideDescription} = 0;
            }
            elsif ($self->{insideRuntime})
            {
                $self->{curInfo}->{time} = "$origtext min.";
                $self->{insideRuntime} = 0;
            } 
            elsif ($self->{insideDirectorName})
            {
                $self->{curInfo}->{director} .= $origtext.', ';
                $self->{insideDirectorName} = 0;
            }
            elsif ($self->{insideCountryName})
            {
                $self->{curInfo}->{country} .= $origtext.', ';
                $self->{insideCountryName} = 0;
            }
            elsif ($self->{insideActorName})
            {
                push @{$self->{curInfo}->{actors}}, [$origtext]
                    if ($self->{actorsCounter} < $GCPlugins::GCfilms::GCfilmsCommon::MAX_ACTORS);
                $self->{actorsCounter}++;
                $self->{insideActorName} = 0;
            }
            elsif ($self->{insideRole})
            {
                # As we incremented it above, we have one more chance here to add a role
                # Without <= we would skip the role for last actor
                push @{$self->{curInfo}->{actors}->[$self->{actorsCounter} - 1]}, $origtext
                    if ($self->{actorsCounter} <= $GCPlugins::GCfilms::GCfilmsCommon::MAX_ACTORS);
                $self->{insideRole} = 0;
            }
            elsif ($self->{insideCover})
            {
                $self->{curInfo}->{image} = $origtext;
                $self->{insideCover} = 0;
                $self->{coverStored} = 1; 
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

        $self->{isMovie} = 0;
        $self->{curName} = undef;
        $self->{curUrl} = undef;

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;
        
        $self->{parsingEnded} = 0;
        
        $html =~ s/"&#34;/'"/g;
        $html =~ s/&#34;"/"'/g;
        $html =~ s//'/g;
        $html =~ s//.../g;
        $html =~ s|</a></b><br>|</a><br>|;
             
        return $html;
    }

    sub getSearchUrl
    {
		my ($self, $word) = @_;
		return "http://api.themoviedb.org/2.0/Movie.search?title=$word&api_key=9fc8c3894a459cac8c75e3284b712dfc";
    }
    
    sub getItemUrl
    {
		my ($self, $url) = @_;
		
		return $url if $url =~ /^http:/;
		return "http://www.themoviedb.org".$url;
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
    
    
}

1;
