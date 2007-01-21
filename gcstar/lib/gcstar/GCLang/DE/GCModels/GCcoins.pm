{
    package GCLang::DE::GCModels::GCcoins;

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
    
        CollectionDescription => 'Numismatische Sammlung',
        Items => 'Münzen',
        NewItem => 'Neue Münze',

        Name => 'Name',
        Country => 'Land',
        Year => 'Jahr',
        Currency => 'Währung',
        Value => 'Wert',
        Picture => 'Bild',
        Diameter => 'Durchmesser',
        Metal => 'Metall',
        Edge => 'Rand',
        Edge1 => 'Rand 1',
        Edge2 => 'Rand 2',
        Edge3 => 'Rand 3',
        Edge4 => 'Rand 4',
        Head => 'Kopf',
        Tail => 'Zahle',
        Comments => 'Kommentar',
        History => 'Geschichte',
        Website => 'Website',
        Estimate => 'Schätzwert',
        References => 'Verweise',
        Type => 'Typ',
        Coin => 'Münze',
        Banknote => 'Banknote',

        Main => 'Haupt',
        Description => 'Beschreibung',
        Other => 'andere Informationen',
        Pictures => 'Bilder',
    
     );
}

1;
