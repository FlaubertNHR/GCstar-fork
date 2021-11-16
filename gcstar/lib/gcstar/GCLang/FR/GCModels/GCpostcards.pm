{
    package GCLang::FR::GCModels::GCpostcards;

    use utf8;
###################################################
#
#  Copyright 2005-2021 Lao-collectibles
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
    use base 'Exporter';

    our @EXPORT = qw(%lang);

    our %lang = (

        CollectionDescription => 'Collection de cartes postales',
        Items => {0 => 'Carte',
                  1 => 'Carte',
                  X => 'Cartes',
                  I1 => 'Une carte',
                  D1 => 'La carte',
                  DX => 'Les cartes',
                  DD1 => 'De la carte',
                  M1 => 'Cette carte',
                  C1 => 'e carte',
                  DA1 => 'e carte',
                  DAX => 'e cartes',
                  T => 'tes',
                  GEN => 'e'},
        NewItem => 'Nouvelle carte postale',

		Generality => 'Généralités',
					Flag => 'Drapeau',
					Legend => 'Légende',
					Country => 'Pays', 
					"Front postcard" => 'Recto',
					"Back postcard" => 'Verso',
					Type => 'Type',
                            "Black & white" => 'Noir&Blanc',
                            "black & white colorized" => 'Noir & blanc colorisée',
                            "black & white multiviews" => 'Noir & blanc multivues',
                            "black & white multiviews colorized" => 'Noir & blanc multivues colorisée',
                            color => 'Couleur',
                            "color multiviews" => 'Couleur multivues',
                            "black & white photo card" => 'Carte photo noir & blanc',
                            "black & white colorized photo card" => 'Carte photo noir & blanc colorisée',
                            "black & white multiviews photo card" => 'Carte photo noir& blanc multivues',
                            "black & white colorized multiviews photo card" => 'Carte photo noir & blanc multivues colorisée',
                            "color photo card" => 'Carte photo couleur',
                            "multiviews color photo card" => 'Carte photo couleur multivues',
                            "mailArt postcard" => 'Mail art',
                            "collage postcard" => 'Collage',
                            "Not defined" => 'Non définie',
                            
                    "Period" => 'Époque',
                            Precursor => 'Précurseur',
                            Old => 'Ancienne',
                            "Semi-modern" => 'Semi-moderne',
                            Modern => 'Moderne',
                            Contemporary => 'Contemporaine',
                            "To define" => 'Á définir',
                            
                    "Format" => 'Format',
                            Horizontal => 'Horizontale',
                            Vertical => 'Verticale',
                            Triangular => 'Triangulaire',
                            Circular => 'Circulaire',
                            Oval=> 'Ovale',
                            Other => 'Autre',
                            
        Specifications => 'Caractéristiques',
                    Condition => 'État',
                        New => 'Neuve',
                        "Excellent condition" => 'Excellent état',
                        "Very good condition" => 'Très bon état',
                        "Good condition" => 'Bon état',
                        "Average condition" => 'État moyen',
                        "Mediocre condition" => 'État médiocre',
                        "Bad condition" => 'Mauvais état',
                        "To replace as soon as possible" => 'Á remplacer dès que possible',
                        
                    Dimensions => 'Dimensions',
                    Numbering => 'Numérotation',
                            
                    Editor => 'Éditeur',
                    "Number of printed card" => 'Tirage',
                            
                    "Has traveled" => 'A voyagée',
                    "Interesting cancellation" => 'Oblitération intéressante',
                    Photographer=> 'Photographe',
                    
                    Observations => 'Observations',
                    
        "Collection Management" => 'Gestion de la collection',
                    Owned => 'Possédée',
                    "Search for it" => 'A rechercher',
                    "Origin" => 'Origine',
                        Shop => 'Boutique',
                        Bid => 'Enchères',
                        "Cartophilic event" => 'Salon cartophile',
                        Delcampe => 'Delcampe',
                        Ebay => 'Ebay',
                        Internet => 'Internet',
                        Exchange => 'Échange',
                        Donation => 'Don',
                        "I don't remember" => 'Je ne sais plus',
                    "Order date" => 'Date de commande',
                    "Receipt date" => 'Date de réception',
                    "Purchase price (£) (excluding delivery charges)" => 'Prix Achat (€) (hors frais de livraison)',
                    "Estimated value (£) (average of Internet sales)" => 'Valeur Estimée (€) (moyenne des ventes sur internet)',
                    Remarks => 'Remarques',
        "Metadata" => 'Métadonnées',
                    "City - Place" => 'Ville',
                    Region => 'Région',
                    "Operative word 01" => 'Mot clé 01',
                    "Operative word 02" => 'Mot clé 02',
                    "Operative word 03" => 'Mot clé 03',
                    "Operative word 04" => 'Mot clé 04',
                    


         
         
          
        
     );
}

1;
