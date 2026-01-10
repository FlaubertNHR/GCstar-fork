package GCPlugins::GCbooks::GCFnac;

###################################################
#
#  Copyright 2005-2006 Tian
#  Copyright 2015-2026 Kerenoc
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
    package GCPlugins::GCbooks::GCPluginFnac;

    use base qw(GCPlugins::GCbooks::GCbooksPluginsBase);

    use URI::Escape;

    use GCUtils;

    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;

        if ($self->{parsingList})
        {
            if ($tagname eq 'div' && $attr->{class} eq "Article-itemInfo")
            {
                $self->{isTitle} = 1;
            }
            elsif ($self->{isTitle} eq 1 && $tagname eq 'a' && $attr->{class} =~ "Article-title")
            {
                $self->{itemIdx}++;
                $self->{itemsList}[$self->{itemIdx}]->{url} = $attr->{href};
                $self->{isTitle} = 2;
            }
            elsif ($tagname eq 'p' && $attr->{class} eq "Article-descSub")
            {
                $self->{isAuthor} = 1;
                $self->{author} = "";
            }
            elsif ($self->{isAuthor} eq 1 && $tagname eq 'a')
            {
                $self->{isAuthor} = 2;
            }
            elsif ($self->{isAuthor} && $tagname eq 'span')
            {
                $self->{isAuthor} = 0;
            }
            elsif ($tagname eq 'li' && $attr->{class} && $attr->{class} eq "moreInfos-item")
            {
                $self->{isAnalyse} = 1;
            }
        }
        else
        {
            if ($attr->{class} && $attr->{class} =~ m/productHeader-Title/)
            {
                $self->{isTitle} = 1 ;
            }
            elsif (($tagname eq 'h1') && ($attr->{class} =~ /productHeader/))
            {
                $self->{isTitle} = 1 ;
            }
            elsif (($self->{isAuthor} eq 1) && ($tagname eq 'a'))
            {
                $self->{isAuthor} = 2 ;
            }
            elsif (($tagname eq 'img') && $attr->{class} && ($attr->{class} =~ m/viewItem--main/i))
            {
                $self->{curInfo}->{cover} = $attr->{src} ;
            }
            elsif ($tagname eq 'div' && $attr->{class} && $attr->{class} =~ /productDesc__body/)
            {
                $self->{isDescription} = 1 ;
            }
            elsif (($tagname eq 'div') && $attr->{class} && ($attr->{class} =~ m/f-productProperties/))
            {
                $self->{isDescription} = 0;
            }
            elsif (($tagname eq 'dt') && $attr->{class} && ($attr->{class} =~ m/Properties__term/))
            {
                $self->{isAnalyse} = 1 ;
            }
        }
    }

    sub end
    {
        my ($self, $tagname) = @_;

        if (! $self->{parsingList})
        {
            if ($tagname eq 'div')
            {
                $self->{isAnalyse} = 0;
                $self->{isAuthor} = 0;
            }
            elsif ($tagname eq 'dl')
            {
                $self->{isAuthor} = 0;
            }
        }
    }

    sub text
    {
        my ($self, $origtext) = @_;

        # Enleve les blancs en debut et fin de chaine
        $origtext =~ s/^\s+//;
        $origtext =~ s/\s+$//g;
        return if ! $origtext;

        if ($self->{parsingList})
        {
            if ($self->{isTitle} eq 2)
            {
                $origtext = '-'.$origtext if ($self->{itemsList}[$self->{itemIdx}]->{title} ne '');
                $self->{itemsList}[$self->{itemIdx}]->{title} .= $origtext if ($origtext ne '-' && $origtext ne '');
                $self->{isTitle} = 0 ;
            }
            elsif ($self->{isAnalyse})
            {
                if ($self->{isAnalyse} eq 1)
                {
                    $self->{isAnalyse} = 'publication' if $origtext eq "Parution";
                    $self->{isAnalyse} = 'publisher' if $origtext eq "Editeur";
                }
                else
                {
                    $self->{itemsList}[$self->{itemIdx}]->{$self->{isAnalyse}} = $origtext;
                    $self->{isAnalyse} = 0;
                }
            }
            elsif ($self->{isAuthor})
            {
                if ($origtext =~ /\(Auteur\)/)
                {
                    $self->{itemsList}[$self->{itemIdx}]->{authors} .= $self->{author};
                    $self->{author} = "";
                }
                elsif ($origtext =~ /\(.*\)/)
                {
                    $self->{author} = "";
                    $self->{isAuthor} = 0;
                }
                else
                {
                    $self->{author} = ', ' if ($self->{itemsList}[$self->{itemIdx}]->{authors});
                    $self->{author} .= $origtext;
                }
            }
        }
        else
        {
            if ($self->{isTitle})
            {
                if ($origtext =~ /(.*) - Tome (\d+) : (.*)/)
                {
                    $self->{curInfo}->{serie} = $1;
                    $self->{curInfo}->{volume} = $2;
                    $self->{curInfo}->{title} = $3;
                    $self->{curInfo}->{title} =~ s/ - n°\d+//;
                }
                else
                {
                    $self->{curInfo}->{title} = $origtext;
                }
                $self->{isTitle} = 0 ;
            }
            elsif ($self->{isAnalyse})
            {
                $self->{isISBN} = 1 if ($origtext =~ m/ISBN/);
                $self->{isEAN} = 1 if ($origtext =~ m/EAN/);
                $self->{isPublisher} = 1 if ($origtext =~ m/Editeur/);
                $self->{isFormat} = 1 if ($origtext =~ m/Format/);
                $self->{isSerie} = 1 if ($origtext =~ m/Collection/);
                $self->{isPublication} = 1 if ($origtext =~ m/Date de parution/);
                $self->{isPage} = 1 if ($origtext =~ m/pages/);
                $self->{isTranslator} = 1 if ($origtext =~ m/Traduction/);
                $self->{isArtist} = 1 if ($origtext =~ m/Illustration/);
                $self->{isAuthor} = 1 if ($origtext =~ m/(Auteur|Dessinateur|Sc.nario)/);
                $self->{isAnalyse} = 0 ;
            }
            elsif ($self->{isAuthor})
            {
                $origtext = ', '.$origtext if ($self->{curInfo}->{authors});
                $self->{curInfo}->{authors} .= $origtext;
            }
            elsif ($self->{isTranslator})
            {
                # Enleve les virgules
                $origtext =~ s/,//;
                $self->{curInfo}->{translator} = $origtext;
                $self->{isTranslator} = 0;
            }
            elsif ($self->{isArtist})
            {
                # Enleve les virgules
                $origtext =~ s/,//;
                $self->{curInfo}->{artist} = $origtext if ! ($origtext =~ m/illustration/i);
                $self->{isArtist} = 0;
            }
            elsif ($self->{isISBN} && !$self->{curInfo}->{isbn})
            {
                $self->{curInfo}->{isbn} = $origtext;
                $self->{isISBN} = 0 ;
            }
            elsif ($self->{isEAN})
            {
                $self->{curInfo}->{isbn} = $origtext;
                $self->{isEAN} = 0 ;
            }
            elsif ($self->{isPublisher})
            {
                $self->{curInfo}->{publisher} = $origtext;
                $self->{isPublisher} = 0 ;
            }
            elsif ($self->{isFormat})
            {
                $self->{curInfo}->{format} = $origtext;
                $self->{isFormat} = 0 ;
            }
            elsif ($self->{isSerie})
            {
                if ($origtext =~ m/(.*),.* ([0-9]+) *$/)
                {
                    $self->{curInfo}->{edition} = $1;
                    $self->{curInfo}->{rank} = $2;
                }
                else
                {
                    $self->{curInfo}->{edition} = $origtext;
                }
                $self->{isSerie} = 0 ;
            }
            elsif ($self->{isPublication})
            {
                $self->{curInfo}->{publication} = $self->decodeDate($origtext)
                    if (!$self->{curInfo}->{publication});
                $self->{isPublication} = 0 ;
            }
            elsif (($self->{isPage}))
            {
                $self->{curInfo}->{pages} = $origtext;
                $self->{isPage} = 0 ;
            }
            elsif ($self->{isDescription})
            {
                $origtext =~ s/\r\n/ /g;
                $self->{curInfo}->{description} .= $origtext."\n" if ($origtext ne '');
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
            authors => 1,
            publication => 1,
            publisher => 1,
        };

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        $self->{isTitle} = 0;
        $self->{isAuthor} = 0;
        $self->{isPublisher} = 0;
        $self->{isISBN} = 0;
        $self->{isEAN} = 0;
        $self->{isPublication} = 0;
        $self->{isFormat} = 0;
        $self->{isSerie} = 0;
        $self->{isPage} = 0;
        $self->{isDescription} = 0;
        $self->{isTranslator} = 0;
        $self->{isArtist} = 0;

        return $html;
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        # suppression des accents
        $word =~ s/%E[89AB]/e/g ;
        $word =~ s/%E[024]/a/g ;
        $word =~ s/%E[EF]/i/g ;
        $word =~ s/%F[9B]/u/g ;
        $word =~ s/%F[46]/o/g ;
        $word =~ s/%E7/c/g ;

        $self->loadPage("https://www.fnac.com/", undef, 1);

        return "https://www.fnac.com/SearchResult/ResultList.aspx?SCat=Livres__+BD__+Ebooks!1&SDM=list&Search=$word&sft=1";
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;

        return $url if $url;
        return 'https://www.fnac.com/';
    }

    sub getName
    {
        return "Fnac (FR)";
    }

    sub getCharset
    {
        return "UTF-8";
    }

    sub getAuthor
    {
        return 'TPF - Kerenoc';
    }

    sub getLang
    {
        return 'FR';
    }

    sub getSearchFieldsArray
    {
        return ['title', 'isbn', 'authors'];
    }

    sub decodeDate
    {
        my ($self, $date) = @_;

        # date déjà dans le bon format
        return $date if ($date =~ m|/.*/|);

        my $date1 = GCDates::strToTime($date,"%e %B %Y","FR");
        return $date1 if $date1 =~ /\//;
        $date = GCDates::strToTime($date,"%B %Y","FR");
        return $date;
    }
}

1;
