{
    package GCLang::IT::GCModels::GCfilms;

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
        Items => 'Films',
        NewItem => 'Nuovo film',
    
    
        Id => 'Id',Titolo
        Title => 'Title',
        Date => 'Data',
        Time => 'Dureta',
        Director => 'Regista',
        Country => 'Nazionalità',
        MinimumAge => 'Età minima',
        Genre => 'Genere',
        Image => 'Immagine',
        Original => 'Titolo originale',
        Actors => 'Cast',
        Comment => 'Commento',
        Synopsis => 'Trama',
        Seen => 'Già visto',
        Number => 'Numero',
        Rating => 'Valutazione',
        Format => 'Tipo',
        Url => 'URL',
        Place => 'Luogo',
        Audio => 'Audio',
        Video => 'Video format',
        Trailer => 'Video file',
        Serie => 'Serie',
        Rank => 'Rank',
        Subtitles => 'Sottotitoli',
        Borrower => 'Prestiti',
        LendDate => 'Data',
        History => 'Cronologia',

        PanelSeenYes => 'Item already viewed',
        PanelSeenNo => 'Item not viewed',

        AgeUnrated => 'Sconosciuto',
        AgeAll => 'Nessuno',
        AgeParent => 'Parent Guidance',

        GroupMain => 'Oggetti principali',
        GroupInfo => 'Informazioni film',
        GroupDetails => 'Informazioni private',
        GroupLending => 'Prestiti',

        PanelCompact => 'Compact',
        PanelReadOnly => 'Read Only',
        PanelForm => 'Tabs',

        Information => 'Informazioni',
        Languages => 'Lingua',
        Encoding => 'Encoding',

        FilterAudienceAge => 'Età pubblico',
        FilterSeenNo => '_Non visto',
        FilterRatingSelect => 'Valutazione maggiore di...',
     );
}

1;
