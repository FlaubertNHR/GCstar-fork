{
    package GCLang::RO::GCModels::GCfilms;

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
        NewItem => 'Film nou',
    
    
        Id => 'Id',
        Title => 'Titlu',
        Date => 'Dată',
        Time => 'Durată',
        Director => 'Regizor',
        Country => 'Ţară',
        MinimumAge => 'Vârstă minimă',
        Genre => 'Gen',
        Image => 'Imagine',
        Original => 'Titlu original',
        Actors => 'Distribuţie',
        Comment => 'Comentarii',
        Synopsis => 'Rezumat',
        Seen => 'Vizionat',
        Number => 'Numărul',
        Rating => 'Evaluare',
        Format => 'Mediu',
        Url => 'Web',
        Place => 'Locaţie',
        Audio => 'Audio',
        Video => 'Format video',
        Trailer => 'Fişier video',
        Serie => 'Colecţie',
        Rank => 'Poziţie',
        Subtitles => 'Subtitrări',
        Borrower => 'Împrumutat',
        LendDate => 'Din data',
        History => 'Istoric împrumuturi',

        PanelSeenYes => 'Vizionat',
        PanelSeenNo => 'Nevizionat',

        AgeUnrated => 'Neevaluat',
        AgeAll => 'Toate vârstele',
        AgeParent => 'Acord parental',

        GroupMain => 'Elemente principale',
        GroupInfo => 'General',
        GroupDetails => 'Detalii',
        GroupLending => 'Împrumuturi',

        PanelCompact => 'Compact',
        PanelReadOnly => 'Read Only',
        PanelForm => 'Tabs',

        Information => 'Informaţii',
        Languages => 'Limbi',
        Encoding => 'Codare',

        FilterAudienceAge => 'Vârstă public',
        FilterSeenNo => '_Nevizionat',
        FilterRatingSelect => 'Evaluat la cel _puţin...',
     );
}

1;
