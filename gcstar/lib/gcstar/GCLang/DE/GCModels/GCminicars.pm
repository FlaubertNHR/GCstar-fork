{
    package GCLang::DE::GCModels::GCminicars;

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
    
        CollectionDescription => 'Miniaturfahrzeugsammlung',
        Items => {0 => 'Fahrzeug',
                  1 => 'Fahrzeug',
                  X => 'Fahrzeuge'},
        NewItem => 'Neues Fahrzeug',
        Currency => 'Währung',

# Main fields

        Main => 'Hauptinformation',

        Name => 'Name',
        Exchange => 'Zu verkaufen oder zu tauschen',
        Wanted => 'Gesucht',
        Rating1 => 'Hauptbewertung',
        Picture1 => 'Hauptbild',
        Scale => 'Maßstab',
        Manufacturer => 'Hersteller',
        Constructor => 'Konstrukteur',
        Type1 => 'Typ',
        Modele => 'Modell',
        Version => 'Version',
        Color => 'Farbe des Modells',
        Pub => 'Werbung',
        Year => 'Jahr',
        Reference => 'Verweise',
        Kit => 'Als Bausatz',
        Transformation => 'Persönliche Informationen',
        Comments1 => 'Kommentare',

# Details fields

        Details => 'Details',

        MiscCharacteristics => 'Miscellaneous characteristics',
        Material => 'Material',
        Molding => 'Molding',
        Condition => 'Zusatand',
        Edition => 'Ausgabe',
        Collectiontype => 'Sammlungsname',
        Serial => 'Serie',
        Serialnumber => 'Seriennummer',
        Designed => 'Entwurfsdatum',
        Madein => 'Herstellungsdatum',
        Box1 => 'Art der Verpackung',
        Box2 => 'Verpackungsbeschreibung',
        Containbox => 'Verpackungsinhalt',
        Rating2 => 'Realitätsnähe',
        Rating3 => 'Ausführung',
        Acquisition => 'Anschaffungsdatum',
        Location => 'Anschaffungsort',
        Buyprice => 'Anschaffungspreis',
        Estimate => 'SChätzwert',
        Comments2 => 'Kommentare',
        Decorationset => 'Dekorationsausführung',
        Characters => 'Figuren',
        CarFromFilm => 'Movie car',
        Filmcar => 'Movie related to the vehicle',
        Filmpart => 'Movie part/episode',
        Parts => 'Anzahl der Teile',
        VehiculeDetails => 'Vehicule details',
        Detailsparts => 'Details parts',
        Detailsdecorations => 'Art der Dekoration',
        Decorations => 'Anzahl der Dokorationen',
        Lwh => 'Länge / Breite / Höhe',
        Weight => 'Gewicht',
        Framecar => 'Fahrgestell',
        Bodycar => 'Karosserie',
        Colormirror => 'Farbe des Modells',
        Interior => 'Innenausstattung',
        Wheels => 'Räder',
        Registrationnumber1 => 'Nummernschild vorne',
        Registrationnumber2 => 'Nummernschild hinten',
        RacingCar => 'Racing car',
        Course => 'Rennen',
        Courselocation => 'Rennplatzierung',
        Courseyear => 'Renndatum',
        Team => 'Team',
        Pilots => 'Fahrer(innen)',
        Copilots => 'Beifahrer(innen)',
        Carnumber => 'Fahrzeugnummer',
        Pub2 => 'Werbepartner',
        Finishline => 'Finish ranking',
        Steeringwheel => 'Position des Lenkrades',


# Catalogs fields

        Catalogs => 'Katalog',

        OfficialPicture => 'Official picture',
        Barcode => 'Strichcode',
        Referencemirror => 'Verweise',
        Year3 => 'Verfügbarkeitsdatum',
        CatalogCoverPicture => 'Cover',
        CatalogPagePicture => 'Page',
        Catalogyear => 'Katalogsjahr',
        Catalogedition => 'Katalogsausgabe',
        Catalogpage => 'Katalogseite',
        Catalogprice => 'Katalogpreis',
        Personalref => 'Persönlicher Bezug',
        Websitem => 'Website vom Herstellers des Miniaturfahrzeuges',
        Websitec => 'Website vom Hersteller des Fahrzeuges',
        Websiteo => 'Nützlicher Link',
        Comments3 => 'Kommentare',

# Pictures fields

        Pictures => 'Bilder',

        OthersComments => 'Generele Anmerkungen',
        OthersDetails => 'andere Details',
        Top1 => 'Oben',
        Back1 => 'Unten',
        AVG => 'Vorne links',
        AV => 'Vorne',
        AVD => 'Vorne rechts',
        G => 'Links',
        BOX => 'Verpackung',
        D => 'Rechts',
        ARG => 'Hinten links',
        AR => 'Hinten',
        ARD => 'Hinten rechts',
        Others => 'andere',

# PanelLending fields

        LendingExplanation => 'Useful exchanges during temporary exhibitions',
        PanelLending => 'Verliehen (für Ausstellung)',
        Comments4 => 'Kommentare',

# Realmodel fields

        Realmodel => 'nachgebildetes Fahrzeug',

        Difference => 'Unterschiede zwischen Miniatur und Fahrzeug',
        Front2 => 'Vorne',
        Back2 => 'Hinten',
        Comments5 => 'Kommentare',

        References => 'Verweise',

     );
}

1;
