{
    package GCLang::FR::GCModels::GCTVseries;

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
    
        CollectionDescription => 'Collection de séries TV',
        Items => {0 => 'Série',
                  1 => 'Série',
                  X => 'Livres'},
        NewItem => 'Nouvelle série',
    
    
        Id => 'Id',
        Name => 'Nom',
        Series => 'Série',
        Season => 'Saison',
        Part => 'Partie',
        Title => 'Titre',
        Seen => 'Déjà vu',
        FirstAired => 'Première diffusion',
        Time => 'Durée épisode',
        Country => 'Pays',
        Director => 'Réalisateur',
        Producer => 'Producteur',
        Music => 'Musique',
        MinimumAge => 'Age minimum',
        Image => 'Image',
        Genre => 'Genre',

        Actors => 'Acteurs',
        Actor => 'Acteur',
        Role => 'Rôle',
        Synopsis => 'Synopsis',

        Episodes => 'Episodes',

        Audio => 'Audio',
        Subtitles => 'Sous-titres',
        Trailer => 'Fichier vidéo',
        Format => 'Format',
        Comment => 'Commentaires',
        Url => 'Page web',

        SeenYes => 'Vu',
        SeenNo => 'Non vu',

        AgeUnrated => 'Inconnu',
        AgeAll => 'Aucune restriction',
        AgeParent => 'Accord parental',

        Main => 'Principaux éléments',
        General => 'Général',
        Details => 'Détails',

        Information => 'Informations',
        Languages => 'Langues',
        Encoding => 'Encodage',

        FilterAudienceAge => 'Age du public',
        FilterSeenNo => 'Films _non vus',
        FilterSeenYes => 'Films _déjà vus',
        FilterRatingSelect => 'Notes au moins égales à...',

        ExtractSize => 'Dimensions',
     );
}

1;
