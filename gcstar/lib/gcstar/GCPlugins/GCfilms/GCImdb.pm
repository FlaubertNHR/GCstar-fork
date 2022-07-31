package GCPlugins::GCfilms::GCImdb;

###################################################
#
#  Features:
#  + Multiple directors separated by comma
#  + Multiple countries separated by comma
#  + Correct URL in case of redirection
#  + Fetches Original Title
#
###################################################
#
#  Copyright 2005-2014 Christian Jodar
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

use GCPlugins::GCfilms::GCfilmsCommon;

{
    package GCPlugins::GCfilms::GCPluginImdb;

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
            if ($tagname eq "table" && $attr->{class} eq "findList")
            {
                $self->{parsingBegun} = 1;
            }
            elsif ($self->{parsingBegun} && $tagname eq "a")
            {
                my $url = $attr->{href};
                if (($url =~ /^\/title\//) && (!$self->{alreadyListed}->{$url}))
                {
                    $self->{isMovie} = 1;
                    $self->{isInfo} = 1;
                    $self->{itemIdx}++;
                    $self->{itemsList}[$self->{itemIdx}]->{url} = $url;
                    $self->{alreadyListed}->{$url} = 1;
                }
            }
        }
        else
        {
            if ($tagname eq "link")
            {
                if ($attr->{rel} eq "canonical")
                {
                    $self->{curInfo}->{webPage} = $attr->{href};
                }
            }
            elsif ($attr->{"data-testid"})
            {
                if ( $attr->{"data-testid"} =~ /storyline-plot-summary/)
                {
                    $self->{insideStoryline} = 1;
                }
                elsif ($attr->{"data-testid"} =~ /item__actor/)
                {
                    $self->{insideActor} = 1;
                }
                elsif ($attr->{"data-testid"} =~ /characters-list/)
                {
                    $self->{insideRole} = 1;
                }
                elsif ($attr->{"data-testid"} =~ /hero-title/)
                {
                    $self->{insideTitle} = 1;
                }
                elsif ($attr->{"data-testid"} =~ m/plot-l/)
                {
                    $self->{insideSynopsis} = 1;
                }
                elsif ($attr->{"data-testid"} =~ /title-cast-header/)
                {
                    $self->{insideCastList} = 1;
                }
            }
            elsif ($tagname eq "meta")
            {
                if ($attr->{itemprop} eq "contentRating")
                {
                     ($self->{curInfo}->{age} = $attr->{content}) =~ s/.*?([0-9]+)$/$1/;
                }
            }
            elsif (($tagname eq "div")
                && ($attr->{class} eq "originalTitle"))
            {
                    $self->{insideOriginalTitle} = 1;
            }
            elsif ($tagname eq "time")
            {
                ($self->{curInfo}->{time} = $attr->{datetime}) =~ s/[A-Z]*([0-9]+)M/$1\ min/;
            }
            elsif ($tagname eq "span")
            {
                $self->{insideOriginalTitle} = 0;
                if ($attr->{itemprop} && $attr->{itemprop} eq "ratingValue")
                {
                    $self->{insideRating} = 1;
                }
                elsif ($attr->{itemprop} && $attr->{itemprop} eq "genre")
                {
                    $self->{insideGenre} = 1;
                }
                elsif ($attr->{class} =~ /see\-more/)
                {
                    $self->{insideStoryline} = 0;
                }
                elsif (0 && $self->{insideCastList})
                {
                    if ($attr->{itemprop} eq 'name')
                    {
                        $self->{insideActor} = 1;
                    }
                }
            }
            elsif ($tagname eq "img")
            {
                if ($self->{insidePrimaryImage})
                {
                    if (!$self->{curInfo}->{image} && !($attr->{src} =~ m/nopicture/) && $attr->{src} =~ /\/images\/M\//)
                    {
                        print "\n=========  ".$attr->{srcset}."\n";
                        #foreach my $item( ( 'Country','Autorit','King','Currency','Period','Type','Year','Calend','Value',

                        if ($attr->{srcset} =~ /UX770/)
                        {
                            $attr->{src} =~ s/V1.*/V1_QL75_UX770.jpg/;
                        }
                        elsif ($attr->{srcset} =~ /UY562/)
                        {
                            $attr->{src} =~ s/V1.*/V1_QL75_UY562.jpg/;
                        }
                        elsif ($attr->{srcset} =~ /UX380/)
                        {
                            $attr->{src} =~ s/V1.*/V1_QL75_UX380.jpg/;
                        }
                        elsif ($attr->{srcset} =~ /UUUUUUY337/)
                        {
                            $attr->{src} =~ s/V1.*/V1_QL75_UY337.jpg/;
                        }
                        print "\n=============================== ".$attr->{src}."\n";
                        #($self->{curInfo}->{image} = $attr->{src}) =~ s/_V1\._.+\./_V1\._SX1000_SY1000_\./;
                        $self->{curInfo}->{image} = $attr->{src};
                        $self->{insidePrimaryImage} = 0;
                    }
                }
            }
            elsif ($tagname eq "a")
            {
                if ($attr->{href} =~ m/_rdat/)
                {
                    $self->{insideYear} = 1;
                }
                elsif ($attr->{href} =~ m/,genres/)
                {
                    $self->{insideGenre} = 1;
                }
                elsif ($attr->{href} =~ m/\/releaseinfo/)
                {
                    $self->{insideReleaseDate} = 1;
                }
                else
                {
                    while (my ($key, $value) = each(%{$self->{patterns}}))
                    {
                        if ($attr->{href} =~ /$value/)
                        {
                            $self->{"inside_$key"} = 1;
                        }
                        else
                        {
                            $self->{"inside_$key"} = 0;
                        }
                    }
                }
            }
            elsif ($tagname eq 'td')
            {
                if ($self->{insideCastList})
                {
                   if ($attr->{class} eq 'character')
                    {
                        $self->{insideRole} = 1;
                    }
                    elsif ($attr->{class} ne 'ellipsis')
                    {
                        $self->{insideActor} = 1;
                    }
                }
            }
            elsif ($tagname eq 'div' && $attr->{class} =~ /poster/)
            {
                    $self->{insidePrimaryImage} = 1;
            }
            elsif ($tagname eq 'li' && $self->{insideTime})
            {
                $self->{insideTime} = 2;
            }
        }
    }

    sub end
    {
        my ($self, $tagname) = @_;

        $self->{inside}->{$tagname}--;
        if ($self->{parsingList})
        {
            if ($tagname eq "table" && $self->{parsingBegun})
            {
                $self->{parsingEnded} = 1;
            }
        }
        else
        {
            if ($tagname eq "h1")
            {
                $self->{insideHeader} = 0;
            }
            elsif ($tagname eq "a")
            {
                while (my ($key, $value) = each(%{$self->{patterns}}))
                {
                    $self->{"inside_$key"} = 0;
                }

                $self->{insideYear} = 0;
                $self->{insideGenre} = 0;
                $self->{insideActor} = 0;
                $self->{insideRole} = 0;
            }
            elsif ($tagname eq "div")
            {
                $self->{insideInfobar} = 0;
                $self->{insideNat} = 0;
                $self->{insideDirector} = 0;
                $self->{insideStoryline} = 0;
                $self->{insideReleaseDate} = 0;
                $self->{insideSynopsis} = 0;
            }
            elsif ($tagname eq "span")
            {
                $self->{insideRating} = 0;
            }
            elsif ($tagname eq "table")
            {
                $self->{insideCastList} = 0;
            }
            elsif ($tagname eq "td")
            {
                $self->{insidePrimaryImage} = 0;
            }
            elsif ($self->{insideCastList})
            {
                if ($self->{actor} && $self->{role})
                {
                    $self->{actor} =~ s/^\s+|\s+$//g;
                    $self->{actor} =~ s/\s{2,}/ /g;
                    push @{$self->{curInfo}->{actors}}, [$self->{actor}];
                    $self->{role} =~ s/^\s+|\s+$//g;
                    $self->{role} =~ s/\s{2,}/ /g;
                    push @{$self->{curInfo}->{actors}->[$self->{actorsCounter}]}, $self->{role};
                    $self->{actorsCounter}++;
                }
                $self->{actor} = "";
                $self->{role} = "";
            }
            elsif ($tagname eq "li" && $self->{insideTime} eq 2)
            {
                if ($self->{curInfo}->{time} =~ /(\d+)h\s*(\d+)m.*/)
                {
                    $self->{curInfo}->{time} = ($1*60) + $2;
                }
                elsif ($self->{curInfo}->{time} =~ /(\d+)min/)
                {
                    $self->{curInfo}->{time} = $1;
                }
                $self->{insideTime} = 0;
            }
        }
    }

    sub text
    {
        my ($self, $origtext) = @_;

        return if length($origtext) < 2 && $self->{insideTime} ne 2;

        return if ($self->{parsingEnded});

        $origtext =~ s/^\s+|\s+$//g;
        return if ($origtext eq '');

        if ($self->{parsingList})
        {
            if ($self->{isMovie})
            {
                $self->{itemsList}[$self->{itemIdx}]->{title} = $origtext;
                $self->{isMovie} = 0;
                $self->{isInfo} = 1;
                return;
            }
            if ($self->{isInfo})
            {
                $self->{itemsList}[$self->{itemIdx}]->{date} = $1 if $origtext =~ m|\(([0-9]*)(/I+)?\)|;
                $self->{isInfo} = 0;
            }
        }
        else
        {
            if ($self->{insideOriginalTitle})
            {
                  $self->{curInfo}->{original} = $origtext;
            }
            elsif ($self->{insideTitle})
            {
                if (!$self->{curInfo}->{title})
                {
                    $self->{curInfo}->{title} = $origtext;
                    if (!$self->{curInfo}->{original})
                    {
                        $self->{curInfo}->{original} = $origtext;
                    }
                }
                $self->{insideTitle} = 0;
            }
            elsif ($self->{insideYear})
            {
                $self->{curInfo}->{date} = $origtext;
                $self->{insideYear} = 0;
            }
            elsif ($self->{insideGenre})
            {
                if ($self->{curInfo}->{genre})
                {
                    return if ($self->{curInfo}->{genre} =~ m/$origtext/);
                    $self->{curInfo}->{genre} .= ",";
                }
                $self->{curInfo}->{genre} .= $origtext;
            }
            elsif ($self->{inside_age})
            {
                print "\nDBG ===== searching age ".$origtext;
                $origtext = 1 if ($origtext =~ /Tous publics/);
                $origtext = 1 if ($origtext =~ /PG$/);
                ($self->{curInfo}->{age} = $origtext) =~ s/.*?([0-9]+)$/$1/;

                print "\nDBG ================ age ".$origtext;

                $self->{insideTime} = 1;
            }
            elsif ($self->{insideTime} eq 2)
            {
                $self->{curInfo}->{time} .= $origtext;
            }

            elsif ($self->{insideRating} && $origtext =~ m/[0-9]\.[0-9]/)
            {
                $self->{curInfo}->{ratingpress} = int($origtext + 0.5);
            }
            elsif ($self->{insideSynopsis})
            {
                $self->{curInfo}->{synopsis} = $origtext;
            }
            elsif ($self->{insideNat})
            {
                if ($origtext =~ m/[^\s].+/)
                {
                    if ($self->{curInfo}->{country} =~ m/.+/)
                    {
                        $self->{curInfo}->{country} .= ", ".$origtext;
                    }
                    else
                    {
                        $self->{curInfo}->{country} = $origtext;
                    }
                }
            }
            elsif ($self->{insideActor})
                {
                    $self->{actor} .= $origtext;
                }
                elsif ($self->{insideRole})
                {
                    $self->{role} .= $origtext;
                }

            elsif ($self->{insideStoryline} && $self->{inside}{p})
            {
                $self->{curInfo}->{synopsis} .= $origtext.' ';
            }
            elsif ($self->{insideDirector} || $self->{inside_director})
            {
                    $origtext =~ s/,/, /;
                    $origtext =~ s/\(as\ .*\)$//;
                    $origtext =~ s/\(uncredited\)//;
                    $self->{curInfo}->{director} .= $origtext if (!($self->{curInfo}->{director} =~ /$origtext/))
            }
            elsif ($self->{insideReleaseDate})
            {
                $origtext = GCUtils::strToTime($origtext,"%e %B %Y",$self->getLang());
                $origtext = $1 if ($origtext =~ m/[^\d]*(\d+)/ && (! ($origtext =~ m|/|)));
                $self->{curInfo}->{date} = $origtext if ! $self->{curInfo}->{date};
                $self->{insideReleaseDate} = 0;
            }
            elsif ($self->{inside}->{h3})
            {
                if ($origtext eq "Storyline")
                {
                    $self->{insideStoryline} = 1;
                    $self->{curInfo}->{synopsis} .= "\n" if ($self->{curInfo}->{synopsis});
                }
            }
            elsif ($self->{inside}->{h4})
            {
                $self->{insideDirector} = 1 if $origtext =~ m/Directors?:/;
                $self->{insideDirector} = 1 if $origtext =~ m/Creators?:/;
                $self->{insideNat} = 1 if $origtext =~ m/Country:/;
            }
        }
    }

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        # uncomment this line to search english titles
        # $self->{ua}->default_header('Accept-Language' => 'en-US');

        $self->{hasField} = {
            title => 1,
            date => 1,
            director => 0,
            actors => 0,
        };

        $self->{patterns} = {
            "director" => "_dr",
            "genre" => ",genres",
            "actor" => "_st_INVALID_",
            "year" => "_rdat",
            "age" => "_pg",
            "image" => "tt_ov_i",
        };

        $self->{isInfo} = 0;
        $self->{isMovie} = 0;
        $self->{curName} = undef;
        $self->{curUrl} = undef;

        return $self;
    }

    sub clearInsides
    {

    }

    sub preProcess
    {
        my ($self, $html) = @_;

        $self->{parsingBegun} = 0;
        $self->{parsingEnded} = 0;
        $self->{insideReleaseDate} = 0;
        $self->{insideCastList} = 0;

        if ($self->{parsingList})
        {
            $self->{alreadyListed} = {};
        }
        else
        {
            #$html =~ s|<a href="synopsis">[^<]*</a>||gi;
            #$html =~ s|<a href="/name/.*?"[^>]*>([^<]*)</a>|$1|gi;
            #$html =~ s|<a href="/character/ch[0-9]*/">([^<]*)</a>|$1|gi;
            #$html =~ s|<a href="/Sections/.*?">([^<]*)</a>|$1|gi;

            # Commented out this line, causes bug #14420 when importing from named lists
            #$self->{curInfo}->{actors} = [];
        }

        return $html;
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        return "http://www.imdb.com/find?s=tt&q=$word";
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;

        return "http://www.imdb.com" if $url eq "";
        return $url if $url =~ /^http:/;
        return "http://www.imdb.com".$url;
    }

    sub getName
    {
        return "IMDb";
    }

    sub getAuthor
    {
        return 'groms - snaporaz - Kerenoc';
    }

    sub getLang
    {
        return 'EN';
    }
}

1;
