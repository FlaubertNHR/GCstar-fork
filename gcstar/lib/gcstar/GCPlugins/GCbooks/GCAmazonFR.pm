package GCPlugins::GCbooks::GCAmazonFR;

###################################################
#
#  Copyright 2005-2006 Tian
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

use GCPlugins::GCbooks::GCbooksCommon;

{
    package GCPlugins::GCbooks::GCPluginAmazonFR;

    use base qw(GCPlugins::GCbooks::GCbooksPluginsBase);

    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;
	
        $self->{inside}->{$tagname}++;

	    if ($self->{parsingEnded})
        {
            if ($tagname eq 'a')
            {
                if (($attr->{href} =~ m|http://images-eu.amazon\.com/images/P/([0-9A-Z]*)\.[0-9]{2}\.LZZZZZZZ\.jpg|))
                {
                    $self->{itemIdx} = 0;
                    $self->{itemsList}[0]->{url} = 'http://www.amazon.fr/exec/obidos/ASIN/' . $1;
                }
            }
            return;
        }

        if ($self->{parsingList})
        {
            if ($tagname eq 'input')
            {
                $self->{beginParsing} = 1
                    if $attr->{src} =~ /go-button-books/;
            }
            return if ! $self->{beginParsing};
            if ($tagname eq 'a')
            {
                if ($attr->{href} =~ m|/exec/obidos/ASIN/[A-Z0-9]*/qid=[0-9]*/sr=([0-3]-[0-9]*)|)
                {
                    return if $self->{alreadyRetrieved}->{$1};
                    $self->{alreadyRetrieved}->{$1} = 1;
                    $self->{currentRetrieved} = $1;
                    my $url = $attr->{href}; 
                    $self->{isBook} = 1;
                    $self->{itemIdx}++;
                    $self->{itemsList}[$self->{itemIdx}]->{url} = $url;
                }
            }
        }
        else
        {
            if ($tagname eq "img")
            {
                if ($attr->{src} =~ m|^http://.*?images-eu.amazon\.com/images/P/[-A-Za-z0-9_.,]*?ZZZZZZZ.?\.jpg|)
                {
                    $self->{curInfo}->{cover} = $attr->{src};
                    #$self->{curInfo}->{cover} =~ s/(.*?),([^,]*,)*(.*)/$1$3/;
                    #$self->{curInfo}->{cover} =~ s|(.*?/images/P/[0-9]*\.)(.*?)(_SCLZZZZZZZ_.jpg)|$1$3|;
                }
            }
        }
    }

    sub end
    {
        my ($self, $tagname) = @_;
        $self->{inside}->{$tagname}--;
    }

    sub text
    {
        my ($self, $origtext) = @_;

        return if ($self->{parsingEnded});

        if ($self->{parsingList})
        {
            if (($self->{inside}->{title}) && ($origtext !~ /Amazon.fr:.*R.*sultats/))
            {
                $self->{parsingEnded} = 1;
            }
            if (($self->{inside}->{b}) && ($origtext eq 'Résultats listés :'))
            {
                $self->{beginParsing} = 1;
                return;
            }
            return if ! $self->{beginParsing};
            if ($self->{isBook})
            {
                return if length($origtext) < 2;
                if ($origtext eq 'Voir l\'image')
                {
                    $self->{alreadyRetrieved}->{$self->{currentRetrieved}} = 0;
                    $self->{isBook} = 0;
                    $self->{itemIdx}--;
                    return;
                }
                $origtext =~ s/\s*$//;
                $self->{itemsList}[$self->{itemIdx}]->{title} = $origtext;
                $self->{isBook} = 0;
                return;
            }
            elsif ($self->{inside}->{author})
            {
                $origtext =~ s/by //;
                $self->{itemsList}[$self->{itemIdx}]->{authors} = $origtext
                    if ! $self->{itemsList}[$self->{itemIdx}]->{authors};
            }
            elsif ($self->{inside}->{publication})
            {
                $self->{itemsList}[$self->{itemIdx}]->{publication} = $origtext;
            }
            elsif ($self->{inside}->{format})
            {
                $self->{itemsList}[$self->{itemIdx}]->{format} = $origtext;
            }
        }
       	else
        {
            $origtext =~ s/^\s*//;
            $origtext =~ s/\s*$//;
            if ($self->{inside}->{book})
            {
	            $self->{curInfo}->{title} = $origtext;
            }
            elsif ($self->{inside}->{authors})
            {
	            $self->{curInfo}->{authors} = $origtext;
            }
            elsif ($self->{insideDesc})
            {
                $self->{curInfo}->{description} = $origtext;
                $self->{insideDesc} = 0 if $origtext;
            }
            elsif ($self->{insidePublisher})
            {
                $origtext =~ /^\s*(.*?)\(([^(]*?)\)$/;
                $self->{curInfo}->{publication} = $2;
                $self->{curInfo}->{publisher} = $1;
                $self->{insidePublisher} = 0;
                $self->{curInfo}->{publication} =~ s|([0-9]*)? ?([A-Za-z]*) ([0-9]*)|$1.'/'.$self->{monthNumber}->{lc $2}.'/'.$3|e;
            }
            elsif ($self->{insideLanguage})
            {
                $self->{curInfo}->{language} = $origtext;
                $self->{insideLanguage} = 0;
            }
            elsif ($self->{insideSerie})
            {
                $self->{curInfo}->{serie} = $origtext;
                $self->{insideSerie} = 0;
            }
            elsif ($self->{insideIsbn})
            {
                $self->{curInfo}->{isbn} = $origtext;
                $self->{insideIsbn} = 0;
            }
            elsif ($self->{insideFormat})
            {
                $origtext =~ /^([^\n]*)(.*?- ([0-9]*) pages( .*)?)?/ms;
                $self->{curInfo}->{format} = $1;
                $self->{curInfo}->{pages} = $3;
                $self->{curInfo}->{edition} = $4;
                $self->{curInfo}->{edition} =~ s/^\s*//;
                $self->{insideFormat} = 0;
            }
            elsif ($self->{inside}->{description})
            {
                $self->{insideDesc} = 1
                    if ($origtext eq 'Description')
                    || ($origtext =~ /Pr.*?sentation de l'.*?diteur/);
                #'
            }
            elsif ($self->{inside}->{strong})
            {
                $self->{insidePublisher} = 1 if $origtext =~ /.*diteur/;
				$self->{insideLanguage} = 1 if $origtext =~ /Langue/;
				$self->{insideIsbn} = 1 if $origtext =~ /ISBN/;
				$self->{insideSerie} = 1 if $origtext =~ /Collection/;
				$self->{insideFormat} = 1 if $origtext =~ /Format/;
            }        
        }
    } 

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        $self->{monthNumber} = {
            'jan' => '01',
            'janvier' => '01',
            'fév' => '02',
            'février' => '02',
            'mar' => '03',
            'mars' => '03',
            'avr' => '04',
            'avril' => '04',
            'mai' => '05',
            'jui' => '06',
            'juin' => '06',
            'juil' => '07',
            'juillet' => '07',
            'aoû' => '08',
            'août' => '08',
            'sep' => '09',
            'septembre' => '09',
            'oct' => '10',
            'octobre' => '10',
            'nov' => '11',
            'novembre' => '11',
            'déc' => '12',
            'décembre' => '12'
        };

        $self->{hasField} = {
            title => 1,
            authors => 1,
            publication => 1,
            format => 1,
            edition => 0,
        };

        $self->{isBook} = 0;
        $self->{curName} = undef;
        $self->{curUrl} = undef;

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        $html =~ s/&nbsp;/ /gi;
        $html =~ s/&#146;/'/gm;
        $self->{parsingEnded} = 0;
        if ($self->{parsingList})
        {
            $html =~ s|\((.*?)\)\n<br> de (.*)\n--\n(.*)\n|<publication>$1</publication><author>$2</author><format>$3</format>|gm;
            $self->{parsingEnded} = 1
                if $html !~ /<title>/;
        }
        else
        {
            $self->{insidePublisher} = 0;
            $self->{insideLanguage} = 0;
            $self->{insideSerie} = 0;
            $self->{insideFormat} = 0;
            $self->{insideIsbn} = 0;
            $self->{insideDesc} = 0;
            $html =~ s|<b class="sans">(.*?) ?(<br>)?</b>|<book>$1</book>|gms;
            $html =~ s|<a[^>]*>([^<]*)</a>|$1|gms;
            $html =~ s|<font face=verdana,arial,helvetica size=-1>de (.*?)</font>|<authors>$1</authors>|gms;
            $html =~ s|<b>(.*?) ?:</b>|<strong>$1</strong>|gm;
            $html =~ s|<span class="small"><b><i>(.*?)</i></b></span>|<description>$1</description>|g;
            $html =~ s|<span class="serif">([^<]*?)</span>|$1|gms;
            $html =~ s/(<i>|<\/i>)//gm;
            $html =~ s|<br ?/?>|\n|g;
        }
        
        $self->{alreadyRetrieved} = {};
        $self->{beginParsing} = 0;
        return $html;
    }
    
    sub getSearchUrl
    {
		my ($self, $word) = @_;
	
        return "http://www.amazon.fr/gp/search/104-7490950-2451157?redirect=true&search-alias=books&keywords=$word";
    }
    
    sub getItemUrl
    {
		my ($self, $url) = @_;
		
        return 'http://www.amazon.fr' if !$url;
        return $url;
    }

    sub getName
    {
        return 'Amazon (FR)';
    }
    
    sub getImageFile
    {
        return "amazon.png";
    }

    sub getAuthor
    {
        return 'Tian';
    }
    
    sub getLang
    {
        return 'FR';
    }

}

1;
