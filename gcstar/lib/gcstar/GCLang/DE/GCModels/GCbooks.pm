{
    package GCLang::DE::GCModels::GCbooks;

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
    
        CollectionDescription => 'Büchersammlung',
        Items => 'Bücher',
        NewItem => 'Neues Buch',
    
        Isbn => 'ISBN',
        Title => 'Titel',
        Cover => 'Umschlag',
        Authors => 'Autoren',
        Publisher => 'Verlag',
        Publication => 'Erscheinungsdatum',
        Language => 'Sprache',
        Genre => 'Genre',
        Bookdescription => 'Beschreibung',
        Pages => 'Seiten',
        Read => 'Gelesen',
        Rating => 'Bewertung',
        Acquisition => 'Anschaffungsdatum',
        Location => 'Ort',
        Edition => 'Edition',
        Format => 'Format',
        Comments => 'Kommentare',
        Url => 'Webseite',
        Translator => 'Übersetzung',
        Artist => 'Künstler',

        General => 'Allgemein',
        Details => 'Details',

        ReadNo => 'Nicht gelesen',
        ReadYes => 'Gelesen',
     );
}

1;
