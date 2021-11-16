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
        Items => {0 => 'Pièce',
                  1 => 'Pièce',
                  X => 'Pièces',
                  I1 => 'Une pièce',
                  D1 => 'La pièce',
                  DX => 'Les pièces',
                  DD1 => 'De la pièce',
                  M1 => 'Cette pièce',
                  C1 => 'e pièce',
                  DA1 => 'e pièce',
                  DAX => 'e pièces',
                  T => 'tes',
                  GEN => 'e'},
        NewItem => 'Nouvelle carte postale',
		#  => ' ',
		 Generality => 'Généralité',
					Flag of the country => 'Drapeau',
					Legend of the postcard => 'Légende de la Carte Postale',
					Country => 'Pays',
					Front postcard => 'Recto Carte Postale',
					Back postcard => 'Verso Carte Postale',
					Postcard type => 'Type Carte Postale',
							Black & white => 'Noir&Blanc',
							black & white colorized => 'Noir&Blanc colorisée',
							black & white multiviews=> 'Noir&Blanc Multivues',
							black & white multiviews colorized=> 'Noir&Blanc Multivues Colorisée',
							color => 'Couleur',
							color multiviews => 'Couleur Multivues',
							black & white photo card => 'Carte Photo Noir&Blanc',
							black & white colorized photo card => 'Carte Photo Noir&Blanc Colorisée',
							black & white multiviews photo card => 'Carte Photo Noir&Blanc Multivues',
							black & white colorized multiviews photo card => 'Carte Photo Noir&Blanc Multivues Colorisée',
							color photo card => 'Carte Photo Couleur',
							multiviews color photo card => 'Carte Photo Couleur Multivues',
							mailArt postcard => 'MailArt',
							collage postcard => 'Collage',
							Not define => 'Non Définie',
							
					Period of the postcard => 'Époque de la carte postale',
							Precursor => 'Précurseur',
							Old => 'Ancienne',
							Semi-modern => 'Semie-Moderne',
							Modern => 'Moderne',
							Contemporary => 'Contemporaine',
							To define => 'Á Définir',
							
					Format of the postcard=> 'Format de la carte Postale',
							Horizontal => 'Horizontale',
							Vertical => 'Verticale',
							Triangular => 'Triangulaire',
							Circular => 'Circulaire',
							Oval=> 'Ovale',
							
		 Specifications => 'Caractéristiques',
					State of the postcard => 'État de la Carte Postale',
						New => 'Neuve',
						Excellent condition => 'Excellent État',
						Very good condition => 'Très bon État',
						Good condition => 'Bon État',
						Average condition => 'État Moyen',
						Mediocre condition => 'État Médiocre',
						Bad condition => 'Mauvais État',
						To replace as soon as possible => 'Á remplacer dès que possible',
						
					Dimensions => 'Dimensions',
					Numbering => 'Numérotation',
							
					Editor => 'Éditeur',
					Number of printed card => 'Tirage',
							
					Has traveled => 'A Voyagée',
					Interesting cancellation => 'Oblitération intéressante',
					Photographer=> 'Photographe',
							
					Observations => 'Observations',
					
		 Management Collection => 'Gestion Collection',
					Possess => 'Possédée',
					Search it => 'La Rechercher',
					Where you buy it => 'Lieu d'Achat',
						Shop => 'Boutique',
						Bid => 'Enchères',
						Salon Cartophilic => 'Salon Cartophile',
						Delcampe => 'Delcampe',
						Ebay => 'Ebay',
						Internet => 'Internet',
						Exchange => 'Échange',
						Donation => 'Don',
						I don't remenber => 'Je ne sais plus',
					Order date => 'Date de commande',
					Receipt date => 'Date réception',
					Purchase price (£) (excluding delivery charges) => 'Prix Achat (€) (hors frais de livraison)',
					Estimated value (£) (average of Internet sales) => 'Valeur Estimée (€) (moyenne des ventes sur internet)',
					Remarks => 'Remarques',
		 Metadata => 'Métadonnées',
					City - Place => 'Ville',
					Region => 'Région',
					Operative word 01 => 'Mot clé 01',
					Operative word 02 => 'Mot clé 02',
					Operative word 03 => 'Mot clé 03',
					Operative word 04 => 'Mot clé 04',
					
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 ## => ' ',
		 
		  
        
     );
}

1;
