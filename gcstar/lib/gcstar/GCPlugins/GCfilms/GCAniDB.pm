package GCPlugins::GCfilms::GCAniDB;

###################################################
#
#  Copyright 2005 Tian
#
#  This file is part of GCfilms.
#
#  GCfilms is free software; you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.
#
#  GCfilms is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with GCfilms; if not, write to the Free Software
#  Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
#
###################################################

use strict;

use GCPlugins::GCfilms::GCfilmsCommon;

{
    package GCPlugins::GCfilms::GCPluginAniDB;

    use base qw(GCPlugins::GCfilms::GCfilmsPluginsBase);

    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;
	
        $self->{inside}->{$tagname}++;

        if ($self->{parsingEnded})
        {
            if ($tagname eq "a")
            {
                if ($attr->{href} =~ m/animedb\.pl\?show=animeatt&aid=([0-9]*)/)
                {
                    $self->{movieIdx} = 0;
                    $self->{movieList}[0]->{"url"} = "animedb\.pl\?show=anime&aid=" . $1;
                }
            }
            return;
        }

        if ($self->{parsingList})
        {
            if ($tagname eq "a")
            {
							if ($attr->{href} =~ m/animedb\.pl\?show=anime&aid=[0-9]*/)
							{
									$self->{isMovie} = 1;
              		$self->{isInfo} = 1;
              		$self->{movieIdx}++ if ($self->{movieIdx} < 0) || ($attr->{href} ne $self->{movieList}[$self->{movieIdx}]->{"url"});
              		$self->{movieList}[$self->{movieIdx}]->{'url'} = $attr->{href};
							}
						}
						elsif ($tagname eq "td")
						{
							if ($attr->{align} eq "center")
							{
								$self->{couldBeYear} = 1;
							}
							elsif ($attr->{class} eq "adbhead")
							{
								$self->{insideHeadline} = 1;
							}
						}
        }
        else
        {
						if ($tagname eq "img")
						{
							if (($attr->{src} =~ m/http\:\/\/img2\.anidb\.info\/pics\/anime\/[0-9]*\.jpg/) && ($attr->{border} eq "0"))
							{
								$self->{curInfo}->{image} = $attr->{src} if !$self->{curInfo}->{image};
							}
						}
						elsif ($tagname eq "div")
						{
							if ($attr->{class} eq "synopsis")
							{
								$self->{insideSynopsis} = 1;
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
						if ($self->{insideHeadline})
						{
							$self->{parsingEnded} = 1 if $origtext !~ m/Anime List - Search for:/;
						}

            if ($self->{isMovie})
            {
                $self->{movieList}[$self->{movieIdx}]->{"title"} = $origtext;
                $self->{isMovie} = 0;
                $self->{isInfo} = 1;
                return;
            }
            elsif ($self->{couldBeYear})
            {
                $self->{movieList}[$self->{movieIdx}]->{"year"} = $origtext if $origtext =~ m/^ [0-9]{4} $/;
                $self->{couldBeYear} = 0;
            }
        }
        else
        {
						if ($self->{insideSynopsis})
						{
								($self->{curInfo}->{synopsis} = $origtext) =~ s/\s{2,}/ /g;
								$self->{insideSynopsis} = 0;
						}
						elsif ($self->{inside}->{div})
						{
	         			$self->{curInfo}->{title} = $1 if $origtext =~ m/Title: (.*) /;
	         			$self->{curInfo}->{orig} = $1 if $origtext =~ m/(?:Jap. Kanji|English): (.*) /;
	         			$self->{curInfo}->{date} = $1 if $origtext =~ m/Year: (.*)/;
	         			$self->{curInfo}->{director} = $1 if $origtext =~ m/Companies: (.*) /;
	         			if ($origtext =~ m/Genre: (.*)/)
								{
									$self->{curInfo}->{type} = $1;
									$self->{curInfo}->{type} =~ s/ - //;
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

        $self->{isInfo} = 0;
        $self->{isMovie} = 0;
        $self->{curName} = undef;
        $self->{curUrl} = undef;

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        $self->{parsingEnded} = 0;

        $html =~ s/<a href="animedb\.pl\?show=producer&prid=[0-9]*" title="[^"]*">([^<]*)<\/a>/$1/g;
        $html =~ s/<a href="animedb\.pl\?show=genre" target="_blank">(Genre:)<\/a>/$1/g;
        $html =~ s/<a href="animedb\.pl\?show=animelist&genid=[^"]*" title="[^"]*">([^<]*)<\/a>/$1/g;
        $html =~ s/ - <a href="animedb\.pl\?show=search&do\.search=1(&search\.anime.genre.[0-9]*=on){1,}" title="search for other animes with all of these genres">\[similar\]<\/a> //;
        $html =~ s/<td> ([^:]*): <\/td>\s*<td> ([^<]*) ?<\/td>/<div>$1: $2<\/div>/g;
        $html =~ s/<br \/>//g;
        $html =~ s/<b>Awards:<\/b><br><a href="[^"]*" target="_blank"><img src="[^"]*" border=0 alt="[^"]*" title="[^"]*"><\/a> <hr>//g;
        $html =~ s/([^<]*<\/table>[^<]*<\/td>[^<]*<\/tr>[^<]*<\/table>[^<]*<\/td>[^<]*<\/tr>[^<]*<tr>[^<]*<td>\s*)([^<]*)(<\/td>[^<]*<\/tr>[^<]*<\/table>[^<]*<hr>[^<]*<table border=0>[^<]*<tr>[^<]*<td bgcolor="#b0b0b0">[^<]*<b>Group&nbsp;Info:<\/b>[^<]*<\/td>[^<]*<td bgcolor="#b0b0b0"> Group <\/td>[^<]*<td bgcolor="#b0b0b0" align="center"> Last Ep <\/td>[^<]*<td bgcolor="#b0b0b0" align="center"> State <\/td>[^<]*<td bgcolor="#b0b0b0" align="center"> Last Update <\/td>[^<]*<td bgcolor="#b0b0b0" align="center"> Rating <\/td>[^<]*<td bgcolor="#b0b0b0" align="center"> Cmts <\/td>[^<]*<td bgcolor="#b0b0b0" align="center"> Action <\/td>[^<]*<\/tr>)/$1<div class="synopsis">$2<\/div>$3/m;

        return $html;
    }
    
    sub getSearchUrl
    {
		my ($self, $word) = @_;
	
        return "http://anidb.info/perl-bin/animedb.pl?show=animelist&adb.search=$word";
    }
    
    sub getItemUrl
    {
		my ($self, $url) = @_;
		
        return 'http://anidb.info/perl-bin/' . $url;
    }

    sub getName
    {
        return "AniDB";
    }
    
    sub getImageFile
    {
        return "anidb.png";
    }

    sub getAuthor
    {
        return 'MeV';
    }
    
    sub getLang
    {
        return 'EN';
    }

}

1;
