package GCPlugins::GCcomics::GCSanctuary;

###################################################
#
#  Copyright 2005-2007 Tian
#  Copyright 2016-2022 Garenkreiz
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

use GCPlugins::GCcomics::GCcomicsCommon;

{

	package GCPlugins::GCcomics::GCPluginSanctuary;

	use base qw(GCPlugins::GCcomics::GCcomicsPluginsBase);

	sub start
	{
		my ( $self, $tagname, $attr, $attrseq, $origtext ) = @_;
		
		
		if ( $self->{parsingList} )# partie en rapport à la page de résultats
		{
			if ($tagname eq 'html' && $self->{loadedUrl} =~ m|fiche/| )
		    {
			    $self->{pass} = 2 ;
		    }
		    elsif ($tagname eq 'html' && $self->{loadedUrl} =~ m|objet/| )
		    {
			    $self->{itemIdx}++;
			    $self->{itemsList}[ $self->{itemIdx } ]->{nextUrl} = $self->{loadedUrl};
                $self->{itemsList}[ $self->{itemIdx } ]->{url} = $self->{loadedUrl};
			    $self->{parsingList} = 0;
		    }	
		    elsif ( $tagname eq "a" && $attr->{href} =~ m|fiche/| && $self->{pass} eq 1 && ! $self->{titleDetected} )
			{
				$self->{titleDetected} = 1;
				$self->{itemIdx}++;
                my $url = "https://www.sanctuary.fr/" . $attr->{href};
                $url =~ s|.fr//|.fr/|;
                # check if item was already detected
                return if $self->existsUrl($url);
				$self->{itemsList}[ $self->{itemIdx} ]->{nextUrl} = $url;
			}
			elsif ( $tagname eq "a" && $attr->{href} =~ m|fiche-edition-objet| )
			{
				$self->{titleDetected} = 1;
				my $url = "https://www.sanctuary.fr/" . $attr->{href};
				$url =~ s|.fr//|.fr/|;
				# check if item was already detected
				return if $self->existsUrl($url);
				
				$self->{itemIdx}++;
				$self->{itemsList}[ $self->{itemIdx} ]->{url} = $url;
                $self->{itemsList}[ $self->{itemIdx} ]->{nextUrl} = $url;
				$attr->{href} =~ m/\/(.*?)-.*-vol-(\d+)-(.*?)-s\d+-p\d+.html/;
				$self->{itemsList}[ $self->{itemIdx} ]->{type} =  $1;
				$self->{itemsList}[ $self->{itemIdx} ]->{volume} = $2;
				$self->{itemsList}[ $self->{itemIdx} ]->{format} = $3;
			}
			elsif ( $tagname eq "a" && $attr->{href} =~ m|objet/| )    
            {
                $self->{titleDetected} = 1;
                 my $url = "https://www.sanctuary.fr/" . $attr->{href};
                $url =~ s|.fr//|.fr/|;
                # check if item was already detected
                return if $self->existsUrl($url);
                
                $self->{itemIdx}++;
                $self->{itemsList}[ $self->{itemIdx} ]->{url} = $url;
                $self->{itemsList}[ $self->{itemIdx} ]->{nextUrl} = $url;
                $attr->{href} =~ m/\/(.*?)-.*-vol-(\d+)-(.*?)-s\d+-p\d+.html/;
                $self->{itemsList}[ $self->{itemIdx} ]->{type} =  $1;
                $self->{itemsList}[ $self->{itemIdx} ]->{volume} = $2;
                $self->{itemsList}[ $self->{itemIdx} ]->{format} = $3;
            }
			elsif ( $tagname eq "a" && $attr->{href} =~ m|fiche_serie_editions| )# partie en rapport à la page de résultats
			{
				my $newUrl = "https://www.sanctuary.fr".$attr->{href};				
				if (! ( grep { $_ eq $newUrl } @{$self->{doneUrlArray}} ))
				{
					push @{$self->{nextUrlArray}}, $newUrl if (! (grep  { $_ eq  $newUrl } @{$self->{nextUrlArray}} ));
					
				}
			}
            elsif ($self->{loadedUrl} =~ m/fiche-edition/ && $tagname eq "img" && $attr->{alt} && $self->{titleDetected} )
            {
                $self->{itemsList}[ $self->{itemIdx} ]->{title} = $attr->{alt};
                $self->{titleDetected} = 0;
            }
			elsif ( $tagname eq "endoffile")
			{
				if (! defined $self->{nextUrl} && scalar $self->{nextUrlArray})
				{
						$self->{nextUrl} = pop @{$self->{nextUrlArray}};
				} 
			}
			elsif ( $tagname eq "a" && $attr->{class} =~ m|easypiechart| )
            {
			    $self->{notationDetected} = 1; 		
            }
		}
		else # partie en rapport à la page de l'élément
		{
			if ( ! $self->{curInfo}->{image} && $tagname eq "img" && $attr->{src} =~ m|objet| )
			{
				$self->{curInfo}->{image} = $attr->{src};
			}
            elsif ( $tagname eq "a" && $attr->{href} && $attr->{href} =~ m|/fiche/| && !$self->{curInfo}->{series} )
            {
                $self->{titleDetected} = 1;
            }
            elsif ( $tagname eq "a" && $attr->{href} && $attr->{href} =~ m|page=genre| )    
            {
                $self->{genresDetected} = 1;
            }
			elsif (  ( $tagname eq "img" ) && ( $attr->{src} =~ m/img.sanctuary.*\.[jJ][pP][gG]/ ) 
				   &&( $attr->{style} =~ m/100%/) && !$self->{curInfo}->{image} )
			{
				$self->{curInfo}->{image} = $attr->{src};
				$self->{downloadThumbnail} =0;
			}
			#Code général détection dt et dd
            elsif ( $tagname eq "li" )
            {
                $self->{dessinateurDetected} = 1 if ($attr->{id} eq "dessinateur");
                $self->{scenaristeDetected} = 1 if ($attr->{id} eq "scenariste");
                $self->{publisherDetected} = 1 if ($attr->{class} eq "type");
                $self->{publishdateDetected} = 1 if ($attr->{class} eq "type");
            }
            elsif ( $tagname eq "a" && $attr->{href} =~ m|personne| && $self->{scenaristeDetected})    
            {
                $self->{scenaristeDetected} = 2;
            }
            elsif ( $tagname eq "dd")
			{
				$self->{tagDDdetected} =1;
			}elsif ( $tagname eq "h5")
			{
				$self->{tagH5detected} =1;
			}elsif ( $tagname eq "p" )
			{
				$self->{synopsisDetected} = 1 if ($attr->{id} eq "synopsis");
			}elsif ( $tagname eq "h1")
			{
				$self->{serieDetected} =1;
			}elsif ( $tagname eq "a" && $attr->{href} =~m/editeur/ && $self->{publisherDetected})
			{
				$self->{publisherDetected} = 2;
			}
			elsif ( $tagname eq "i" && $attr->{class} =~m/calendar/ && $self->{publishdateDetected})
            {
                $self->{publishdateDetected} = 2;
            }
			#Code pour différencier les types de titres (original /français)			
			elsif (  ( $tagname eq "img") && ( $attr->{src} =~ m/\/design\/img\/flags/ ) && ($self->{titleDetected} == 1) )
			{
				$attr->{src} =~ m/\/(\d*)\.png$/;
				if ($1 == 77)
				{
					$self->{titreFrancais} = 1;
				}
				else
				{
					$self->{titreFrancais} = 0;
				}
			}
			elsif ($tagname eq 'span')
			{ 
				$self->{titleDetected} = 0;
			}
		}
	}

	sub end
	{
		my ( $self, $tagname ) = @_;
		if ( $self->{parsingList} )# partie en rapport à la page de résultats
		{
			if ( ( $tagname eq "a" ) && $self->{isFin} == 1 )
			{
				#end of collection, next field is title
				$self->{isFin} = 2;
			}
			elsif ($tagname eq 'a')
			{
				$self->{notationDetected} = 0;
			}
		}
		else# partie en rapport à la page de l'élément
		{
			if ($tagname eq 'a')
			{ 
				$self->{genresDetected} = 0;
			}
			elsif ( $tagname eq "li")
			{
				$self->{tagDTdetected} =0;
				$self->{tagDDdetected} =0;
				#RAZ en cas de champ vide
				$self->{titleDetected} =0;
				$self->{titreFrancais} = 1;
				$self->{publisherDetected} =0;
				$self->{collectionDetected} =0;
				$self->{publishdateDetected} =0;
				$self->{costDetected} =0;
				$self->{typeDetected} =0;
				$self->{categoryDetected} =0;
				$self->{scenaristeDetected} =0;
				$self->{dessinateurDetected} =0;
				$self->{isbnDetected} =0;
				$self->{formatDetected} =0;
				$self->{pagesDetected} = 0;
			}elsif ( $tagname eq "div")#Le code à récupérer pour un titre h3 donné se trouve après la balise <\h3> donc on ne peut pas l'utiliser.
			{
				$self->{tagH5detected} =0;
			}elsif ( $tagname eq "p")
			{
				$self->{tagPdetected} = 0;
				#RAZ en cas de champ vide
				$self->{synopsisDetected} =0;
				$self->{critiquesDetected} =0;
				$self->{reactionsDetected} =0;
			}
		}
	}

	sub text
	{
		my ( $self, $origtext ) = @_;
		$origtext =~ s/^\s+//;
		$origtext =~ s/\s+$//;
		$origtext =~ s/\n*//g;

		return if ( $origtext eq '' );
		return if ( $self->{parsingEnded} );

		if ( $self->{parsingList} )# partie en rapport à la page de résultats
		{
			if ( $self->{titleDetected} )
			{
				if ($self->{itemsList}[ $self->{itemIdx} ]->{url} =~ m/objet/)
				{
					$self->{itemsList}[ $self->{itemIdx} ]->{title} = $origtext;
				}
				else
				{
					$self->{itemsList}[ $self->{itemIdx} ]->{series} = $origtext;
				}
				$self->{titleDetected} = 0;
                $self->{isFin} = 1;	
			}
			elsif ( $self->{isFin} eq 2 && $self->{pass} eq 1)
            {
                $self->{itemIdx}--
                    if ($origtext ne 'Manga' && $origtext ne 'BD' && $origtext !~ m/Livre/);
                $self->{isFin} = 0;
            }
            elsif ($self->{notationDetected} eq 1)
            {
            	$origtext =~ s/,/./;
                $self->{rating} = $origtext;  # save rating in the serie description
            }
		}
		else# partie en rapport à la page de l'élément
		{
			return if ( $origtext eq '***');
			
			#PublishDate
			#<dt><label>Date de sortie:</label></dt>\n<dd>31/10/2002</dd>
			if ( $self->{tagDTdetected} == 1 )
			{
				$self->{tagDTdetected} = 0;
				#Title
				#<dt><label>Titre <img src="/design/img/flags/112.png"></label></dt><dd>&#37507;&#22818; Last Order </dd><dt><label>Titre <img src="/design/img/flags/77.png"></label></dt><dd>Gunnm Last Order</dd>
				if ($origtext =~ m/^Titre/)
				{
					$self->{titleDetected} =1;
				}
				elsif ($origtext =~ m/^Volume/)
				{
					$self->{volumeDetected} =1;
				}

				elsif ($origtext =~ m/^Label/)
				{
					$self->{collectionDetected} =1;
				}
				elsif ($origtext =~ m/^Prix/)
				{
					$self->{costDetected} =1;
				}
				elsif ($origtext =~ m/^Type/)
				{
					$self->{typeDetected} =1;
				}
				elsif ($origtext =~ m/^Catégorie/)
				{
					$self->{categoryDetected} =1;
				}
				elsif ($origtext =~ m/^EAN/)
				{
					$self->{isbnDetected} =1;
				}
				elsif ($origtext =~ m/^Format/)
				{
					$self->{formatDetected} =1;
				}	
				elsif ($origtext =~ m/^Pages/)
				{
					$self->{pagesDetected} =1;
				}   
			}
			elsif ($self->{serieDetected} == 1)
			{
                $self->{curInfo}->{title} = $origtext if !$self->{curInfo}->{title};
				if ($origtext =~ m/^(.*)\s\s*(\d\d*)\s\s\(*.*\)$/)
				{ 
					$origtext = $1;
				}
				$self->{curInfo}->{series} = $origtext if !$self->{curInfo}->{series};
				$self->{serieDetected} = 0;
			}
			elsif ($self->{scenaristeDetected} == 2)
			{
				$self->{curInfo}->{writer} = $origtext;
			}
			elsif ($self->{dessinateurDetected} == 1)
			{
				$self->{curInfo}->{illustrator} = $origtext;
			}
			elsif ($self->{publisherDetected} == 2)
			{
				$self->{curInfo}->{publisher} = $origtext;
			}
			elsif ($self->{publishdateDetected} == 2)
			{
				$self->{curInfo}->{publishdate} = $self->decodeDate($origtext);
			}
			elsif ($self->{titleDetected} == 1)
			{
				$self->{curInfo}->{series} =  $origtext;
				$self->{titleDetected} = 2;
			}
            elsif ($self->{titleDetected} == 2)
            {
                $self->{curInfo}->{title} =  $origtext;
                $origtext =~ m/^(\d*)/;
                $self->{curInfo}->{volume} = $1;
                $self->{titleDetected} = 0;
            }
			elsif ($self->{volumeDetected} == 1)
			{
				$origtext =~ m/^(\d*)\//;
				$self->{curInfo}->{volume} = $1;
				$self->{volumeDetected} =0;
			}
			elsif ($self->{collectionDetected} == 1)
			{
				$self->{curInfo}->{collection} = $origtext;
				$self->{collectionDetected} =0;
			}
			elsif ($self->{costDetected} == 1)
			{
				$origtext =~ s/,/./;
				$origtext =~ m/^\s*(\d*\.\d*)/;
				$self->{curInfo}->{cost} = $1;
			}
			elsif ($self->{typeDetected} == 1)
			{
				$self->{curInfo}->{type} = $origtext;
			}
			elsif ($self->{categoryDetected} == 1)
			{
				$self->{curInfo}->{category} = $origtext;
			}
			elsif ($self->{genresDetected})
			{
				# no dedicated field for genre
				if ($self->{curInfo}->{synopsis} =~ m/Genres : /)
				{
					$self->{curInfo}->{synopsis} .= ", ";
				}
				else
				{
                    $self->{curInfo}->{synopsis} .= "Genres : ";
					
				}
				$self->{curInfo}->{synopsis} .= $origtext; 
			}
			elsif ($self->{isbnDetected} == 1)
			{
				$origtext =~ m/^\s*(.*?)\s*$/;
				$self->{curInfo}->{isbn} = $1;
			}
			elsif ($self->{formatDetected} == 1)
			{
				$origtext =~ m/^\s*(.*?)\s*$/;
				$self->{curInfo}->{format} = $1;
			}
			elsif ($self->{pagesDetected} == 1)
			{
				$origtext =~ m/^\s*(\d*?)\s*$/;
				$self->{curInfo}->{numberboards} = $1;
			}
			elsif ( $self->{tagH5detected} == 1 )
			{
				#Code détection critiques
				#<h3>Critiques du staff</h3>
				if ($origtext =~ m/^Critiques du staff/)
				{
					$self->{critiquesDetected} =1;
					$self->{curInfo}->{synopsis} .= "\n\nCritiques du staff : ";
				}
			}
			elsif ($self->{synopsisDetected} == 1)
			{
				$origtext =~ m/^\s*(.*?)\s*$/;
				$self->{curInfo}->{synopsis} .= "\n\n".$1;
			}elsif ($self->{critiquesDetected} == 1)
			{
				$origtext =~ m/^\s*(.*?)\s*$/;
				$self->{curInfo}->{synopsis} .= "\n" if ($self->{tagPdetected});
				$self->{curInfo}->{synopsis} .= $1." ";
			}
				#Récupération du format dans l'adresse de la page.
				#http://www.sanctuary.fr/manga-duds-hunt-vol-1-simple-s1169-p1477.html
				#Peut être fait dès que webPage est renseigné, placé ici pour être sûr de n'être lancé qu'une seule fois.
				#$self->{curInfo}->{webPage} =~ m/vol-\d+-(.*?)-s\d+-p\d+\.html/;
				#$self->{curInfo}->{format} = $1;
		}
	}

	sub new
	{
		my $proto = shift;
		my $class = ref($proto) || $proto;
		my $self  = $class->SUPER::new();
		bless( $self, $class );
#pour la recherche: 
#		$self->{hasField} = {
#			series => 1,
#			title  => 1,
#			volume => 1,
#		};
		$self->{hasField} = {
			series => 1,
			title  => 1,
			type   => 1,
			format => 1,
			volume => 1,
			series => 1
		};

		$self->{itemIdx} = 0;
		$self->{downloadThumbnail} = 0;
		$self->{tagDTdetected} =0;
		$self->{tagDDdetected} =0;
		$self->{tagH5detected} =0;
		$self->{tagPdetected} =0;
		$self->{titleDetected} =0;
		$self->{serieDetected} =0;
		$self->{titreFrancais} = 1;#défaut francais
		$self->{publisherDetected} =0;
		$self->{collectionDetected} =0;
		$self->{publishdateDetected} =0;
		$self->{costDetected} =0;
		$self->{typeDetected} =0;
		$self->{categoryDetected} =0;
		$self->{genresDetected} =0;
		$self->{synopsisDetected} =0;
		$self->{critiquesDetected} =0;
		$self->{reactionsDetected} =0;
		$self->{scenaristeDetected} =0;
		$self->{dessinateurDetected} =0;
		$self->{notationDetected} = 0;
		$self->{isbnDetected} = 0;
		$self->{formatDetected} = 0;
		$self->{pagesDetected} = 0;
		
		$self->{nextUrlArray} = [];
		$self->{doneUrlArray} = [];
		
		return $self;
	}

	sub preProcess
	{
		my ( $self, $html ) = @_;

        $self->{isFin} = 0;

		if ($self->{nextUrl} && ! (grep {$_ eq $self->{nextUrl} } @{$self->{doneUrlArray}}))
		{
			push @{$self->{doneUrlArray}}, $self->{nextUrl} ;
		}
		
		if (! $self->{parsingList})
		{
			if ($self->{rating})
			{
				$self->{curInfo}->{rating} = $self->{rating};
				$self->{rating} = undef;
			}
			
		}
		undef $self->{nextUrl};
		return $html;
	}

	sub decodeDate
	{
		my ($self, $date) = @_;

		# date déjà dans le bon format
		return $date if ($date =~ m|/.*/|);

		$date = GCUtils::strToTime($date,"%a %e %b %Y","FR");
		return GCUtils::strToTime($date,"%B %Y","FR");
	}
	sub getSearchUrl
	{
		my ( $self, $word ) = @_;
		$word =~ s/\+\+*/\+/g;
		return ('https://www.sanctuary.fr/index.php?page=recherche-resultats',['recherche' => $word]);
        return 'https://www.sanctuary.fr/recherche.php?term='.$word;
        return ('https://www.sanctuary.fr/recherche.php?keywords='.$word, ['keywords' => $word]);

	}

	sub getItemUrl
	{
		my ( $self, $url ) = @_;
	#Je fais le pari que cette partie n'est pas utilisée
	#	my @array = split( /#/, $url );
	#	$self->{site_internal_id} = $array[1];

		return $url if $url =~ /^http/;
		return "http://www.sanctuary.fr" . $url;
	}

	sub getNumberPasses
	{
		return 3;
	}

	sub getReturnedFields
	{
		my $self = shift;

		if ($self->{pass} ne 3)
		{
			$self->{hasField} = {
				series => 1,
			    title  => 1,
                volume => 1,
                publisher => 1,
			};
		}
		else
		{
			$self->{hasField} = {
				title  => 1,
				volume => 1,
				format => 1,
			};
		}
	}

	sub getName
	{
		return "Sanctuary";
	}

	sub getAuthor
	{
		return 'Biggriffon';
	}

	sub getLang
	{
		return 'FR';
	}
}

1;
