package GCPlugins::GCboardgames::GCtrictrac;

###################################################
#
#  Copyright 2005-2016 Christian Jodar
#  Copyright 2017-2024 Kerenoc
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

use GCPlugins::GCboardgames::GCboardgamesCommon;

{
    package GCPlugins::GCboardgames::GCPlugintrictrac;

    use base qw(GCPlugins::GCboardgames::GCboardgamesPluginsBase);
    use JSON qw( decode_json );

    sub parse
    {
        my ($self, $html) = @_;

        if ($self->{parsingList})
        {
            my $json = decode_json($html);

            for my $item (@{$json->{gameEdition}})
            {
                $self->{itemIdx}++;
                $self->{itemsList}[$self->{itemIdx}]->{url} = "https://trictrac.net/jeu-de-societe/".$item->{slug};
                $self->{itemsList}[$self->{itemIdx}]->{name} = $item->{title};
            }
        }
        else
        {
            HTML::Parser::parse($self,$html);
        }
    }

    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;

        $self->{inside}->{$tagname}++;

        if ($self->{parsingEnded})
        {
            return;
        }

            # Parse the items page here. Basically we do this by seaching for tags which match certain criteria, then preparing to grab
            # the text inside these tags

            if ($tagname eq "meta" && $attr->{itemprop})
            {
                if ($attr->{itemprop} eq 'suggestedMinAge')
                {
                    $self->{curInfo}->{suggestedage} = $attr->{content};
                }
                elsif ($attr->{itemprop} eq 'minValue')
                {
                    $self->{curInfo}->{players} = $attr->{content};
                }
                elsif ($attr->{itemprop} eq 'minValue')
                {
                    $self->{curInfo}->{players} = $attr->{content};
                }
                elsif ($attr->{itemprop} eq 'ratingValue')
                {
                    $self->{curInfo}->{ratingpress} = $attr->{content};
                }
            }
            elsif ($tagname eq "th")
            {
                $self->{isInfo} = 1;
            }
            elsif (($tagname eq "img") && ($attr->{itemprop} eq "image"))
            {
                $self->{curInfo}->{boxpic} = "https://trictrac.net".$attr->{src};
            }
            elsif ($tagname eq 'h1')
            {
                $self->{isTitle} = 1;
            }
            elsif ($tagname eq "div" && $attr->{title} && $attr->{title} eq 'Auteurs')
            {
                $self->{insideDesigner} = 1;
            }
            elsif ($tagname eq "div" && $attr->{title} && $attr->{title} eq 'Artistes')
            {
                $self->{insideIllustrator} = 1;
            }
            elsif ($tagname eq "div" && $attr->{title} && $attr->{title} eq 'Editeurs')
            {
                $self->{insidePublishers} = 1;
            }
            elsif ($tagname eq "summary")
            {
                $self->{insideDescription} = 2;
            }
            elsif (($tagname eq "i") && ($attr->{class} =~ m/ion-clipboard/))
            {
                $self->{isInfo} = 1;
            }
            elsif ($tagname eq "div" && $attr->{class} =~ m/stat mini/)
            {
                $self->{isInfo2} = 1;
            }
            elsif (($tagname eq "a") && ($self->{insideDesigner} eq 1))
            {
                # Append text (and trailing ,) to existing designer field
                $self->{curInfo}->{designedby} .= $attr->{title} .", ";
            }
            elsif (($tagname eq "a") && ($self->{insideIllustrator} eq 1))
            {
                # Append text (and trailing ,) to existing designer field
                $self->{curInfo}->{illustratedby} .= $attr->{title} .", ";
            }
            elsif (($tagname eq "a") && ($self->{insidePublishers} eq 1))
            {
                # Append text (and trailing ,) to existing designer field
                $self->{curInfo}->{publishedby} .= $attr->{title} .", ";
            }
            elsif (($tagname eq "a") && ($attr->{class} =~ m/thumbnail/))
            {
                $self->{insidePictures} = 1;
            }
            elsif (($tagname eq "a") && ($attr->{href} =~ m/jeux-de-la-categorie/))
            {
                $self->{isCategory} = 1;
            }
            elsif ($tagname eq "h5")
            {
                $self->{isRating} = 1;
            }
            elsif (($tagname eq "div") && ($self->{isInfo}))
            {
                $self->{isInfo} = 0;
            }
            elsif ($tagname eq "h4")
            {
                if ($self->{insideDescription} eq 2)
                {
                    $self->{insideDescription} = 0;
                }
                else
                {
                    $self->{insideDescription} = 1;
                }
            }
            elsif ($tagname eq 'br' && $self->{insideDescription} eq 2)
            {
                $self->{curInfo}->{description} .= "\n";
            }
            elsif (($tagname eq 'a') && ($attr->{class} =~ m/radius green/))
            {
                # Extensions
                my $page = $self->loadPage($attr->{href});
                $page = substr($page, index($page,"Ses extensions") );
                $page = substr($page, 0, index($page, 'class="section"'));
                    $page =~ s/&#039;/'/g;
                $page =~ s/&amp;/&/g;
                my $end = 0;
                my $searched = "";
                my $found = index($page,'<div class="item"');
                while ($found > 0)
                {
                    $end = index($page,">",$found);
                    $searched = substr($page, $found, index($page,">",$found));
                    if (!($searched =~ /background/))
                    {
                        $found = index($page,'<a class="header"', $found + 1);
                        $searched = substr($page, $found, index($page,">",$found));
                        $searched =~ /href="(.*?)\s+title="(.*?)">/s ;
                        $self->{curInfo}->{expandedby} .= $2 .',';
                    }
                    $found = index($page,'<div class="item"', $found+1);
                }
            }
            elsif (($tagname eq "img") && ($self->{insidePictures} eq 1))
            {
                return if ($self->{indexPicture} > 4);
                my $pictureName = "photo".$self->{indexPicture};
                $self->{curInfo}->{$pictureName} = $attr->{src};
                $self->{indexPicture}++;
            }
    }

    sub end
    {
        my ($self, $tagname) = @_;
        $self->{inside}->{$tagname}--;
        if ($tagname eq 'span')
        {
            $self->{insideDesigner} = 2 if $self->{insideDesigner};
            $self->{insideIllustrator} = 2 if $self->{insideIllustrator};
            $self->{insidePublishers} = 2 if $self->{insidePublishers};        }
        elsif ($tagname eq "tr")
        {
            # Use regex to strip final , off end of line
            $self->{curInfo}->{designedby} =~ s/(, )$//;
            $self->{curInfo}->{illustratedby} =~ s/(, )$//;
            $self->{curInfo}->{publishedby} =~ s/(, )$//;
            $self->{insideDesigner} = 0;
            $self->{insideIllustrator} = 0;
            $self->{insidePublishers} = 0;
            $self->{insideReleased} = 0;
        }
        elsif (($tagname eq "div") && ($self->{isBoardgame} eq 1))
        {
            $self->{isBoardgame} = 0;
        }
    }

    sub text
    {
        my ($self, $origtext) = @_;

        return if (length($origtext) < 2);

        $origtext =~ s/&#34;/"/g;
        $origtext =~ s/&#179;/3/g;
        $origtext =~ s/\n//g;
        $origtext =~ s/^\s\{2,//;
        #French accents substitution
        #$origtext =~ s/&agrave;/é/;
        #$origtext =~ s/&eacute;/è/;

        return if ($self->{parsingEnded});

        if (!$self->{parsingList})
        {
            # Enleve les blancs en debut de chaine
            $origtext =~ s/^\s+//;
            # Enleve les blancs en fin de chaine
            $origtext =~ s/\s+$//;

            return if ($origtext eq '');

            if ($self->{isTitle} eq 1)
            {
                $self->{curInfo}->{name} = $origtext;
                $self->{isTitle} = 0;
            }
            # fetching information from page
            elsif ($self->{insideDesigner} eq 2)
            {
                $self->{curInfo}->{designedby} = $origtext;
                $self->{insideDesigner} = 0;
            }
            elsif ($self->{insideIllustrator} eq 2)
            {
                $self->{curInfo}->{illustratedby} = $origtext;
                $self->{insideIllustrator} = 0;
            }
            elsif ($self->{insidePublishers} eq 2)
            {
                $self->{curInfo}->{publishedby} = $origtext;
                $self->{insidePublishers} = 0;
            }
            elsif ($self->{insideReleased} eq 1)
            {
                $self->{curInfo}->{released} = $origtext;
            }
            elsif ($self->{insidePlayingTime})
            {
                $origtext =~ s/ *min.*//;
                $self->{curInfo}->{playingtime} = $origtext if $origtext ne "null";
                $self->{insidePlayingTime} = 0
            }
            elsif (($self->{isInfo} eq 1 ) && !($origtext eq "et") && !($origtext eq ","))
            {
               if ($origtext =~ /Auteurs/)
               {
                  $self->{insideDesigner} = 1;
               }
               elsif ($origtext =~ /Illustrateurs/)
               {
                  $self->{insideIllustrator} = 1;
               }
               elsif ($origtext =~ /diteurs/)
               {
                  $self->{insidePublishers} = 1;
               }
               elsif ($origtext =~ m/e de publication/)
               {
                  $self->{insideReleased} = 1;
               }
               elsif ($origtext =~ m/e de partie/)
               {
                      $self->{insidePlayingTime} = 1;
               }
            }
            elsif ($self->{isInfo2} eq 1)
            {
                $self->{infoText} = $origtext;
                $self->{isInfo2} = 2;
            }
            elsif ($self->{isInfo2} eq 2)
            {
                $self->{isInfo2} = 0;
                if ($origtext eq 'Joueurs')
                {
                    if ($self->{infoText} =~ m/(\d+) . (\d+)/)
                    {
                        $self->{curInfo}->{players} = $1.'-'.$2;
                    }
                    elsif ($self->{infoText} =~ m/jusqu'. (\d+)/)
                    {
                        $self->{curInfo}->{players} = $1;
                    }
                    else
                    {
                        $self->{curInfo}->{players} = $self->{infoText};
                    }
                }
                elsif ($origtext =~ 'ge$')
                {
                    $self->{infoText} =~ s/ ans//;
                    if ($self->{infoText} =~ m/(\d+) . (\d+)/)
                    {
                        $self->{curInfo}->{suggestedage} = $1.'-'.$2;
                    }
                    elsif ($self->{infoText} =~ m/(\d+)/)
                    {
                        $self->{curInfo}->{suggestedage} = $1;
                    }
                    else
                    {
                        $self->{curInfo}->{suggestedage} = $self->{infoText};
                    }
                }
                elsif ($origtext =~ 'min' || $origtext =~ 'ans')
                {
                    $self->{isInfo2} = 2;
                }
                elsif ($origtext eq 'Temps de partie')
                {
                    $self->{curInfo}->{playingtime} = $self->{infoText};
                }
            }
            elsif ($self->{isCategory} eq 1)
            {
                $self->{isCategory} = 0;
                $self->{curInfo}->{category} .= $origtext.', ';
            }
            elsif (($self->{isRating} eq 1) && ($origtext =~ m/Note du jeu/))
            {
                $self->{isRating} = 2;
            }
            elsif ($self->{isRating} eq 2)
            {
                $self->{isRating} = 0;
                $self->{curInfo}->{ratingpress} = $origtext;
            }
            elsif ($self->{insideDescription} eq 1 && $origtext =~ m/Description/)
            {
                $self->{insideDescription} = 2;
            }
            elsif ($self->{insideDescription} eq 2)
            {
                $self->{curInfo}->{description} .= $origtext." ";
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

        # Url returned below is the for the search page, where $word is replaced by the search
        return "https://trictrac.net/api/search?queryString=".$word."&categories=game,gameEdition";
        return "https://www.trictrac.net/recherche?search=$word";
        return "https://www.trictrac.net/recherche?type=boardgames&page=1&limit=32&display=default&search=$word";
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;

        return $url if (($url =~ /^http:/) || ($url =~ /^https:/));
        if ($url =~ /^\//)
        {
            return "http://trictrac.net".$url;
        }
        else
        {
            return "http://trictrac.net/".$url;
        }
    }

    sub getName
    {
        return "Tric Trac";
    }

    sub getAuthor
    {
        return 'Florent - Kerenoc';
    }

    sub getLang
    {
        return 'FR';
    }

    sub getDefaultPictureSuffix
    {
        return '.webp';
    }
}

1;
