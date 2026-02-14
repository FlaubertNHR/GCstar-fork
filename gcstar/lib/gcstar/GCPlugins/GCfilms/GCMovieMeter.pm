package GCPlugins::GCfilms::GCMovieMeter;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
#  Copyright 2007 Petr Gajdusek (Pajdus) <gajdusek.petr@centrum.cz>
#  Copyright 2007 Mattias de Hollander (MaTiZ) <mdehollander@gmail.com>
#  Copyright 2016-2026 Kerenoc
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

use GCPlugins::GCfilms::GCfilmsCommon;

{
    package GCPlugins::GCfilms::GCPluginMovieMeter;

    use base qw(GCPlugins::GCfilms::GCfilmsPluginsBase);

    sub getSearchUrl
    {
        my ($self, $word) = @_;
        my $url;

        $word =~ s/\+/ /g;
        return "https://www.moviemeter.nl/site/zoeken/$word";
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;

        return 'https://www.moviemeter.nl'.$url;
    }

    sub getCharset
    {
        return "UTF-8";
    }

    sub getName
    {
        return "MovieMeter.nl";
    }

    sub getAuthor
    {
        return 'MaTiZ - Kerenoc';
    }

    sub getLang
    {
        return 'NL';
    }

    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;

        if ($self->{parsingList})
        {
            if ($tagname eq 'div' && $attr->{class})
            {
                $self->{isMovie} = 1 if $attr->{class} =~ /sResults/;
                $self->{isMovie} = 0 if $attr->{class} =~ /mobileHide/
            }
            elsif ($self->{isMovie} eq 1 && $tagname eq "a")
            {
                if ($attr->{href} =~ m/\/film\/[0-9]+/ && $attr->{href} !~ m/toplijst\/film/)
                {
                    $self->{isMovie} = 2;
                    $self->{itemIdx}++;
                    $self->{itemsList}[ $self->{itemIdx} ]->{url} = $attr->{href};
                }
            }
        }
        else
        {
            if ($tagname eq "h1")
            {
                $self->{insideName} = 1;
            }
            elsif ($tagname eq "img" && $attr->{class} && $attr->{class} =~ m/poster/i)
            {
                $self->{curInfo}->{image} = $attr->{src};
            }
            elsif ($tagname eq 'div' && $attr->{class} && $attr->{class} =~ /long-desc/)
            {
                $self->{insideDescription} = 1;
            }
            elsif ($tagname eq 'p' && $self->{insideDescription} eq 1)
            {
                $self->{insideDescription} = 2;
            }
            elsif ($tagname eq 'br' && $self->{insideDescription} eq 2)
            {
                $self->{curInfo}->{synopsis} .= "\n";
            }
            elsif ($tagname eq 'span' && $attr->{itemprop} && $attr->{itemprop} eq 'ratingValue')
            {
                $self->{insideRating} = 1;
            }
            elsif ($tagname eq 'h3' && $attr->{class})
            {
                $self->{insideInfo} = 1 if $attr->{class} =~ /film--info/;
            }
        }
    }

    sub end
    {
        my ($self, $tagname) = @_;

        if (! $self->{parsingList})
        {
            if ($tagname eq "p")
            {
                $self->{insideDescription} = 0;
            }
            elsif ($tagname eq "div" && $self->{insideInfo})
            {
                $self->{insideInfo} = 0;
            }
        }
    }

    sub text
    {
        my ($self, $origtext) = @_;

        $origtext =~ s/[\t\n]*//g;
        $origtext =~ s/^\s+|\s+$//g;
        return if ! $origtext;

        if ($self->{parsingList})
        {
            if ($self->{isMovie} eq 2)
            {
                if ($origtext =~ /(.*\()([0-9][0-9][0-9][0-9])/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{date} = $2;
                    ($origtext = $1) =~ s/ *\($//;
                    $self->{isMovie} = 1;
                }
                $self->{itemsList}[ $self->{itemIdx} ]->{"title"} .= $origtext." ";
            }
        }
        else
        {
            if ($self->{insideName})
            {
                ($self->{curInfo}->{title} = $origtext) =~ s/ *\(.*\)//;
                $self->{curInfo}->{date} =$self->{itemsList}[ $self->{wantedIdx} ]->{"date"};
                $self->{insideName} = 0;
            }
            elsif ($self->{insideDescription} eq 2)
            {
                $self->{curInfo}->{synopsis} .= " ".$origtext;
            }
            elsif ($self->{insideRating})
            {
                # Use a dot instead of a comma as decimal seperator
                $origtext =~ s/,/./;
                # Scale rating to a maximum of 10 and round to integer
                $self->{curInfo}->{ratingpress} = int($origtext * 2 + 0.5);
                $self->{insideRating} = 0;
            }
            elsif ($self->{insideInfo})
            {
                if ($self->{insideInfo} eq 1)
                {
                    $self->{insideInfo} = $origtext;
                }
                elsif ($self->{insideInfo} eq 'Releasedatum:')
                {
                    $self->{curInfo}->{date} = GCDates::strToTime($origtext,"%d %B %Y","NL");
                }
                elsif ($self->{insideInfo} eq 'Gesproken taal:')
                {
                    ($self->{curInfo}->{audio} = $origtext) =~ s/ en /, /g;
                }
                elsif ($self->{insideInfo} eq 'Speelduur:')
                {
                    ($self->{curInfo}->{time} = $origtext) =~ s/ minuten//;
                }
                elsif ($self->{insideInfo} eq 'Oorsprong:')
                {
                    ($self->{curInfo}->{country} = $origtext) =~ s/\//,/g;
                }
                elsif ($self->{insideInfo} eq 'Geregisseerd door:' && $origtext ne 'en')
                {
                    ($self->{curInfo}->{director} .= ", ".$origtext) =~ s/^, //;
                }
                elsif ($self->{insideInfo} eq 'Genre:' && $origtext ne '/')
                {
                    ($self->{curInfo}->{genre} .= ", ".$origtext) =~ s/^, //;
                }
                elsif ($self->{insideInfo} =~ /Alternatieve titel/)
                {
                    ($self->{curInfo}->{original} .= " ".$origtext) =~ s/^ //;
                }
                elsif ($self->{insideInfo} eq 'Met onder meer:' && $origtext !~ /(en|,)/)
                {
                    push @{$self->{curInfo}->{actors}}, [$origtext]
                            if $self->{actorsCounter} < $GCPlugins::GCfilms::GCfilmsCommon::MAX_ACTORS;
                    $self->{actorsCounter}++;
                }
            }
        }
    }

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        bless($self, $class);

        $self->{hasField} = {
            title    => 1,
            date     => 1,
            actors   => 0,
        };

        $self->{isMovie} = 0;

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        $self->{insideDescription} = 0;
        $self->{insideRating} = 0;
        $self->{insideName} = 0;
        $self->{insideInfo} = 0;

        return $html;
    }
}

1;
