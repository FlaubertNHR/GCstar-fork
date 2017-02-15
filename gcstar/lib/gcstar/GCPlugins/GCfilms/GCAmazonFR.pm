package GCPlugins::GCfilms::GCAmazonFR;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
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

use GCPlugins::GCfilms::GCfilmsAmazonCommon;

{
    package GCPlugins::GCfilms::GCPluginAmazonFR;

    use base qw(GCPlugins::GCfilms::GCfilmsAmazonPluginsBase);

    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;
    
        $self->{inside}->{$tagname}++;

	    if ($self->{parsingEnded})
        {
            if ($self->{itemIdx} < 0)
            {
                $self->{itemIdx} = 0;
                $self->{itemsList}[0]->{url} = $self->{loadedUrl};
            }
            return;
        }

        if ($self->{parsingList})
        {
            if ($tagname eq 'input')
            {
                $self->{beginParsing} = 1
                    if $attr->{src} =~ /go-button-search/;
            }
	    return if ! $self->{beginParsing};
	    if ($tagname eq 'h2' && $attr->{"data-attribute"} ne '')
	    {
		$self->{itemIdx}++;
		$self->{itemsList}[$self->{itemIdx}]->{url} = $self->{currentRetrieved};
		$self->{itemsList}[$self->{itemIdx}]->{title} = $attr->{"data-attribute"};
	    }
	    elsif ($tagname eq 'span' && $attr->{class} eq "a-size-small a-color-secondary")
	    {
                $self->{isPublication} = 1 if ($self->{itemIdx} > 0);
                $self->{isActors} = 1 if ($self->{itemIdx} > 0);
	    }
            elsif ($tagname eq 'publication')
            {
                $self->{isPublication} = 1;
            }
            elsif ($tagname eq 'actors')
            {
                $self->{isActors} = 1;
            }            
            if ($tagname eq 'a')
            {
                my $urlId;
                if ($urlId = $self->isItemUrl($attr->{href}))
                {
		    $self->{currentRetrieved} = $attr->{href};
                }
            }
        }
        else
        {
            if (($tagname eq "img") && ($attr->{id} eq 'landingImage') && (!$self->{curInfo}->{image}))
            {
		$self->{curInfo}->{image} = $attr->{src};
            }
            elsif (($tagname eq 'div') && ($attr->{class} eq 'content'))
            {
                $self->{insideContent} = 1;
            }
            elsif ($tagname eq 'h3')
            {
                $self->{insideSynopsis} = 1
                    if (!$self->{curInfo}->{synopsis});
                $self->{insideOriginal} = 1
                    if (!$self->{curInfo}->{original});
            }
            elsif (($tagname eq "span") && ($self->{insideAge}) && ($attr->{class} =~ /medSprite/))
            {
                $attr->{class} =~ s/\s*$//;
                $self->{curInfo}->{age} = 2 if ($attr->{class} =~ m/G$/);
                $self->{curInfo}->{age} = 5 if ($attr->{class} =~ m/PG$/);
                $self->{curInfo}->{age} = 13 if ($attr->{class} =~ m/PG13$/);
                $self->{curInfo}->{age} = 18 if ($attr->{class} =~ m/R$/);
                $self->{insideAge} = 0;
            }
            elsif ($tagname eq "span")
            {
		$self->{insideTheme} = 1 if ($attr->{class} eq "zg_hrsr_ladder");
            	$self->{insideNameAndDate} = 1 if $attr->{id} eq "btAsinTitle";
		$self->{isTitle} = 1 if ($attr->{id} eq 'productTitle');
            }
	}
    }

    sub end
    {
        my ($self, $tagname) = @_;
	
        $self->{inside}->{$tagname}--;
        if ($tagname eq "li")
        {
            $self->{insideActors} = 0;
            $self->{insideDirector} = 0;
        }
	elsif ($tagname eq 'div' && $self->{insideSynopsis} eq 2)
	{
	    $self->{insideSynopsis} = 0;
	}
	elsif ($tagname eq 'span')
	{
	    $self->{insideTheme} = 0;
	}
    }

    sub text
    {
        my ($self, $origtext) = @_;

        return if length($origtext) < 2;
           
        if ($self->{parsingList})
        {
            return if ! $self->{beginParsing};
            if (($self->{inside}->{title})
             && ($origtext !~ /^Amazon.fr/))
            {
                $self->{parsingEnded} = 1;
            }
            elsif ($self->{isPublication} eq 1 && $origtext =~ m/^[0-9]{4}$/)
            {
                $origtext =~ m/([0-9]{4})/;
                $self->{itemsList}[$self->{itemIdx}]->{date} = $1;
                $self->{isPublication} = 0;
                return;
            }
            elsif ($self->{isActors} eq 1) 
	    {
		$self->{isActors} = 2 if ($origtext =~ m/Distribution/);
	    }
            elsif ($self->{isActors} eq 2)
            {
                $origtext =~ s/^\s*//;
                $origtext =~ s/\s*$//;
                $self->{itemsList}[$self->{itemIdx}]->{actors} = $origtext
                    if ! $self->{itemsList}[$self->{itemIdx}]->{actors};
                $self->{isActors} = 0;
                return;
            }
        }
        else
        {
            $origtext =~ s/\s{2,}//g;

            if ($self->{insideNameAndDate})
            {
                $self->{curInfo}->{title} = $origtext;
                $self->{insideNameAndDate} = 0;
            }
            elsif (($self->{insideActors}) && ($origtext !~ /^,/))
            {
                $origtext =~ s/^\s//;
                $origtext =~ s/\s+,/,/;
                if ($self->{actorsCounter} < $GCPlugins::GCfilms::GCfilmsCommon::MAX_ACTORS)
                {
                    push @{$self->{curInfo}->{actors}}, [$origtext];
                    $self->{actorsCounter}++;
                }
            }
            elsif (($self->{insideDirector}) && ($origtext !~ /^,/))
            {
                $origtext =~ s/^\s//;
                $origtext =~ s/,.$//;
                $self->{curInfo}->{director} .= ", "
                    if $self->{curInfo}->{director};
                $self->{curInfo}->{director} .= $origtext;
            }
            elsif ($self->{insideTime})
            {
                $origtext =~ s/^\s//;
                $origtext =~ s/\n//g;
	        $self->{curInfo}->{time} = $origtext;
	        $self->{curInfo}->{time} =~ s/ [a-z]+/ /i;
	     
                $self->{insideTime} = 0;
            }
            elsif ($self->{insideDate})
            {
                $origtext =~ s/^\s//;
                $origtext =~ s/\n//g;
	        $origtext =~ s/\-$//;	     
                $self->{curInfo}->{date} = $self->decodeDate($origtext);
                $self->{insideDate} = 0;
            }
            elsif (($self->{insideOriginal} eq 1) && ($origtext =~ m/Description du produit/i ))
            {
                $self->{insideOriginal} = 2;
            }
            elsif (($self->{insideOriginal} eq 2) && ($origtext ne ''))
            {
		if ($origtext =~ m/\(.*\),.*,.*minutes/)
		{
		    $origtext =~ s/.*\(//;
		    $origtext =~ s/\).*//;		    
		    $self->{curInfo}->{original} .= $origtext;
		}
		$self->{insideOriginal} = 0;
            }
            elsif (($self->{insideSynopsis} eq 1) && ($origtext eq 'Synopsis' || $origtext eq 'Amazon.fr'))
            {
                $self->{insideSynopsis} = 2;
            }
            elsif (($self->{insideSynopsis} eq 2) && ($origtext ne ''))
            {
                $self->{curInfo}->{synopsis} .= $origtext;
            }
            elsif ($self->{insideAudio})
            {
                $origtext =~ s/^\s//;
                $self->{curInfo}->{audio} = $origtext;
                $self->{insideAudio} = 0;
            }
            elsif ($self->{insideSubTitle})
            {
                $origtext =~ s/^\s//;
                $self->{curInfo}->{subt} = $origtext;
                $self->{insideSubTitle} = 0;
            }
	    elsif ($self->{insideTheme} eq 1)
	    {
		if (! ($origtext =~ m/Blu-ray/i || $origtext =~ m/[>,]/ || $origtext =~ m/^dans/))
		{
		    $origtext = ", ".$origtext if ($self->{curInfo}->{genre});
		    $self->{curInfo}->{genre} .= $origtext;
		}
	    }
            elsif ($self->{inside}->{b})
            {
                $self->{insideActors} = 1 if $origtext =~ /Acteurs\s*:/;
                $self->{insideDirector} = 1 if $origtext =~ /R.alisateurs?\s*:/;
                $self->{insideDate} = 1 if $origtext =~ /Date de sortie/;
                $self->{insideTime} = 1 if $origtext =~ /Dur.e\s*:/;
                $self->{insideAudio} = 1 if $origtext =~ /Langue\s*:/;
                $self->{insideSubTitle} = 1 if $origtext =~ /Sous-titres\s*:/;
            }        
	    elsif ($self->{isTitle} eq 1 && $origtext =~ m/[a-z0-9]/i)
	    {
		$self->{curInfo}->{title} = $origtext;
		$self->{isTitle} = 0;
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
            actors => 1,
        };

        $self->{suffix} = 'fr';


        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        $html = $self->SUPER::preProcess($html);
        if ($self->{parsingList})
        {
            $self->{isItem} = 0;
            $html =~ s|~(.*?)<span class="bindingBlock">\(<span class="binding">(.*?)</span>( - .*?[0-9]{4})?\)</span>|<actors>$1</actors><format>$2</format><publication>$3</publication>|gsm;

        }
        else
        {
            $html =~ s/(<i>|<\/i>)//gim;
            $html =~ s/<p>/\n/gim;
            $html =~ s|</p>|\n|gim;
            $html =~ s/(<ul>|<\/ul>)/\n/gim;
            $html =~ s/<li>([^<])/- $1/gim;
            $html =~ s|([^>])</li>|$1\n|gim;
            $html =~ s|<br ?/?>|\n|gi;
            $html =~ s|<a href="/gp/imdb/[^"]*">(.*?)</a>|$1|gm;
#            $html =~ s/<a href="\/exec\/obidos\/search-handle-url\/index=dvd-fr&field-(?:actor|director|keywords)=[^\/]*\/[-0-9]*">([^<]*)<\/a>/$1/gm;
            $html =~ s/<a href="\/exec\/obidos\/search-handle-url\/index=dvd-fr&field-(?:actor|director|keywords)=[^\/]*">([^<]*)<\/a>/$1/gm;
            #"
        }

        $self->{parsingEnded} = 0;
        $self->{currentRetrieved} = '';
        $self->{beginParsing} = 1;

        return $html;
    }
    
    sub getName
    {
        return "Amazon (FR)";
    }

    sub getLang
    {
        return 'FR';
    }

    sub decodeDate
    {
	my ($self, $date) = @_;

	# date déjà dans le bon format
	return $date if ($date =~ m|/.*/|);
	# année seule
	return "01/01/".$date if ($date =~ m/^[0-9]+$/);
	# pas d'année
	return '' if (! $date =~ m/[0-9][0-9][0-9][0-9]/);
	if ($date =~ m/trimestre/)
	{
	    $date =~ s/[^0-9]* *trimestre */ /;
	    my @dateItems = split(/\s/, $date);
	    $date = "01/01/".$dateItems[1] if ($dateItems[0] eq '1');
	    $date = "01/04/".$dateItems[1] if ($dateItems[0] eq '2');
	    $date = "01/07/".$dateItems[1] if ($dateItems[0] eq '3');
	    $date = "01/10/".$dateItems[1] if ($dateItems[0] eq '4');
	    return $date;
	}
        # replacement par DateTimeFormatStrToTime si merge GCUtils.pm accepté 
    
	# date à convertir au format jour/mois/année
	my @dateItems = split(/\s/, $date);
	my @listeMois = ("janvier","février","mars","avril","mai","juin",
			 "juillet","août","septembre","octobre","novembre","décembre");
	my $mois = 0;
	while ($mois < (scalar @listeMois) && $dateItems[1] ne $listeMois[$mois])
	{
	    $mois++;
	}
	$mois++;
	return $dateItems[0]."/".sprintf("%02d",$mois)."/".$dateItems[2];
    }

}

1;
