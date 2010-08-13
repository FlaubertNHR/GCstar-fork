{
    package GCLang::DE::GCModels::GCsoftware;

    use utf8;
###################################################
#
#  Copyright 2005-2009 Tian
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
    
        CollectionDescription => 'Softwaresammlung',
        Items => {0 => 'Application',
                  1 => 'Application',
                  X => 'Applications',
                  lowercase1 => 'application',
                  lowercaseX => 'applications'},
        NewItem => 'New application',
    
        Id => 'Id',
        Ean => 'EAN',
        Name => 'Name',
        Platform => 'Platform',
        Released => 'Erscheinungsdatum',
        Homepage => 'Homepage',		
        Editor => 'Editor',
        Developer => 'Entwickler',
        Category => 'Kategorie',
		NumberOfCopies => 'Kopien',
		Price => 'Preis',
        Box => 'Box picture',
        Case => 'Case',
        Manual => 'Instruction manual',
        Executable => 'Executable',
        Description => 'Beschreibung',
        License => 'Lizenz',
        Commercial => 'kommerziell',
        FreewareNoncommercial => 'Freeware (für nicht-kommerziellen Einsatz)',
        OtherOpenSource => 'sonstige Open Source',
        PublicDomain => 'Public Domain',
        OtherLicense => 'sonstige',
        Registration => 'Registrierung',	
        RegistrationInfo => 'Registrierungsinformationen',
        RegInfo => 'Registrierungsinfos',
        RegistrationName => 'Username',
        RegistrationNumber => 'Registration Number',
        PanelRegistration => 'Registrierungsinfos',
        RegistrationComments => 'Zusatzinformationen/Kommentare',
        Screenshots => 'Screenshots',
        Screenshot1 => 'erster Screenshot',
        Screenshot2 => 'zweiter Screenshot',
        Comments => 'Bemerkungen',
        Url => 'Webseite',
        General => 'Allgemein',
        Details => 'Details',
        Information => 'Information',

        FilterRatingSelect => 'Bewertung _mindestens...',
     );
}

1;
