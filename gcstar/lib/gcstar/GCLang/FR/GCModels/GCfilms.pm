{
    package GCLang::FR::GCModels::GCfilms;

    use utf8;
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
    use base 'Exporter';

    our @EXPORT = qw(%lang);

    our %lang = (
    
        Description => 'Collection de films',
        Items => 'Films',
        NewItem => 'Nouveau film',
    
    
        Id => 'Id',
        Title => 'Titre',
        Date => 'Date de sortie',
        Time => 'Durée',
        Director => 'Réalisateur',
        Country => 'Nationalité',
        MinimumAge => 'Age minimum',
        Genre => 'Genres',
        Image => 'Image',
        Original => 'Titre original',
        Actors => 'Acteurs',
        Comment => 'Commentaires',
        Synopsis => 'Synopsis',
        Seen => 'Film déjà vu',
        Number => 'Nombre',
        Rating => 'Note',
        Format => 'Format',
        Url => 'URL de la fiche',
        Place => 'Emplacement',
        Audio => 'Audio',
        Video => 'Format vidéo',
        Trailer => 'Fichier vidéo',
        Serie => 'Série',
        Rank => 'Rang',
        Subtitles => 'Sous-titres',
        Borrower => 'Emprunteur',
        LendDate => 'Date d\'emprunt',
        History => 'Historique des emprunts',

        PanelSeenYes => 'Vu',
        PanelSeenNo => 'Non vu',

        AgeUnrated => 'Inconnu',
        AgeAll => 'Aucune restriction',
        AgeParent => 'Accord parental',

        GroupMain => 'Principaux éléments',
        GroupInfo => 'Fiche du film',
        GroupDetails => 'Détails',
        GroupLending => 'Emprunts',

        PanelCompact => 'Compact',
        PanelReadOnly => 'Read Only',
        PanelForm => 'Tabs',

        Information => 'Informations',
        Languages => 'Langues',
        Encoding => 'Encodage',

        FilterAudienceAge => 'Age du public',
        FilterSeenNo => '_Films non vus',
        FilterRatingSelect => 'Notes au moins égales à...',
     );
}

1;
