package GCPlugins::GCcoins::GCNumista;

###################################################
#
#  Copyright 2005-2010 Tian
#  Copyright 2014-2024 MesBedes
#  Copyright 2018-2024 Kerenoc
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
use utf8;  # pour dire que le source est en utf8
use GCPlugins::GCcoins::GCcoinsCommon;
#use open qw(:std :utf8); # pour dire que les entrées et sorties sont par défaut en utf8

{
    package GCPlugins::GCcoins::GCPluginNumista;
    use base qw(GCPlugins::GCcoins::GCcoinsPluginsBase);
    use URI::Escape;

    sub getSearchType
    {
        return "coin";
    }

    # getSearchUrl
    sub getSearchUrl
    {
        my ($self, $word) = @_;
        my $url;
        # q=50 permet d'avoir 50 résultats dans la page
        # les valeurs possibles : 10, 20, 50 ou 100

        my $rootUrl = "https://".(lc $self->getLang()).".numista.com/catalogue/index.php";

        if ($self->{searchField} eq 'country')
        {
            # recherche sur le pays
            $url = $rootUrl."?r=$word&st=all&cat=y&im1=&im2=&ru=&ie=&ca=3&no=&v=&a=&dg=&i=&b=&m=&f=&t=&t2=&w=&mt=&u=&g=&se=&c=&wi=&sw=";
        }
        elsif ($self->{searchField} eq 'number1')
        {
            # recherche par reference Numista (1ère réfence)
            # pour une recherche KM, il faut utiliser le champ Nom
            $word =~ s/  *//g;
            $word =~ s/[^0-9]*([0-9]*).*/\1/;
            $url = "https://".(lc $self->getLang()).".numista.com/search_redirect.php?numista_search=".$word."&cat=number";
        }
        else
        {
            # recherche simplifiée sur le nom de la monnaie
            # TODO : en cas d'espace en trop, exemple "20 francs 1848   "
            # Enlève les blancs en début de chaine
            $word =~ s/^\s*//;
            $word =~ s/\+*//;
            # Enlève les blancs en fin de chaine
            $word =~ s/\s*$//;
            $word =~ s/\+*$//;
            # on remplace les espaces internes par des plus
            $word =~ s/ /\+/gi;
            $word =~ s/\+\+*/\+/g;
            $word =~ s/\+$//;
            $word =~ s/[kK][mM]\+*%23\+*/KM/;
            my $searchPattern = ($self->getSearchType() eq "exonumia") ? "150-149" : "147";
            $url = $rootUrl."?r=$word&st=".$searchPattern."&cat=y&im1=&im2=&ru=&ie=&ca=3&no=&v=&a=&dg=&i=&b=&m=&f=&t=&t2=&w=&mt=&u=&g=&se=&c=&wi=&sw=";
        }

        return $url;
    }

    # getItemUrl
    sub getItemUrl
    {
        my ($self, $url) = @_;
        my $absUrl = $url;
        $absUrl = "https://".(lc $self->getLang()).".numista.com" . $url if ($url !~ /^http/);
        return $absUrl;
    }

    # getCharset
    sub getCharset
    {
        my $self = shift;
        return "ISO-8859-1";
    }

    # getName
    sub getName
    {
        return "Numista (FR)";
    }

    # getAuthor
    sub getAuthor
    {
        return 'MesBedes';
    }

    # getLang
    sub getLang
    {
        return 'FR';
    }

    sub getSearchFieldsArray
    {
        return ['name', 'country', 'number1'];
    }

    # getSearchCharset
    sub getSearchCharset
    {
        my $self = shift;
        return "utf8";
    }

    # getExtra
    sub getExtra
    {
        return '';
    }

    # getNumberPasses
    sub getNumberPasses
    {
        return 1;
    }

    # changeUrl
    sub changeUrl
    {
        my ($self, $url) = @_;
        return $url;
    }

    # start
    sub start
    {
        my ($self, $tagname, $attr, $attrseq, $origtext) = @_;
        $self->{inside}->{$tagname}++;
        if ($self->{parsingList})
        {
            if ($tagname eq "link" && $attr->{rel} eq "alternate" && $attr->{href} =~ m/http.*\/catalogue\/(pieces|exonumia)/)
            {
                # un seul résultat à la recherche, directement sur la page de la pièce ou du jeton
                # tests : N#1415, N#53383
                (my $url = $attr->{href}) =~ s/.*\/catalogue\//\/catalogue\//;
                return if ($self->{itemIdx} ne -1 && $self->{itemsList}[ $self->{itemIdx} ]->{url} eq $url);
                $self->{itemIdx}++;
                $self->{itemsList}[ $self->{itemIdx} ]->{url} = $url;
            }
            elsif (($tagname eq "div") && $attr->{class} && ($attr->{class} eq "resultat_recherche") && ($attr->{class} ne "resultat_recherche_ad"))
            {
                $self->{isCoin} = 1;
                $self->{itemIdx}++;
                $self->{isInfo} = 0;
            }
            elsif (($tagname eq "div") && $attr->{class} && ($attr->{class} eq "photo_avers") && ($self->{isCoin} eq 1))
            {
                $self->{isCoin} = 2;
            }
            elsif (($tagname eq "div") && $attr->{class} && ($attr->{class} eq "photo_revers") && ($self->{isCoin} eq 2))
            {
                $self->{isCoin} = 3;
            }
            elsif (($tagname eq "div") && $attr->{class} && ($attr->{class} eq "description_piece") && ($self->{isCoin} eq 3))
            {
                $self->{isCoin} = 4;
            }
            elsif (($tagname eq "img") && ($attr->{src} =~ /gif/) && ($self->{isCoin} eq 4))
            {
                $self->{isCoin} = 5;
                $self->{itemsList}[ $self->{itemIdx} ]->{country} = $attr->{title};
            }
            elsif (($tagname eq "a") && ($attr->{href} =~ /(pieces|exonumia)(\d+)\.html/) && ($self->{isCoin} eq 5))
            {
                $self->{itemsList}[ $self->{itemIdx} ]->{url} = $attr->{href};
                # nom/série
                print "\nDBG ======= ".$attr->{href}." =========== ";
                $self->{isCoin} = 6;
                $self->{isInfo} = 1;
            }
            elsif ($self->{isCoin} eq 6)
            {
                # TODO : au 25/07/2020, les ND (non daté) ne renvoi pas la date entre parenthèse
                # année
                $self->{isCoin} = 7;
            }
            elsif ($self->{isCoin} eq 7)
            {
                # TODO : au 25/07/2020, problème des balise BR qui empêchent le remplissage référence, valeur, atelier et métal
                # TODO : ne fonctionne pas si ligne supplémentaire concernant la commémorative (une balise BR en plus)
                # par exemple 100 shillings 2017 (Elephant)
                # métal
                $self->{isCoin} = 8;
            }
            elsif ($self->{isCoin} eq 8 && $tagname eq 'em')
            {
                # skip commemorative description
                $self->{isCoin} = 7;
            }
            elsif ($self->{isCoin} eq 8)
            {
                # TODO : au 25/07/2020, problème des balise BR qui empêchent le remplissage référence, valeur, atelier et métal
                # TODO : ne fonctionne pas si ligne supplémentaire concernant la commémorative (une balise BR en plus)
                # par exemple 100 shillings 2017 (Elephant)
                # référence
                $self->{isCoin} = 9;
            }
            elsif ($self->{isCoin} eq 9)
            {
                # pièce suivante
                $self->{isCoin} = 10;
            }
        }
        else
        {
            # le titre de la page
            if ($tagname eq "script")
            {
                $self->clearAndSet();
            }
            elsif ($tagname eq "h1")
            {
                $self->{insideSerie} = 1;
            }
            elsif (($tagname eq "span") && ($self->{insideSerie} eq 1))
            {
                # attention : il n'y a pas forcément de balise <span> dans la balise <h1>
                $self->{insideSerie} = 2;
            }

            ### les infos techniques
            elsif (($tagname eq "section") && $attr->{id} && ($attr->{id} eq "fiche_caracteristiques"))
            {
                $self->{insideTech} = $self->clearAndSet();
            }
            elsif ($tagname eq 'th')
            {
                $self->{insideTech} = 2 if $self->{insideTech} eq 1;
                $self->clearAndSet();
            }
            elsif (($tagname eq "a") && ($self->{isRef} eq 1))
            {
                $self->{curInfo}->{comments} .= "\n".$self->{translations}->{references}." :";
                $self->{isRef} = 3 ;
            }
            elsif (($tagname eq "div") && $attr->{class} && $attr->{class} =~ m/tooltip/)
            {
                # don't process the descriptions of references in tooltips
                $self->{isRef} = 5 if $self->{isRef} > 0;
            }
            ### les photos
            # attention les photos sont maintenant avant les caractéristiques
            elsif (($tagname eq "div") && $attr->{id} && ($attr->{id} eq "fiche_photo"))
            {
                $self->{insidePicture} = $self->clearAndSet();
            }
            elsif (($tagname eq "a") && ($self->{insidePicture} eq 1))
            {
                # image de l'avers
                my $src1 = $attr->{href};

                # le https met la pagaille (pb de certificat ?, bug de GCstar ?)
                if (($src1 =~ /https:/)) {
                    $src1 =~ s/https\:/http\:/;
                }
                $self->{curInfo}->{picture} = $src1;
                $self->{insidePicture} = 2;
            }
            elsif (($tagname eq "img") && ($self->{insidePicture} eq 1) && ($attr->{alt} =~ /avers/))
            {
                if ($self->{curInfo}->{picture} eq "")
                {
                    # petite image de l'avers si pas de grande
                    my $srcp1 = $attr->{src};
                    $self->{curInfo}->{picture} = $srcp1;
                    $self->{insidePicture} = 2;
                }
            }
            elsif (($tagname eq "a") && ($self->{insidePicture} eq 2))
            {
                # image du revers
                my $src2 = $attr->{href};

                # le https met la pagaille (pb de certificat ?)
                if (($src2 =~ /https:/)) {
                    $src2 =~ s/https\:/http\:/;
                }
                $self->{curInfo}->{back} = $src2;
                $self->{insidePicture} = 3;
            }
            elsif (($tagname eq "img") && ($self->{insidePicture} eq 2) && ($attr->{alt} =~ /revers/))
            {
                if ($self->{curInfo}->{back} eq "")
                {
                    # petite image du revers si pas de grande
                    my $srcp2 = $attr->{src};
                    $self->{curInfo}->{back} = $srcp2;
                    $self->{insidePicture} = 3;
                }
            }

            ### la description
            elsif (($tagname eq "section") && $attr->{id} && ($attr->{id} eq "fiche_descriptions"))
            {
                $self->{insideDesc} = $self->clearAndSet() ;
            }
            elsif ($tagname eq 'h3')
            {
                $self->{insideDesc} = $self->clearAndSet() + 1 if $self->{insideDesc} eq 1;
            }
            elsif (($tagname eq "a") && ($self->{isTranche} eq 1)) #2
            {
                # grande image de la tranche
                my $src3 = $attr->{href};

                # le https met la pagaille (pb de certificat ?)
                if (($src3 =~ /https:/)) {
                    $src3 =~ s/https\:/http\:/;
                }
                $self->{curInfo}->{edge1} = $src3;
                #$self->{isTranche} = 3;
            }
            elsif (($tagname eq "img") && ($self->{isTranche} eq 1) && ($attr->{class} =~ /haut/)) #3
            {
                if ($self->{curInfo}->{edge1} eq "")
                {
                    # petit image de la tranche
                    my $srcp3 = $attr->{src};
                    $self->{curInfo}->{edge1} = $srcp3;
                    #$self->{isTranche} = 4;
                }
            }
            ### la collection
            elsif (($tagname eq "table") && $attr->{class} && ($attr->{class} eq "collection"))
            {
                $self->{insideCollec} = $self->clearAndSet() ;
            }
            elsif (($tagname eq "td") && $attr->{class} && ($attr->{class} eq "date"))
            {
                $self->{insideCollec} = 2 ;
            }
            elsif (($tagname eq "td") && $attr->{class} && ($attr->{class} eq "tirage") && ($self->{isAnnee} eq 1))
            {
                $self->{insideCollec} = 3 ;
            }
        }
    }

    # end
    sub end
    {
        my ($self, $tagname) = @_;
        $self->{inside}->{$tagname}--;
        if ($self->{parsingList})
        {

        }
        else
        {
            if ($tagname eq 'section')
            {
                # construction du nom de la monnaie
                # doit correspondre à l'ordre de création du nom dans le modèle GCCoins
                $self->{curInfo}->{name} = $self->{curInfo}->{value} ." ". $self->{curInfo}->{currency} ." ". $self->{curInfo}->{year} ." ". $self->{curInfo}->{series};
                $self->{curInfo}->{currency} = ucfirst($self->{curInfo}->{currency});
                $self->{curInfo}->{comments} =~ s/^\n*//s;
                $self->{insideTech} = 0;
                $self->{insideDesc} = 0;
                $self->clearAndSet();
            }
            elsif ($tagname eq 'script')
            {
                $self->{insideScript} = 0;
            }
            elsif ($tagname eq 'div' && $self->{isRef} eq 5)
            {
                $self->{isRef} = 3;
            }
            elsif ($tagname eq 'tr' && $self->{isAtelier} eq 1)
            {
                $self->{curInfo}->{mint} .= " - ";
            }
        }
    }

    # text
    # si zéro pièce trouvé, la fenêtre de nouvelle proposition de recherche (pays, km...) s'affiche
    sub text
    {
        my ($self, $origtext) = @_;

        # Enlève les blancs en début de chaine
        $origtext =~ s/^\s*//;
        # Enlève les blancs en fin de chaine
        $origtext =~ s/\s*$//;
        $origtext =~ s/\s+/ /g;
        return if $origtext eq '';
        $origtext =~ s/\xa0/ /gi; # &nbsp;

        if ($self->{parsingList})
        {
            # au 04/06/2020 la liste de résultat ne s'affiche plus (modification de l'intitulé pièce en résultat)
            # au 25/07/2020 la liste ne renvoi plus le bon nombre de pièces, détection fin de pièce cassé (class resultat_recherche_ad en trop google)
            # au 31/07/2021 les jetons ne sont plus trouvés (cf CT=exonumia <> coin)
            # TODO : la liste des résultats ne se remplie plus correctement, pb de balise BR
            #if ((($origtext =~ /(\d+) résultat trouvé/) || ($origtext =~ /(\d+) résultats trouvés/) || ($origtext =~ /(\d+) r..?sultats trouv..?s/) || ($origtext =~ /(\d+) r..?sultat trouv..?/)) && ($1 > 0))
            if ($self->{isCoin} eq 6)
            {
                # nom
                $self->{itemsList}[ $self->{itemIdx} ]->{name} .= $origtext;

                # valeur
                if ($origtext =~ /^([0-9]{1,10})/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{value} .= $1;
                }
                # série
                $self->{itemsList}[ $self->{itemIdx} ]->{series} .= $origtext;
            }
            elsif ($self->{isCoin} eq 7)
            {
                # année
                if (! defined $self->{itemsList}[ $self->{itemIdx} ]->{year})
                {
                    if ($origtext =~ /([0-9]{1,4}-[0-9]{1,4}|[0-9]{1,4})/)
                    {
                        $self->{itemsList}[ $self->{itemIdx} ]->{year} = $1;
                    }
                }
            }
            elsif ($self->{isCoin} eq 8)
            {
                # TODO : au 25/07/2020, si commémorative, décalage d'une balise BR

                $origtext = $self->cleanMetalText($origtext);
                # métal
                # remplir la colonne métal dans le résultat de la recherche
                # todo : trouver un autre moyen de détection du métal
                if ($origtext =~ /Argent |Or |Cuivre|Bronze|Cupro|Bi-m|Alu|Nickel|Zinc|Laiton|Fer |Acier|Alliage|Billon|Maille|Etain/i)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{metal} .= $origtext;
                }

                # rattrapage si vide : commémorative ou essai (on prend tout)
                if ($self->{itemsList}[ $self->{itemIdx} ]->{metal} eq "")
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{metal} .= $origtext;
                }
            }
            elsif ($self->{isCoin} eq 9)
            {
                # référence
                # il faut récupérer la première référence Krause (KM) seulement
                if ($origtext =~ /(KM\#\s*\d+\D?\.?\d*\D?\d*)|(KM\#\s*\d+\D?\.?\d*\D?\d*)|(KM\#\d+\D?\.?\d*\D?\d*)|(KM\#\d+\D?\.?\d*\D?\d*)\,/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} = $1;
                }
                elsif ($origtext =~ /(Y\# \d+\D?\.?\d*\D?\d*)|(Y\# \d+\D?\.?\d*\D?\d*)|(Y\#\d+\D?\.?\d*\D?\d*)|(Y\#\d+\D?\.?\d*\D?\d*)\,/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} = $1;
                }
                elsif ($origtext =~ /(C\# \d+\D?\.?\d*\D?\d*)|(C\# \d+\D?\.?\d*\D?\d*)|(C\#\d+\D?\.?\d*\D?\d*)|(C\#\d+\D?\.?\d*\D?\d*)\,/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} = $1;
                }
                elsif ($origtext =~ /(X\# \d+\D?\.?\d*\D?\d*)|(X\# \d+\D?\.?\d*\D?\d*)|(X\#\d+\D?\.?\d*\D?\d*)|(X\#\d+\D?\.?\d*\D?\d*)\,/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} = $1;
                }
                elsif ($origtext =~ /(KM\# [A-Z]{0,2}\d+\D?\.?\d*\D?\d*)|(KM\# [A-Z]{0,2}\d+\D?\.?\d*\D?\d*)|(KM\#[A-Z]{0,2}\d+\D?\.?\d*\D?\d*)|(KM\#[A-Z]{0,2}\d+\D?\.?\d*\D?\d*)\,/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} = $1;
                }
                elsif ($origtext =~ /(Y\# [A-Z]{0,2}\d+\D?\.?\d*\D?\d*)|(Y\# [A-Z]{0,2}\d+\D?\.?\d*\D?\d*)|(Y\#[A-Z]{0,2}\d+\D?\.?\d*\D?\d*)|(Y\#[A-Z]{0,2}\d+\D?\.?\d*\D?\d*)\,/)
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} = $1;
                }
                else
                {
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} = $origtext if ! defined $self->{itemsList}[ $self->{itemIdx} ]->{number1};
                }
                # on vire la virgule de fin
                $self->{itemsList}[ $self->{itemIdx} ]->{number1} =~ s/,//gi;

                # en cas d'absence de référence kreuze (antique par exemple)
                if ($self->{itemsList}[ $self->{itemIdx} ]->{number1} eq "")
                {
                    $origtext =~ s/,.*//s;
                    $self->{itemsList}[ $self->{itemIdx} ]->{number1} .= $origtext;
                }
            }
            elsif ($self->{isCoin} eq 10)
            {
                # on doit passer à la pièce suivante
                $self->{isCoin} = 0;
            }
        }
        else
        {
            if ($self->{insideSerie} eq 1)
            {
                if ($self->{inside}->{h1})
                {
                    $self->{curInfo}->{series} .= $origtext;
                }
            }
            elsif ($self->{insideSerie} eq 2)
            {
                # on complète la série avec la balise <span> si elle existe !
                $self->{curInfo}->{series} .= " (" . $origtext . ")";
                $self->{insideSerie} = 0;
            }

            elsif ($self->{insideTech} eq 2)
            {
                # TODO : au 25/07/2020, il y a confusion avec le mot "Date" sans S dans le tableau des tirages
                # en cas d'année unique, par exemple les commémoratives (cf rattrapage)
                # TODO : au 31/07/2021, il y a une ligne Numéro en plus
                foreach my $item( ( 'Country','Autorit','King','Currency','Period','Type','Year','Calend','Value',
                                    'Metal','Weight','Diameter','Depth','Form', 'Technique',
                                    'Axis','Demon','Num','Ref' ) )
                {
                    $self->{"is$item"} = $self->clearAndSet() if ($origtext =~ m/$self->{translations}->{$item}/);
                }
                $self->{insideTech} = 1 ;
            }
            elsif ($self->{isCountry} eq 1)
            {
                return if ($origtext =~ m/Jetons/i);
                # $origtext =~ s/[()]//g;
                $self->{curInfo}->{country} .= $origtext." ";
            }
            elsif ($self->{isCurrency} eq 1)
            {
                # memorize currency in case it isn't recognized in the value field
                $self->{curInfo}->{currency} .= $origtext if (! defined $self->{curInfo}->{currency} || $self->{curInfo}->{currency} =~ /\(/)
            }
            elsif ($self->{isTechnique} eq 1)
            {
                # en attendant mieux, on colle en commentaire
                $self->{curInfo}->{comments} .= "\n$self->{translations}->{Technique} : ".$origtext;
            }
            elsif ($self->{isKing} > 0 )
            {
                # en attendant mieux, on colle en commentaire
                $origtext =~ s/\s\s*/ /g;
                $self->{curInfo}->{comments} .= "\n$self->{translations}->{King} : " if $self->{isKing} eq 1;
                $self->{curInfo}->{comments} .= $origtext." ";
                $self->{isKing} = 2;
            }
            elsif ($self->{isAutorit} eq 1)
            {
                # en attendant mieux, on colle en commentaire
                $self->{curInfo}->{comments} .= "\n$self->{translations}->{lAutorit} : ".$origtext;
            }
            elsif ($self->{isPeriod} eq 1)
            {
                # en attendant mieux, on colle en commentaire
                $self->{curInfo}->{comments} .= "\n$self->{translations}->{lPeriod} : " if ($self->{curInfo}->{comments} !~ /$self->{translations}->{lPeriod}/);
                $self->{curInfo}->{comments} .= $origtext;
            }
            elsif ($self->{isType} eq 1)
            {
                $origtext =~ s/,/\./g;
                foreach my $item( ( 'coin','token','medal','an_coin','nc_coin','pattern','fantasy' ) )
                {
                    $self->{curInfo}->{type} = $item if ($origtext =~ m/$self->{translations}->{$item}/i);
                }
            }
            elsif ($self->{isYear} eq 1)
            {
                if ($origtext =~ /^([0-9]{1,4})/)
                {
                    # pour le moment c'est la première date d'une fourchette
                    # par exemple prend 1959 quand il y a 1959-1982
                    $self->{curInfo}->{year} = $1;
                    # todo : prendre la date de la recherche initiale (si elle existe)
                }
                if ($origtext =~ /^([0-9]{1,4}-[0-9]{1,4})/)
                {
                    $self->{curInfo}->{years_of_coinage} = $1;
                }
                elsif ($origtext =~ /^([0-9]{1,4})/)
                {
                    $self->{curInfo}->{years_of_coinage} = $1;
                }
            }
            elsif ($self->{isCalend} eq 1)
            {
                $self->{curInfo}->{calendar} = $origtext;
            }
            elsif ($self->{isValue} eq 1)
            {
                # on se trouve sur la ligne qui affiche : valeur+devise+(valeur+unité)
                # on remplace la virgule par le point
                # a cause de la notation américaine des nombres dans GCStar
                $origtext =~ s/,/\./g;
                # on enlève les tabulations
                $origtext =~ s/\t/ /g;
                $origtext =~ s/\n/ /s;
                $origtext =~ s/  */ /g;

                if ($origtext =~ /^([0-9]{1,3} [0-9]{3} [0-9]{3}) /)
                {
                    # on se trouve sur un format de nombre avec des espaces
                    # exemple : 1 000 000 Francs CFA (Éléphant d'Afrique)
                    $self->{curInfo}->{value} = $1;
                }
                elsif ($origtext =~ /^(\d+) |^(\d+\.?\d*) /)
                {
                    # todo : récupérer des valeurs avec décimal
                    # exemple : 2,50 euros The Family of Man
                    $self->{curInfo}->{value} = $1;
                }
                elsif ($origtext =~ /^(\d\/\d+) /)
                {
                    # on se trouve avec des fractions 1/2, 1/4, 1/8, 1/12, 1/16 ...
                    # il faut transformer en 0.50, 0.25, , 0.125, 0.083, 0.0625 ...
                    my $val = $1;
                    $val =~ s/1\/2/0\.50/;
                    $val =~ s/1\/4/0\.25/;
                    $val =~ s/1\/8/0\.125/;
                    $val =~ s/1\/12/0\.083/;
                    $val =~ s/1\/16/0\.0625/;
                    $self->{curInfo}->{value} = $val;
                }

                if ($origtext =~ /^([0-9]{1,3} [0-9]{3} [0-9]{3}) (\w+ \w+)|^([0-9]{1,3} [0-9]{3} [0-9]{3}) (\w+)/)
                {
                    # on se trouve sur un format de nombre avec des espaces
                    $self->{curInfo}->{value} = "$1 ($2)";
                    $self->{curInfo}->{currency} = $2 if !$self->{curInfo}->{currency};
                }
                elsif (($origtext =~ /^(\d+) (\w+ de \w+)/) || ($origtext =~ /^(\d+) (\w+ d'\w+)/))
                {
                    # si devise et sous-devise (plusieurs mots)
                    # pour "cent d'euro" ou "centime de franc", on récupère tout
                    # attention, il peut n'y avoir qu'un seul mot (cents)
                    $self->{curInfo}->{value} = "$1 ($2)";
                    #$self->{curInfo}->{currency} = $2 if !$self->{curInfo}->{currency};
                }
                elsif (($origtext =~ /^(\d+) (\w+ \w+)|^(\d+\.?\d*) (\w+ \w+)/) || ($origtext =~ /^(\d+) (\w+)|^(\d+\.?\d*) (\w+)/))
                {
                    # todo : récupérer aussi quand des valeurs avec décimal
                    # exemple : 2,50 euros The Family of Man
                    $self->{curInfo}->{value} = "$1 ($2)";
                    #$self->{curInfo}->{currency} = $1 if !$self->{curInfo}->{currency};
                }
                elsif ($origtext =~ /^(\d+\/\d+) (\w+)/ || $origtext =~ /(.*) \((\d+\/\d+)\)/)
                {
                    # les valeurs sous forme de fractions
                    $self->{curInfo}->{value} = "$2 ($1)";
                    #$self->{curInfo}->{currency} = $1 if !$self->{curInfo}->{currency};
                }
                if ($self->{curInfo}->{value} eq "")
                {
                    # si la valeur est vide, on peut rattraper avec la série
                    if (($self->{curInfo}->{series} =~ /^(\d+) /) || ($self->{curInfo}->{series} =~ /^(\d\/\d+) /))
                    {
                        $self->{curInfo}->{value} = $1;
                    }
                }
                if ($self->{curInfo}->{currency} eq "")
                {
                    # si la devise est vide, on peut rattraper avec la série
                    if (($self->{curInfo}->{series} =~ /^\d+ (\w+)/) || ($self->{curInfo}->{series} =~ /^\d\/\d+ (\w+)/))
                    {
                        $self->{curInfo}->{currency} = $1;
                    }
                }
            }
            elsif ($self->{isMetal} eq 1)
            {
                # todo : parfois le pour mille est un carré 
                # il faudrait mettre le bon caractère
                # problème de codification ISO-8859-1 vers UTF8
                $origtext =~ s/&#8240;/‰/gi;
                $origtext =~ s/&permil;/‰/gi;
                $origtext =~ s/‰/‰/g;

                # uniformiser les métaux
                $origtext =~ s/Cupronickel/Cupro-nickel/gi;
                $origtext =~ s/Bimétallique/Bi-métallique/gi;
                # nouveau champ métal avec plusieurs valeurs possibles
                # chaque valeur séparée par une virgule
                # todo : revoir les types de séparateur existant sur Numista
                # exemple 2 euros All 2007 : Bi-métallique ; centre : maillechort - anneau : cupronickel
                # exemple 2 livres Gib 1998 : Bimétallique : centre en cupronickel, anneau en laiton
                # exemple 20 francs Mon 1992 : Trimétallique : Cu 92%, Al 6%, Ni 2% / nickel / Cu 92%, Al 6%, Ni 2%
                if ($origtext =~ /(\d+\,?\d*)‰/)
                {
                    # remplacer la virgule décimale par un point sinon 2 métaux au lieu d'un seul
                    # attention, le point peut servir pour le séparateur décimal à la place de la virgule
                    # exemple : argent 999,9‰
                    $origtext =~ s/\,/\./;
                }
                $origtext =~ s/ \: | \(|\)| \; | - | et | ou | \+ | entouré | \/ /\,/gi;
                $self->{curInfo}->{metal} .= $origtext;
            }
            elsif ($self->{isWeight} eq 1)
            {
                # on remplace la virgule par le point
                $origtext =~ s/,/\./g;
                # on rajoute la détection des poids de plus de 1 000 g
                if (($origtext =~ /^([0-9]{1,3} [0-9]{3}) g/) || ($origtext =~ /(\d+\.?\d*) g/))
                {
                    $self->{curInfo}->{weight} = $1;
                }
            }
            elsif ($self->{isDiameter} eq 1)
            {
                $origtext =~ s/,/\./g;
                foreach my $char (split('', $origtext)) {
                    print "$char ".sprintf("%02x",ord($char))." ";
                }
                if ($origtext =~ /(\d+\.?\d*) mm/)
                {
                    $self->{curInfo}->{diameter} = $1;
                }
            }
            elsif ($self->{isDepth} eq 1)
            {
                $origtext =~ s/,/\./g;
                if ($origtext =~ /(\d+\.?\d*) mm/)
                {
                    $self->{curInfo}->{depth} = $1;
                }
            }
            elsif ($self->{isForm} eq 1)
            {
                $self->{curInfo}->{form} .= $origtext;
            }
            elsif ($self->{isAxis} eq 1)
            {
                # orientation
                # Frappe monnaie = Monnaie = monetary
                # Frappe médaille = Médaille = medal
                if ($origtext =~ /Frappe monnaie/)
                {
                    $self->{curInfo}->{axis} = "monetary";
                }
                elsif ($origtext =~ /Frappe médaille/)
                {
                    $self->{curInfo}->{axis} = "medal";
                }
            }
            elsif ($self->{isDemon} eq 1)
            {
                # todo : mettre un champs démonétisée dans le modèle de collection GCCoins ?
                $self->{curInfo}->{comments} .= "\n$self->{translations}->{Demon} : ".$origtext."\n";
            }
            elsif ($self->{isNum} eq 1)
            {
                if ($origtext =~ /^(N)$/)
                {
                    # TODO pour mise au point
                    $self->{curInfo}->{comments} .= "\n$self->{translations}->{number} Numista : ".$origtext;
                }
                elsif ($origtext =~ /^(\#)/)
                {
                    # TODO pour mise au point
                    $self->{curInfo}->{comments} .= $1;
                }
                elsif ($origtext =~ /^(\d+)/)
                {
                    # TODO pour mise au point
                    $self->{curInfo}->{comments} .= $1;
                    $self->{curInfo}->{number1} = $1;
                    $self->{curInfo}->{catalogue1} = 'Numista';
                }
            }
            elsif ($self->{isRef} eq 1)
            {
                # test niveau 1
                # rien ?
            }
            elsif ($self->{isRef} eq 3)
            {
                # test niveau 2
                # avant le 04/10/2019 le contenu de la balise <abbr> (KM) + la valeur (#757)
                # modification après le 04/10/2019 : KM dans la balise <abbr> et la valeur (#757) en dehors
                # modification après 31/07/2021 : plus de balise <abbr>, maintenant c'est dans un lien <a>
                return if $origtext eq ',';
                $self->{curInfo}->{comments} .= "\n  ".$origtext;
                $self->{processedNumber} = "X";
                $self->{processedNumber} = "3" if ! defined $self->{curInfo}->{number3};
                $self->{processedNumber} = "2" if ! defined $self->{curInfo}->{number2};
                $self->{processedNumber} = "1" if ! defined $self->{curInfo}->{number1};
                $self->{curInfo}->{"catalogue$self->{processedNumber}"} = $origtext;
                $self->{curInfo}->{"catalogue$self->{processedNumber}"} = "World Coins"
                    if ($origtext =~ /^(KM|Y|C|X)$/);
                $self->{curInfo}->{"number$self->{processedNumber}"} = $origtext
                    if ($origtext =~ /^(KM|Y|C|X)$/);
                $self->{isRef} = 4 ;
            }
            elsif ($self->{isRef} eq 4)
            {
                # la suite de la balise <td> ? (entre a et div) :
                $self->{curInfo}->{comments} .= $origtext;
                if ($origtext =~ /#?\s*([A-Za-z]*\s*\d+)|#?\s*(\d+\D?\.?\d*\D?\d*)|(\d+\D?\.?\d*\D?\d*)|([A-Za-z]{0,2}\s*\d+\D?\.?\d*\D?\d*)/)
                {
                    $self->{curInfo}->{"number$self->{processedNumber}"} .= $1;
                    # on vire la virgule
                    $self->{curInfo}->{"number$self->{processedNumber}"} =~ s/,//gi;
                    # on vire l'espace dedans pour faciliter la recherche par référence
                    $self->{curInfo}->{"number$self->{processedNumber}"} =~ s/ //;
                    if ($self->{processedNumber} eq "3" && $self->{curInfo}->{catalogue3} eq "World Coins")
                    {
                        # always use World Coins catalogue for 2nd référence if present (3rd)
                        ($self->{curInfo}->{number2},$self->{curInfo}->{number3}) = ($self->{curInfo}->{number3},$self->{curInfo}->{number2});
                        ($self->{curInfo}->{catalogue2},$self->{curInfo}->{catalogue3}) = ($self->{curInfo}->{catalogue3},$self->{curInfo}->{catalogue2});
                    }
                }
                $self->{isRef} = 3 if ($origtext =~ m/,$/);
            }
            elsif ($self->{insideDesc} eq 2)
            {
                foreach my $item(('Commemo','Avers','Revers','Tranche','Atelier','Comment','Voir'))
                {
                    $self->{"is$item"} = $self->clearAndSet() if ($origtext =~ m/$self->{translations}->{$item}/);
                }
                $self->{insideDesc} = 1 ;
            }
            elsif ($self->{isCommemo} eq 1)
            {
                # permet de prendre l'information des pièces commémoratives
                $self->{curInfo}->{comments} .= "\n$self->{translations}->{lCommemo} : ".$origtext;
            }
            elsif ($self->{isAvers} eq 1)
            {
                $self->{curInfo}->{head} .= "".$self->formatDescription($origtext)." ";
            }
            elsif ($self->{isRevers} eq 1)
            {
                $self->{curInfo}->{tail} .= "".$self->formatDescription($origtext)." ";
            }
            elsif ($self->{isTranche} eq 1)
            {
                $self->{curInfo}->{edge} .= "".$self->formatDescription($origtext)." ";

                # enlever le point de fin de ligne pour le type de tranche seulement
                # todo : ne marche pas avec les phrases complètes
                $origtext =~ /([^:]*)\s*:\s/;
                if (! $self->{curInfo}->{edge_type})
                {
                    $self->{curInfo}->{edge_type} = $1;
                    # si vide on prend tout
                    $self->{curInfo}->{edge_type} .= $origtext
                        if ($1 eq "");
                }
            }
            elsif ($self->{isAtelier} eq 1)
            {
                # todo : voir à prendre le contenu d'un tableau (actuellement ne fonctionne pas avec l'allemagne)
                $self->{curInfo}->{mint} .= "".$origtext." ";
            }
            elsif ($self->{isComment} eq 1)
            {
                $self->{curInfo}->{comments} .= "\n\n".$origtext;
            }
            elsif (($self->{insideCollec} eq 3))
            {
                if ($self->{inside}->{td})
                {
                    # prend la quantité fabriquée de l'année recherchée
                    #        voir tableau année/tirage
                    # actuellement, c'est la première quantité qui est sélectionnée
                    # l'année recherchée devrait se trouver dans $self->{curInfo}->{year}
                    if (($origtext =~ /^([0-9]{1,3} [0-9]{3} [0-9]{3} [0-9]{3})/) || ($origtext =~ /^([0-9]{1,3} [0-9]{3} [0-9]{3})/)
                         || ($origtext =~ /^([0-9]{1,3} [0-9]{3})/) || ($origtext =~ /^([0-9]{1,3})/))
                    {
                        $self->{curInfo}->{quantity} = $1;
                        $self->{insideCollec} = 0;
                    }
                }
            }
            # recherche de la bonne ligne du tirage
            # todo : à finir
            elsif ($self->{insideCollec} eq 2)
            {
                # on est sur une ligne de date
                if ($self->{inside}->{td})
                {
                    if (($origtext =~ /^([0-9]{1,4})/) || ($origtext =~ /^ND \(([0-9]{1,4})/))
                    {
                        # TODO : rattrapage, année peut être vide si pb date sans S
                        # attention au ND (non daté)
                        if (!$self->{curInfo}->{year})
                        {
                            $self->{curInfo}->{year} = $1;
                        }
                        # TODO : rattrapage, année de fabrication peut être vide si pb date sans S
                        if (!$self->{curInfo}->{years_of_coinage})
                        {
                            $self->{curInfo}->{years_of_coinage} = $1;
                        }
                        # on est sur la ligne de l'année recherchée ou celle-ci est vide
                        if (($self->{curInfo}->{year} eq $1) || ($self->{curInfo}->{year} eq ""))
                        {
                            $self->{isAnnee} = 1;
                            if (($origtext =~ /^[0-9]{1,4} (\w+)/) || ($origtext =~ /^ND ([0-9]{1,4}) (\w+)/))
                            {
                                 # todo : on récupère les lettres d'atelier qui se trouvent après l'année
                                 $self->{curInfo}->{city_letter} = $1;
                            }
                        }
                        else
                        {
                            $self->{isAnnee} = 0;
                        }
                    }
                }
            }
        }
    }

    sub formatDescription
    {
        # improve the formatting of the descriptions of obverse, reverse and edge
        # search and process mint master informations
        my ($self, $origtext) = @_;

        # on insère un saut de ligne avant le mot "lettering :"
        $origtext =~ s/^$self->{translations}->{lettering}/\n$self->{translations}->{lettering}/;
        # on insère un saut de ligne avant le mot "traduction :"
        $origtext =~ s/^$self->{translations}->{translation}/\n$self->{translations}->{translation}/;
        # on insère un saut de ligne avant le mot "graveur :"
        $origtext =~ s/^($self->{translations}->{engraver})/\n$1/;

        if ($self->{isMintmaster} eq 1)
        {
            $self->{curInfo}->{mintmaster} .= ", "
                if $self->{curInfo}->{mintmaster};
            $self->{curInfo}->{mintmaster} .= $origtext
               if (! $self->{curInfo}->{mintmaster} || ! ($self->{curInfo}->{mintmaster} =~ m/$origtext/));
            $self->{isMintmaster} = 0;
        }
        elsif ($origtext =~ m/$self->{translations}->{engraver}\s?:\s*/)
        {
            $self->{isMintmaster} = 1;
        }
        return $origtext;
    }

    # new
    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        $self->{hasField} = {
        name => 1,
        country => 1,
        number1 => 1,
        number2 => 1,
        year => 1,
        series => 1,
        value => 1,
        mint => 1,
        metal => 1,
        };

        bless ($self, $class);

        $self->initTranslations;

        return $self;
    }

    # getFields
    sub getReturnedFields
    {
        my $self = shift;
        $self->{hasField} = {
        name => 1,
        country => 1,
        number1 => 1,
        number2 => 1,
        year => 1,
        series => 1,
        value => 1,
        mint => 1,
        metal => 1,
        };
    }

    sub initTranslations
    {
        my $self = shift;

        $self->{translations} = {
            Country    => "Emetteur",
            Autorit    => "Autorit",
            King       => "Roi",
            Period     => "P..?riode", # pattern de recherche
            Type       => "Type",
            Calend     => "Calendrier",
            Value      => "Valeur",
            Currency   => "Devise",
            Metal      => "Composition",
            Weight     => "Poids",
            Diameter   => "Diam..?tre",
            Depth      => "Epaisseur",
            Form       => "Forme",
            Technique  => "Technique",
            Axis       => "Orientation",
            Demon      => "Démonétisée ",
            Ref        => "R..?f..?rences",
            #              TODO : au 31/07/2021, il y a une ligne Numéro en plus
            Num        => "Num..?ro",
            #              TODO : au 25/07/2020, il y a confusion avec le mot "Date" sans S dans le tableau des tirages
            #              en cas d'année unique, par exemple les commémoratives (cf rattrapage)
            Year       => "Dates?",

            Commemo    => "Pi..?ce comm..?morative",  # pattern de recherche
            Avers      => "Avers",
            Revers     => "Revers",
            Tranche    => "Tranche",
            Atelier    => "Atelier",
            Comment    => "Commentaires",
            Voir       => "(Voir aussi|Obtenir cette)",
            EndRevers  => "Gestion", # zone Gestion de ma collection
            EndAvers   => "Gestion", # zone Gestion de ma collection

            coin       => "Pi..?ces? courantes?",
            token      => "(Jetons?|Objets utilitaires|M..?taux pr..?cieux)",
            medal      => "M..?dailles?",
            an_coin    => "Pi..?ces? circulantes? comm..?moratives?",
            nc_coin    => "(Pi..?ces? non circulantes?|Pi..?ces? pour collectionneurs)",
            pattern    => "Essais?",
            fantasy    => "(Objets|Monnaies) de fantaisie",

            translation => "Traduction",
            engraver    => "Graveur",
            lettering   => "Inscription",
            lPeriod     => "Période",              # intitulé pour affichage
            lCommemo    => "Pièce commémorative",  # intitulé pour affichage
            lAutorit    => "Autorité",             # intitulé pour affichage

            # for output
            number     => "Numéro",
            references => "Références",
        }
    }

    # clear all flags and set one
    sub clearAndSet
    {
        my $self = shift;

        $self->{isCommemo} = 0 ;
        $self->{isAtelier} = 0 ;
        $self->{isTranche} = 0 ;
        $self->{isComment} = 0 ;
        $self->{isAvers} = 0 ;
        $self->{isRevers} = 0 ;
        $self->{isNum} = 0;
        $self->{isRef} = 0;
        $self->{isMintmaster} = 0;

        $self->{isWeight} = 0;
        $self->{isValue} = 0;
        $self->{isYear} = 0;
        $self->{isMetal} = 0;
        $self->{isDiameter} = 0;
        $self->{isDepth} = 0;
        $self->{isForm} = 0;
        $self->{isAxis} = 0;
        $self->{isCalend} = 0;
        $self->{isDemon} = 0;
        $self->{isCountry} = 0;
        $self->{isAnnee} = 0;
        $self->{isType} = 0;
        $self->{isPeriod} = 0;
        $self->{isCurrency} = 0;
        $self->{isAutorit} = 0;
        $self->{isKing} = 0;
        $self->{isTechnique} = 0;

        $self->{insidePicture} = 0 ;
        $self->{insideSerie} = 0 ;
        $self->{insideCollec} = 0 ;
        return 1;
    }

    sub cleanMetalText
    {
        my ($self, $text) = @_;

        # sanitize the text if necessary
        # done on demand instead of systematically processing all the HTML page as before (in preprocess sub)
        $text =~ s/⌀/diam/;

        return $text;
    }

    # preProcess
    sub preProcess
    {
        my ($self, $html) = @_;

        # initialisation
        $self->{isInfo} = 0;
        $self->{isCoin} = 0;

        # remise à zéro pour recherche suivante

        $self->clearAndSet();
        $self->{insideTech} = 0 ;
        $self->{insideDesc} = 0 ;

        $self->{insideScript} = 0;

        $self->{curInfo}->{website} = $self->{loadedUrl} if (! $self->{parsingList});

        return $html;

        # TODO : if the following substitutions are required, they should be done to the target fields
        # and not the whole web page
        $html =~ s/&ndash;/ /gi;
        $html =~ s/&nbsp;/ /gi;

        # on remplace les caractères html spéciaux
        $html =~ s/&#146;/'/gm;
        $html =~ s/&#039;/'/gm;
        $html =~ s/&#133;/.../gm;
        $html =~ s/&#156;/oe/gm;
        $html =~ s/&#080;/€/gm;
        $html =~ s/&#x92;/'/gi;
        $html =~ s/&#092;/'/gm;
        $html =~ s/&#149;/*/gi;
        $html =~ s/&#133;/.../gi;
        $html =~ s/&#x85;/.../gi;
        $html =~ s/&#x8C;/OE/gi;
        $html =~ s/&#x9C;/oe/gi;

        # attention le champ de la valeur n'accepte pas le 1/2 ou 1/4
        $html =~ s|&frac14;|0\.25|gi;
        $html =~ s|&frac12;|0\.50|gi;
        $html =~ s|&#188;|0\.25|gi;
        $html =~ s|&#189;|0\.50|gi;

        #todo : remplacer les caractères spéciaux (point,• ...) qui s'affichent mal ()
        # surtout les "pour mille" : ‰
        $html =~ s/&#8240;/‰/gi;
        $html =~ s/&permil;/‰/gi;

        # on remplace les flêches de l'orientation
        $html =~ s/&uarr;/A/gi;
        $html =~ s/&darr;/V/gi;

        if ($self->{parsingList})
        {

        }
        else
        {
            # on remplace les mises en forme html
            $html =~ s/<strong>|<\/strong>//gim;
            $html =~ s/<b>|<\/b>//gim;
            $html =~ s/<i>|<\/i>//gim;
            $html =~ s/<ul>|<\/ul>/\n/gim;
            $html =~ s/<li>([^<])/- $1/gim;
            $html =~ s|([^>])</li>|$1\n|gim;
            $html =~ s|<br ?/?>|\n|gi;
            $html =~ s|<br>|\n|gi;
            $html =~ s/<em>|<\/em>//gim;
        }
        return $html;
    }

}

1;
