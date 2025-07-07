package GCPlugins::GCfilms::GCPortHU;

###################################################
#
#  Copyright 2007 Anonymous
#  Copyright 2007 Tian
#  Copyright 2010 Tenbaht
#
#  This file is part of GCstar.
#
#  GCstar is free software; you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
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
    package GCPlugins::GCfilms::GCPluginPortHU;

    use base qw(GCPlugins::GCfilms::GCfilmsPluginsBase);

    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;

        if ($self->{parsingEnded})
        {
            return;
        }

        if ($self->{parsingList})
        {
            if ($tagname eq "a")
            {
                if ($attr->{href} =~ m:(/film/.*): && $attr->{class} && $attr->{class} eq 'title')
                {
                    my $url = $1;
                    $self->{isMovie} = 1;
                    $self->{isInfo}  = 1;
                    $self->{itemIdx}++;
                    $self->{itemsList}[ $self->{itemIdx} ]->{url} = $attr->{href};
                }
            }
            elsif ($tagname eq "span")
            {
                if ($attr->{class} eq "txt")
                {
                    $self->{isInfo}++
                      if $self->{isInfo};
                }
                $self->{insideBoldText} = ($attr->{class} eq "btxt");
            }
        }
        else
        {
            if ($tagname eq "img")
            {
                if (   ($attr->{class} eq "object_picture")
                    && (!$self->{curInfo}->{image}))
                {
                    $self->{curInfo}->{image}  = $attr->{src};
                    $self->{insideOtherTitles} = 0;
                    $self->{insideDescription} = 1;
                }
            }
            elsif ($tagname eq "div"  && $attr->{class})
            {
                if (($attr->{class} eq "object_picture")
                    && (!$self->{curInfo}->{image}))
                {
                    $attr->{style} =~ m/url\(([^\)]*)\)/;
                    $self->{curInfo}->{image}  = $1;
                    $self->{insideOtherTitles} = 0;
                    $self->{insideDescription} = 1;
                }
                elsif ($attr->{class} eq "title")
                {
                   $self->{insideTitle} = 1;
                }
                elsif ($attr->{class} eq "description")
                {
                   $self->{insideSynopsis} = 1;
                }
                elsif ($attr->{class} =~ m/actor/)
                {
                   $self->{insideActors} = 1;
                }
                elsif ($attr->{class} =~ m/character/)
                {
                   $self->{insideActors} = 2;
                }
                elsif ($attr->{class} =~ m/summary/)
                {
                   $self->{insideDescription} = 1;
                }
            }
            elsif ($tagname eq "span")
            {
                if ($attr->{class} eq "blackbigtitle")
                {
                    $self->{insideTitle} = 1;
                }
                elsif ($attr->{class} eq "btxt")
                {
                    $self->{insideBoldText} = 1;
                }
                else
                {
                    $self->{insideBoldText} = 0;
                }
                $self->{insideNormalText} = ($attr->{class} eq "txt");
            }
            elsif ($tagname eq "br" && $self->{insideSynopsis})
            {
                $self->{curInfo}->{synopsis} .= "\n";
            }
            elsif ($tagname eq "section" && $attr->{class} =~ m/bottom/)
            {
            	$self->{parsingEnded} = 1;
            }
        }
    }

    sub end
    {
        my ($self, $tagname) = @_;

        $self->{insideSynopsis} = 0 if ($tagname eq "article");
        if ($tagname eq "div" && $self->{insideActors} eq 2)
        {
            $self->{insideActors} = 0;
            $self->addActor();
        }
        elsif ($tagname eq "div" && $self->{insideDescription})
        {
            $self->{insideDescription} = 0;
        }
    }

    sub text
    {
        my ($self, $origtext) = @_;

        return if length($origtext) < 2;

        $origtext =~ s/&#34;/"/g;
        $origtext =~ s/&#179;/3/g;
        $origtext =~ s/&#[0-9]*;//g;
        $origtext =~ s/\n//g;
        $origtext =~ s/^\s*//m;
        $origtext =~ s/\s*$//m;

        return if !$origtext;
        return if ($self->{parsingEnded});

        if ($self->{parsingList})
        {
            if ($self->{isMovie})
            {
                $self->{itemsList}[ $self->{itemIdx} ]->{title} = $origtext;
                $self->{isMovie}                                = 0;
                $self->{isInfo}                                 = 1;
                return;
            }
            elsif ($self->{isInfo} == 1)
            {
                if ($origtext =~ m/\((.*)\)/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{original} = $1;
                }
                $self->{isInfo} = 0
                  if $origtext =~ m/^&nbsp;&nbsp;$/;
            }
            elsif ($self->{isInfo} == 2)
            {
                if ($origtext =~ m/([0-9]+)\)/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{date} = $1;
                }
                if ($origtext =~ m/([0-9]+)\sperc/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{time} = $1;
                }
                $self->{isInfo} = 0;
            }
        }
        else
        {
            if ($self->{insideTitle})
            {
                $self->{curInfo}->{title}  = $origtext;
                $self->{insideTitle}       = 0;
                $self->{insideOtherTitles} = 1;
                $self->{insideDescription} = 1;
                return;
            }
            elsif (   $self->{insideOtherTitles}
                && $self->{insideNormalText})
            {
                if ($origtext =~ m/\((.*)\)/)
                {
                    $self->{curInfo}->{original} = $1;
                }
                $self->{insideOtherTitles} = 0;
            }
            elsif ($self->{insideDescription})
            {
                if ($origtext =~ m/([0-9]+)\s+perc/)
                {
                    $self->{curInfo}->{time} = $1;
                }
                if ($origtext =~ m/([0-9]+)$/)
                {
                    $self->{curInfo}->{date} = $1;
                }
                if ($origtext =~ m/(.*),\s+\d+\s+perc/ || $origtext =~ m/(.*),\s+\d+$/)
                {
                    $self->{curInfo}->{genre} = $1;
                }
            }
            elsif ($origtext =~ m/^rendez/)
            {
                $self->{insideDirector}    = 1;
                $self->{insideOtherTitles} = 0;
                $self->{insideDescription} = 0;
            }
            elsif ($self->{insideDirector})
            {
                $self->{curInfo}->{director} = $origtext;
                $self->{insideDirector} = 0;
            }
            elsif ($self->{insideActors} eq 1)
            {
                $self->{actor} = $origtext;
            }
            elsif ($self->{insideActors} eq 2)
            {
                $self->{role} = $origtext;
            }
            elsif ($self->{insideSynopsis})
            {
                $self->{curInfo}->{synopsis} .= $origtext;
            }
        }
    }

    sub addActor
    {
        my $self = shift;

        push @{$self->{curInfo}->{actors}}, [$self->{actor}, $self->{role}]
            if ($self->{actorsCounter} < $GCPlugins::GCfilms::GCfilmsCommon::MAX_ACTORS);
        $self->{actorsCounter}++;
        $self->{role} = "";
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
            director => 0,
            actors   => 0,
            original => 1,
        };

        $self->{isInfo}            = 0;
        $self->{isMovie}           = 0;
        $self->{insideDescription} = 0;
        $self->{insideSynopsis}    = 0;
        $self->{insideActors}      = 0;
        $self->{curName}           = undef;
        $self->{curUrl}            = undef;

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        $self->{parsingEnded} = 0;

        $html =~ s/"&#34;/'"/g;
        $html =~ s/&#34;"/"'/g;
        $html =~ s|</a></b><br>|</a><br>|;

        $self->{insideDescription} = 0;
        $self->{insideSynopsis}    = 0;
        $self->{insideActors}      = 0;

        return $html;
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        my $base_url = 'http://www.port.hu/pls/ci/cinema.film_creator';
        return "https://port.hu/kereso?type=movie&q=$word";
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;

        return "http://www.port.hu$url";
    }

    sub getCharset
    {
        my $self = shift;

        return "UTF-8";
    }

    sub getName
    {
        return "ZZZ Port.hu";
    }

    sub getAuthor
    {
        return 'Anonymous - Kerenoc';
    }

    sub getLang
    {
        return 'HU';
    }

}

1;
