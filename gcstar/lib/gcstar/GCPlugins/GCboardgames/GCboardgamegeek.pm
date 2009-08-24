package GCPlugins::GCboardgames::GCboardgamegeek;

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

use GCPlugins::GCboardgames::GCboardgamesCommon;

{
    package GCPlugins::GCboardgames::GCPluginboardgamegeek;

    use base qw(GCPlugins::GCboardgames::GCboardgamesPluginsBase);
 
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
          
            if ($tagname eq "boardgame")
            {
                my $url = $attr->{objectid};
                $self->{itemIdx}++;
                $self->{itemsList}[$self->{itemIdx}]->{url} = "http://www.boardgamegeek.com/xmlapi/game/".$url;
                $self->{isInsideResult} = 1;
            }
            if (($tagname eq "name") && ($self->{isInsideResult}))
            {
                $self->{isBoardgame} = 1;
            }
            if (($tagname eq "yearpublished") && ($self->{isInsideResult}))
            {
                $self->{isInsideRelease} = 1;
            }
        }
        else
        {
            if ($tagname eq "boardgame")
            {
                $self->{curInfo}->{web} = "http://boardgamegeek.com/boardgame/".$attr->{objectid};
            }
            elsif (($tagname eq "name") && ($attr->{primary} eq "true"))
            {
                $self->{insideName} = 1;
            }
            elsif ($tagname eq "yearpublished")
            {
		$self->{insideYear} = 1;
            } 
            elsif ($tagname eq "minplayers") 
            {
		$self->{insideMinPlayers} = 1;
            }
            elsif ($tagname eq "maxplayers") 
            {
		$self->{insideMaxPlayers} = 1;
            }
            elsif ($tagname eq "boardgamedesigner") 
            {
		$self->{insideDesigner} = 1;           
            }
            elsif ($tagname eq "boardgameartist") 
            {
		$self->{insideArtist} = 1;           
            }
            elsif ($tagname eq "boardgamepublisher") 
            {
		$self->{insidePublisher} = 1;           
            }
            elsif ($tagname eq "boardgamecategory") 
            {                 
		$self->{insideCategory} = 1;
            }
            elsif ($tagname eq "boardgamemechanic") 
            {                 
		$self->{insideMechanic} = 1;
            }
            elsif ($tagname eq "boardgameexpansion")
            {
		$self->{insideExpansion} = 1;
            }
            elsif ($tagname eq "playingtime")
            {
		$self->{insidePlayingTime} = 1;
            }
            elsif ($tagname eq "age")
            {
		$self->{insideAge} = 1;
            }          
            elsif ($tagname eq "image")
            {
		$self->{insideImage} = 1;
            }
            elsif ($tagname eq "description")
            {
		$self->{insideDescription} = 1;
            }
        }
    }

    sub end
    {
        my ($self, $tagname) = @_;	
        $self->{inside}->{$tagname}--;

	if (($self->{isInsideResult}) && ($tagname eq "boardgame"))
        {
            $self->{isInsideResult} = 0;
        }

        if ($tagname eq "boardgame")
        {
            $self->{curInfo}->{designedby} =~ s/(, )$//;
            $self->{curInfo}->{illustratedby} =~ s/(, )$//;
            $self->{curInfo}->{publishedby} =~ s/(, )$//;
            $self->{curInfo}->{categories} =~ s/(, )$//;
            $self->{curInfo}->{mechanics} =~ s/(, )$//;
            $self->{curInfo}->{expandedby} =~ s/(, )$//;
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
            if ($self->{isBoardgame})
            {
                $self->{itemsList}[$self->{itemIdx}]->{name} = $origtext;
                $self->{isBoardgame} = 0;
            }
            if ($self->{isInsideRelease})
            {
                $self->{itemsList}[$self->{itemIdx}]->{released} = $origtext;
                $self->{isInsideRelease} = 0;
            }
        }
        else
        {
            if ($self->{insideName})
            {
                if ($origtext ne $self->{itemsList}[$self->{wantedIdx}]->{name})
                {
                    # Name returned by boardgamegeek is different to the one the user selected
                    # this means they choose an translated name, so use the name they choose
                    # as the default, and put boardgamegeek's name in as the original (untranslated) name of the game
                    $self->{curInfo}->{name} = $self->{itemsList}[$self->{wantedIdx}]->{name};   
                    $self->{curInfo}->{original} = $origtext;
                }
                else
                {
                    $self->{curInfo}->{name} = $origtext;
                }
                $self->{insideName} = 0;
            }
            elsif ($self->{insideYear})
            {
                $self->{curInfo}->{released} = $origtext;
                $self->{curInfo}->{released} =~ s/([^0-9])//g;
                $self->{insideYear} = 0;
            }
            elsif ($self->{insideAge})
            {
                $self->{curInfo}->{suggestedage} = $origtext;
                $self->{insideAge} = 0;
            }
            elsif ($self->{insideDesigner})
            {
                $self->{curInfo}->{designedby} .= $origtext.', ';
                $self->{insideDesigner} = 0;
            } 
            elsif ($self->{insideArtist})
            {
                $self->{curInfo}->{illustratedby} .= $origtext.', ';
                $self->{insideArtist} = 0;
            }
            elsif ($self->{insidePublisher})
            {
                $self->{curInfo}->{publishedby} .= $origtext.', ';
                $self->{insidePublisher} = 0;
            }
            elsif ($self->{insideMinPlayers})
            {
                $self->{minPlayers} = $origtext;
                $self->{insideMinPlayers} = 0;
            }
            elsif ($self->{insideMaxPlayers})
            {
                $self->{curInfo}->{players} = $self->{minPlayers}."-".$origtext;
                $self->{insideMaxPlayers} = 0;
            }
            elsif ($self->{insidePlayingTime})
            {
                $self->{curInfo}->{playingtime} = $origtext;
                $self->{insidePlayingTime} = 0;
            }
            elsif ($self->{insideCategory})
            {
                $self->{curInfo}->{category} .= $self->capWord($origtext).',';
                $self->{insideCategory} = 0;
            }
            elsif ($self->{insideMechanic})
            {
                $self->{curInfo}->{mechanics} .= $self->capWord($origtext).',';
                $self->{insideMechanic} = 0;
            }
            elsif ($self->{insideExpansion})
            {
                $self->{curInfo}->{expandedby} .= $origtext.',';
                $self->{insideExpansion} = 0;
            }
            elsif ($self->{insideImage})
            {
                $self->{curInfo}->{boxpic} .= $origtext;
                $self->{insideImage} = 0;
            }
            elsif ($self->{insideDescription})
            {
                $self->{curInfo}->{description} = $origtext;
                $self->{insideDescription} = 0;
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
            name => 1,
            released => 1,
        };

        $self->{isBoardgame} = 0;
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
                # Quick and dirty fixes because the bgg api struggles with some words.
                $word =~ s/the\+/\+/ig;
                $word =~ s/\+and+/\+/g;
                $word =~ s/\+of\+/\+/g;
		return "http://www.boardgamegeek.com/xmlapi/search?search=$word";
    }
    
    sub getItemUrl
    {
		my ($self, $url) = @_;
		
		return $url if $url =~ /^http:/;
		return "http://www.boardgamegeek.com".$url;
    }

    sub getName
    {
        return "Board Game Geek";
    }
    
    sub getAuthor
    {
        return 'Zombiepig';
    }

    sub isPreferred
    {
        return 1;
    }
    
    sub getLang
    {
        return 'EN';
    }
    
    
}

1;
