{
    package GCLang::CA::GCModels::GCfilms;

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
    
        CollectionDescription => 'Col·lecció de pel·lícules',
        Items => 'Pel·lícules',
        NewItem => 'Nova pel·lícula',
    
    
        Id => 'Id',
        Title => 'Títol',
        Date => 'Data de sortida',
        Time => 'Durada',
        Director => 'Director',
        Country => 'Nacionalitat',
        MinimumAge => 'Edat mínima',
        Genre => 'Gèneres',
        Image => 'Imatge',
        Original => 'Títol original',
        Actors => 'Actors',
        Comment => 'Comentaris',
        Synopsis => 'Sinopsis',
        Seen => 'Ja vista',
        Number => 'Número',
        Rating => 'Nota',
        Format => 'Suport',
        Url => 'URL',
        Place => 'Lloc',
        Audio => 'Audio',
        Video => 'Format de vídeo',
        Trailer => 'Fitxer de vídeo',
        Serie => 'Sèrie',
        Rank => 'Capítul',
        Subtitles => 'Subtítols',
        Added => 'Afegida el (data)',

        SeenYes => 'Pel·lícula vista',
        SeenNo => 'Pel·lícula no vista',

        AgeUnrated => 'Desconeguda',
        AgeAll => 'Cap',
        AgeParent => 'Control patern',

        Main => 'Elements principals',
        General => 'Fitxa de la pel·lícula',
        Details => 'Informació personal',
        Lending => 'Préstec',

        Information => 'Informació',
        Languages => 'Idiomes',
        Encoding => 'Codificació',

        FilterAudienceAge => 'Edat mínima',
        FilterSeenNo => 'Pel·lícules no vistes',
        FilterSeenYes => 'Pel·lícules vistes',
        FilterRatingSelect => 'Notes al menys iguals a...',

        ExtractSize => 'Mida',
     );
}

1;
