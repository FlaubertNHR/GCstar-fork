{
    package GCLang::FR::GCModels::GCboardgames;

    use utf8;
###################################################
#
#  Copyright 2005-2007 Tian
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
    
        CollectionDescription => 'Collection de jeux de plateau',
        Items => {0 => 'Jeu',
                  1 => 'Jeu',
                  X => 'Jeux'},
        NewItem => 'Nouveau jeu',
    
        Id => 'Id',
        Name => 'Nom',
        Original => 'Nom original',
        Box => 'Image de la boîte',
        DesignedBy => 'Créé par',
        PublishedBy => 'Distribué par',
        Players => 'Nombre de joueurs',
        PlayingTime => 'Durée d\'une partie',
        SuggestedAge => 'Age suggéré',
        OtherNames => 'Autres noms',
        Released => 'Date de sortie',
        Description => 'Description',
        Category => 'Categorie',
        Mechanics => 'Systèmes de jeu',
        ExpandedBy => 'Extensions existantes',
        ExpansionFor => 'Extension pour',
        Url => 'Page web',
        Rating => 'Note',
        LastPlayed => 'Dernière partie',
        CompleteContents => 'Contenu complet',
        Condition => 'Etat',
        Photos => 'Images',
        Photo1 => 'Première image',
        Photo2 => 'Deuxième image',
        Photo3 => 'Troisième image',
        Photo4 => 'Quatrième image',
        Comments => 'Commentaires',

        Perfect => 'Parfait',
        Good => 'Bon',
        Average => 'Moyen',
        Poor => 'Mauvais',

        CompleteYes => 'Contenu complet',
        CompleteNo => 'Pièces manquantes',

        General => 'Général',
        Details => 'Détails',
        Personal => 'Personnel',
        Information => 'Informations',

        FilterRatingSelect => '_Notes au moins égales à...',
     );
}

1;
