{
    package GCLang::DE::GCModels::GCfilms;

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
    
        Description => 'Movies collection',
        Items => 'Filme',
        NewItem => 'Neuer Film',
    
    
        Id => 'Kennung',
        Title => 'Titel',
        Date => 'Datum',
        Time => 'Länge',
        Director => 'Regisseur',
        Country => 'Land',
        MinimumAge => 'Altersfreigabe',
        Genre => 'Genre',
        Image => 'Bild',
        Original => 'Originaltitel',
        Actors => 'Besetzung',
        Comment => 'Kommentar',
        Synopsis => 'Beschreibung',
        Seen => 'Gesehen',
        Number => '# der Medien',
        Rating => 'Bewertung',
        Format => 'Format',
        Url => 'Internetseite',
        Place => 'Ort',
        Audio => 'Audio',
        Video => 'Video format',
        Trailer => 'Video file',
        Serie => 'Sammlung',
        Rank => 'Teil/Folge',
        Subtitles => 'Untertitel',
        Borrower => 'Entleiher',
        LendDate => 'verliehen am',
        History => 'Verlauf',

        PanelSeenYes => 'Film bereits gesehen',
        PanelSeenNo => 'Film noch nicht gesehen',

        AgeUnrated => 'Unbewertet',
        AgeAll => 'Jedes Alter',
        AgeParent => 'Aufsicht der Eltern',

        GroupMain => 'Wichtigste Felder',
        GroupInfo => 'Allgemein',
        GroupDetails => 'Details',
        GroupLending => 'Verleih',

        PanelCompact => 'Compact',
        PanelReadOnly => 'Read Only',
        PanelForm => 'Tabs',

        Information => 'Informationen',
        Languages => 'Sprachen',
        Encoding => 'Codierung',

        FilterAudienceAge => 'Altersfreigabe',
        FilterSeenNo => 'Noch _nicht gesehen',
        FilterRatingSelect => 'Bewertung _mindestens...',
     );
}

1;
