{
    package GCLang::SR;

    use utf8;
###################################################
#
#  Copyright 2005 Tian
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
#  GNU General Public License for more Details.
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

        'LangName' => 'Srpski',
        
        'Separator' => ': ',
        
        'Warning' => '<b>Upozorenje</b>:
        
Informacije skinute sa web sajtova (putem modula za pretragu) su <b>samo za ličnu upotrebu</b>.

Svaka daljna distribucija je zabranjena bez <b>jasne dozvole</b> sajta.

Da biste odredili koji sajt je vlasnik informacija, možete da koristite <b>dugme ispod podataka o filmu</b>.',
        
        'AllItemsFiltered' => 'Nijedan film ne odgovara zadatom kriterijumu',
        
#Installation
    	'InstallDirInfo' => 'Instaliraj u',
    	'InstallMandatory' => 'Obavezne komponente',
    	'InstallOptional' => 'Opcione komponente',
    	'InstallErrorMissing' => 'Greška : Sledeće Perl komponente moraju prethodno da budu instalirane: ',
    	'InstallPrompt' => 'Osnovni direktorijum za instalaciju [/usr/local]: ',
    	'InstallEnd' => 'Kraj instalacije',
    	'InstallNoError' => 'Bez grešaka',
    	'InstallLaunch' => 'Da biste koristili ovaj program, možete pokrenuti ',
    	'InstallDirectory' => 'Osnovni direktorijum',
    	'InstallTitle' => 'GCstar instalacija',
    	'InstallDependencies' => 'Zavisnosti',
        'InstallPath' => 'Putanja',
        'InstallOptions' => 'Opcije',
    	'InstallSelectDirectory' => 'Izaberite osnovni direktorijum za instalaciju',
    	'InstallWithClean' => 'Obriš fajlove koji se nalaze u instalacionom direktorijumu',
    	'InstallWithMenu' => 'Dodaj GCstar u listu programa',
    	'InstallNoPermission' => 'Greška: Nemate dozvolu za pisanje u direktorijum koji ste odabrali',
    	'InstallMissingMandatory' => 'Nedostaju obavezne zavisne komponente. Nećete moći da instalirate GCstar dok ih ne dodate u sistem.',
    	'InstallMissingOptional' => 'Nedostaju neke obavezne zavisne komponente. Imena su im izlistana ispod. GCstar se može instalirati, ali neke funkcije vam neće raditi.',
    	'InstallMissingNone' => 'Sve zavisnosti su u redu. Možete da nastavite sa GCstar instalacijom.',
    	'InstallOK' => 'OK',
    	'InstallMissing' => 'Nedostaju',
    	'InstallMissingFor' => 'Nedostaju',
        'InstallCleanDirectory' => 'Removing GCstar\'s files in directory: ',
        'InstallCopyDirectory' => 'Copying files in directory: ',
        'InstallCopyDesktop' => 'Copying desktop file in: ',

#Update
        'UpdateUseProxy' => 'Koristi proxy (pritisnite enter ako ih nema): ',
        'UpdateNoPermission' => 'Odbijena dozvola za pisanje u ovom direktorijumu: ',
        'UpdateNone' => 'Novija verzija nije pronađena',
        'UpdateFileNotFound' => 'Fajl nije pronađen',

#Splash
    	'SplashInit' => 'Startovanje',
    	'SplashLoad' => 'Učitavam kolekciju',
        'SplashDisplay' => 'Displaying Collection',
        'SplashSort' => 'Sorting Collection',
    	'SplashDone' => 'Spremno',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'It seems you were using GCfilms before. What do you want to import from GCfilms to GCstar (it won\'t impact GCfilms if you still want to use it)?',
        'GCfilmsImportOptions' => 'Settings',
        'GCfilmsImportData' => 'Movies list',

#Menus
    	'MenuFile' => '_Fajl',
    		'MenuNewList' => '_Nova Kolekcija',
    		'MenuHistory' => '_Poslednje Kolekcije',
    		'MenuLend' => 'Prikaži Po_zajmljene Filmove',
    		'MenuImport' => '_Uvezi',	
    		'MenuExport' => '_Izvezi',
    
    	'MenuEdit'  => '_Izmeni',
       	    'MenuDuplicate' => '_Dupliraj Film',
    		'MenuEditDeleteCurrent' => '_Obriši Film',
            'MenuEditFields' => '_Change collection fields',
    		'MenuEditLockItems' => '_Zaključaj Kolekciju',
    
    	'MenuDisplay' => 'F_ilter',
            'MenuSavedSearches' => 'Saved searches',
            'MenuAdvancedSearch' => 'A_dvanced Search',
    		'MenuViewAllItems' => 'Prikaži _Sve Filmove',
            'MenuNoFilter' => '_Bilo Koji',
    
    	'MenuConfiguration' => '_Podešavanja',
    		'MenuDisplayOptions' => '_Prikazane Informacije',
    		'MenuBorrowers' => '_Pozajmljivači',
            'MenuToolbarConfiguration' => '_Toolbar controls',
            'MenuGenresConversion' => 'Prebacivanje _Žanra',
    
        'MenuBookmarks' => 'My _Collections',
            'MenuBookmarksAdd' => '_Add current collection',
            'MenuBookmarksEdit' => '_Edit bookmarked collections',

    	'MenuHelp' => '_Pomoć',
        	'MenuHelpContent' => '_Pomoć',
            'MenuAllPlugins' => 'View _plugins',
            'MenuBugReport' => 'Report a _bug',
    		'MenuAbout' => '_O GCstar',
    
    	'MenuNewWindow' => 'Prikaži Film U _Novom Prozoru',
        
        'ContextExpandAll' => 'Expand all',
        'ContextCollapseAll' => 'Collapse all',

        'DialogEnterNumber' => 'Please enter value',

        'RemoveConfirm' => 'Da listvarno želite da obrišete ovaj film?',
        'DefaultNewItem' => 'New item',
        'NewItemTooltip' => 'Dodaj novi film',
        'NoItemFound' => 'Film nije pronađen. Da li želite da pretražite drugi sajt?',
        'OpenList' => 'Odaberite kolekciju',
        'SaveList' => 'Odaberite gde ćete da sačuvate kolekciju',
        'SaveListTooltip' => 'Sačuvaj trenutnu kolekciju',
        'SaveCurrentList' => 'Prvi precizirajte gde želite da sačuvate trenutnu kolekciju',
        'SaveUnsavedChanges' => 'There are unsaved changes in your collection. Do you want to save them?',
        'SaveDontSave' => 'Don\'t save',
        'PreferencesTooltip' => 'Podesite svoje parametre',
        'ViewTooltip' => 'Promenite prikaz kolekcije',
        'PlayTooltip' => 'Pustite film',

        'StatusSave' => 'Saving...',
        'StatusLoad' => 'Loading...',
        'StatusSearch' => 'Pretraga u toku...',
        'StatusGetInfo' => 'Prikupljanje informacija u toku...',
        'StatusGetImage' => 'Snimanje slike u toku...',
                
        'SaveError' => 'Ne mogu da sačuvam listu filmova. Proverite prava pristupa i slobodan prostor na disku.',
        'OpenError' => 'Ne mogu da otvorim listu filmova. Proverite prava pristupa.',
		'OpenFormatError' => 'Cannot open items list. Format may be incorrect.',
        'OpenVersionWarning' => 'Collection was created with a more recent version of GCstar. If you save it, you may loose some data.',
        'OpenVersionQuestion' => 'Do you still want to continue?',
        'ImageError' => 'Odabrani direktorijum za čuvanje slika nije ispravan. Odaberite drugi.',
        'OptionsCreationError'=> 'Ne mogu da napravim fajl sa opcijama: ',
        'OptionsOpenError'=> 'Ne mogu da otvorim fajl sa opcijama: ',
        'OptionsSaveError'=> 'Ne mogu da sačuvam fajl sa opcijama:  ',
        
        'RandomTooltip' => 'Šta gledati večeras ?',
        'RandomError'=> 'Nemate neodgledanih filmova',
        'RandomEnd'=> 'Nemate više filmova',
        'RandomNextTip'=> 'Sledeći predlog',
        'RandomOkTip'=> 'Biram ovaj film',
        
        'AboutTitle' => 'O GCstar',
        'AboutDesc' => 'Gtk2 Katalog Filmova',
        'AboutVersion' => 'Verzija',
        'AboutTeam' => 'Tim',
        'AboutWho' => 'Christian Jodar (Tian): Vođa projekta, Programer
Adolfo González: Programer
Nyall Dawson (Zombiepig): Programer',
        'AboutLicense' => 'Distribuirano pod GNU GPL uslovima
Logo Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Prevod na srpski Mario Tomić (http://www.mariotomic.com)',
        'AboutDesign' => 'Logo i web dizajn le Spektre',

        'ToolbarRandom' => 'Večeras',
        
        'UnsavedCollection' => 'Unsaved Collection',
        'ModelsSelect' => 'Select a collection type',
        'ModelsPersonal' => 'Personal models',
        'ModelsDefault' => 'Default models',
        'ModelsList' => 'Collection definition',
        'ModelSettings' => 'Collection settings',
        'ModelNewType' => 'New collection type',
        'ModelName' => 'Name of the collection type:',
		'ModelFields' => 'Fields',
		'ModelOptions'	=> 'Options',
		'ModelFilters'	=> 'Filters',
        'ModelNewField' => 'New field',
        'ModelFieldInformation' => 'Information',
        'ModelFieldName' => 'Label:',
        'ModelFieldType' => 'Type:',
        'ModelFieldGroup' => 'Group:',
        'ModelFieldValues' => 'Values',
        'ModelFieldInit' => 'Default:',
        'ModelFieldMin' => 'Minimum:',
        'ModelFieldMax' => 'Maximum:',
        'ModelFieldList' => 'Values list:',
        'ModelFieldListLegend' => '<i>Comma separated</i>',
        'ModelFieldTypeShortText' => 'Short text',
        'ModelFieldTypeLongText' => 'Long text',
        'ModelFieldTypeYesNo' => 'Yes/No',
        'ModelFieldTypeNumber' => 'Number',
        'ModelFieldTypeDate' => 'Date',
        'ModelFieldTypeOptions' => 'Pre-defined values list',
        'ModelFieldTypeImage' => 'Image',
        'ModelFieldTypeSingleList' => 'Simple list',
        'ModelFieldTypeFile' => 'File',
        'ModelFieldTypeFormatted' => 'Dependant on other fields',
        'ModelFieldParameters' => 'Parameters',
        'ModelFieldHasHistory' => 'Use an history',
        'ModelFieldFlat' => 'Display on one line',
        'ModelFieldStep' => 'Increment step:',
        'ModelFieldFileFormat' => 'File format:',
        'ModelFieldFileFile' => 'Simple file',
        'ModelFieldFileImage' => 'Image',
        'ModelFieldFileVideo' => 'Video',
        'ModelFieldFileAudio' => 'Audio',
        'ModelFieldFileProgram' => 'Program',
        'ModelFieldFileUrl' => 'URL',
        'ModelOptionsFields' => 'Fields to use',
        'ModelOptionsFieldsAuto' => 'Automatic',
        'ModelOptionsFieldsNone' => 'None',
        'ModelOptionsFieldsTitle' => 'As title',
        'ModelOptionsFieldsId' => 'As identifier',
        'ModelOptionsFieldsCover' => 'As cover',
        'ModelOptionsFieldsPlay' => 'For Play button',
        'ModelCollectionSettings' => 'Collection settings',
        'ModelCollectionSettingsLending' => 'Items could be borrowed',
        'ModelCollectionSettingsTagging' => 'Items can be tagged',
        'ModelFilterActivated' => 'Should be in search box',
        'ModelFilterComparison' => 'Comparison',
        'ModelFilterContain' => 'Contains',
        'ModelFilterDoesNotContain' => 'Does not contain',
        'ModelFilterRange' => 'Range',
        'ModelFilterNumeric' => 'Comparison is numeric',
        'ModelFilterQuick' => 'Create a quick filter',
        'ModelTooltipName' => 'Use a name to re-use this model for many collections. If empty, the settings will be directly stored in the collection itself',
        'ModelTooltipLabel' => 'The field name as it will be displayed',
        'ModelTooltipGroup' => 'Used to group fields. Items with no value here will be in a default group',
        'ModelTooltipHistory' => 'Should the previous entered values be stored in a list associated to the field',
        'ModelTooltipFormat' => 'This format is used to determine the action to open the file with the Play button',
        'ModelTooltipLending' => 'This will add some fields to manage lendings',
        'ModelTooltipTagging' => 'This will add some fields to manage tags',
        'ModelTooltipNumeric' => 'Should the values be consider as numbers for comparison',
        'ModelTooltipQuick' => 'This will add a submenu in the Filters one',
        
        'ResultsTitle' => 'Odaberite film',
        'ResultsNextTip' => 'Pretraži sledeći sajt',
        'ResultsPreview' => 'Preview',
        'ResultsInfo' => 'You can add multiple items to the collection by holding down the Ctrl or the Shift key and selecting them',
        
        'OptionsTitle' => 'Podešavanja',
        'OptionsBrowser' => 'Web brauzer',
        'OptionsPlayer' => 'Video plejer',
        'OptionsAudio' => 'Audio player',
        'OptionsImages' => 'Direktorijum sa slikama',
        'OptionsUseRelativePaths' => 'Koristi relativnu putanju do slika',
        'OptionsLayout' => 'Izgled',
        'OptionsStatus' => 'Pokaži statusnu liniju',
        'OptionsWarning' => 'Upozorenje: Izmene sa ove kartice se neće videti dok se program ponovo ne pokrene.',
        'OptionsRemoveConfirm' => 'Traži potvrdu pre nego što obrišeš film',
        'OptionsAutoSave' => 'Automatski sačuvaj kolekciju',
        'OptionsAutoLoad' => 'Load previous collection on startup',
        'OptionsSplash' => 'Prikaži uvodni ekran (splash screen)',
        'OptionsTearoffMenus' => 'Enable tear-off menus',
        'OptionsSpellCheck' => 'Use spelling checker for long text fields',
        'OptionsImagesTitle' => 'Odaberite direktorijum',
        'OptionsProgramTitle' => 'Odaberite koji program želite da koristite',
		'OptionsPlugins' => 'Sajt sa kog želite da preuzmete podatke',
		'OptionsAskPlugins' => 'Pitaj me (Svi sajtovi)',
		'OptionsPluginsMulti' => 'Neki sajtovi',
		'OptionsPluginsMultiAsk' => 'Pitaj me (Neki sajtovi)',
		'OptionsPluginsList' => 'Zadaj listu',
        'OptionsAskImport' => 'Odaberite polja za uvoženje',
		'OptionsProxy' => 'Koristi proxy',
		'OptionsCookieJar' => 'Use this cookie jar file',
        'OptionsLang' => 'Jezik',
        'OptionsMain' => 'Glavni',
        'OptionsPaths' => 'Putanje',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Funkcije',
        'OptionsDisplay' => 'Prikaz',
        'OptionsToolbar' => 'Alati',
        'OptionsToolbars' => {0 => 'Bez', 1 => 'Mali', 2 => 'Veliki', 3 => 'System setting'},
        'OptionsToolbarPosition' => 'Pozicija',
        'OptionsToolbarPositions' => {0 => 'Vrh', 1 => 'Dno', 2 => 'Levo', 3 => 'Desno'},
        'OptionsExpandersMode' => 'Expanders too long',
        'OptionsExpandersModes' => {'asis' => 'Do nothing', 'cut' => 'Cut', 'wrap' => 'Line wrap'},
        'OptionsDateFormat' => 'Date Format',
        'OptionsDateFormatTooltip' => 'Format is the one used by strftime(3). Default is %d/%m/%Y',
        'OptionsView' => 'Prikaz',
        'OptionsViews' => {0 => 'Tekst', 1 => 'Slika', 2 => 'Detaljno'},
        'OptionsColumns' => 'Kolone',
        'OptionsMailer' => 'E-mail servis',
        'OptionsSMTP' => 'Server',
        'OptionsFrom' => 'Vaš e-mail',
        'OptionsTransform' => 'Stavi članove posle naslova filma',
        'OptionsArticles' => 'Članovi (Odvojeni zarezom)',
        'OptionsSearchStop' => 'Dozvoli da pretraga bude prekinuta',
        'OptionsAlwaysOriginal' => 'Koristi glavni naslov kao originalni ukoliko originalnog nema',
        'OptionsRestoreAccelerators' => 'Restore accelerators',
        'OptionsHistory' => 'Veličina istorije',
        'OptionsClearHistory' => 'Obriši istoriju',
		'OptionsStyle' => 'Promena izgleda',
        'OptionsDontAsk' => 'Ne pitaj više',
        'OptionsPathProgramsGroup' => 'Applications',
        'OptionsProgramsSystem' => 'Use programs defined by system',
        'OptionsProgramsUser' => 'Use specified programs',
        'OptionsProgramsSet' => 'Set programs',
        'OptionsPathImagesGroup' => 'Images',
        'OptionsInternetDataGroup' => 'Data import',
        'OptionsInternetSettingsGroup' => 'Settings',
        'OptionsDisplayInformationGroup' => 'Information display',
        'OptionsDisplayArticlesGroup' => 'Articles',
        'OptionsImagesDisplayGroup' => 'Display',
        'OptionsImagesStyleGroup' => 'Style',
        'OptionsDetailedPreferencesGroup' => 'Preferences',
        'OptionsFeaturesConveniencesGroup' => 'Conveniences',
        'OptionsPicturesFormat' => 'Prefix to use for pictures:',
        'OptionsPicturesFormatInternal' => 'gcstar__',
        'OptionsPicturesFormatTitle' => 'Title or name of the associated item',
        'OptionsPicturesWorkingDir' => '%WORKING_DIR% or . will be replaced with collection directory (use only on beginning of path)',
        'OptionsPicturesFileBase' => '%FILE_BASE% will be replaced by collection file name without suffix (.gcs)',
        'OptionsPicturesWorkingDirError' => '%WORKING_DIR% could only be used on the beginning of the path for pictures',
        'OptionsConfigureMailers' => 'Configure mailing programs',

        'ImagesOptionsButton' => 'Podešavanja',
        'ImagesOptionsTitle' => 'Podešavanja za liste slika',
        'ImagesOptionsSelectColor' => 'Odaberi boju',
        'ImagesOptionsUseOverlays' => 'Use image overlays',
        'ImagesOptionsBg' => 'Pozadina',
        'ImagesOptionsBgPicture' => 'Upotrebi pozadisku sliku',
        'ImagesOptionsFg'=> 'Selekcija',
        'ImagesOptionsBgTooltip' => 'Promeni boju pozadine',
        'ImagesOptionsFgTooltip'=> 'Promeni boju selekcije',
        'ImagesOptionsResizeImgList' => 'Automatically change number of columns',
        'ImagesOptionsSizeLabel' => 'Veličina',
        'ImagesOptionsSizeList' => {0 => 'Vrlo mali', 1 => 'Mali', 2 => 'Srednji', 3 => 'Veliki', 4 => 'Vrlo veliki'},
        'ImagesOptionsSizeTooltip' => 'Odaberi veličinu slike',
		        
        'DetailedOptionsTitle' => 'Podešavanja za detaljnu listu',
        'DetailedOptionsImageSize' => 'Veličina slike',
        'DetailedOptionsGroupItems' => 'Grupiši filmove prema kolekciji',
        'DetailedOptionsSecondarySort' => 'Sort field for children',
		'DetailedOptionsFields' => 'Odaberi polja za prikaz',
        'DetailedOptionsGroupedFirst' => 'Keep together orphaned items',
        'DetailedOptionsAddCount' => 'Add number of elements on categories',

        'ExtractButton' => 'Informacije',
        'ExtractTitle' => 'Informacije o video fajlu',
        'ExtractImport' => 'Koristi vrednosti',

        'FieldsListOpen' => 'Load a fields list from a file',
        'FieldsListSave' => 'Save fields list to a file',
        'FieldsListError' => 'This fields list cannot be used with this kind of collection',
        'FieldsListIgnore' => '--- Ignore',

        'ExportTitle' => 'Izvezi listu filmova',
        'ExportFilter' => 'Izvezi samo prikazane filmove',
        'ExportFieldsTitle' => 'Polja za izvoženje',
        'ExportFieldsTip' => 'Odaberi polja koja želiš da izvezeš',
        'ExportWithPictures' => 'Kopiraj slike u pod-direktorijum',
        'ExportSortBy' => 'Sort by',

        'ImportListTitle' => 'Uvezi drugu listu filmova',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'Fajl',
        'ImportExportSave' => 'Odaberi fajl koji ?eš da koristiš',
        'ImportExportFieldsUnused' => 'Neiskorišćena polja',
        'ImportExportFieldsUsed' => 'Iskorišćena polja',
        'ImportExportFieldsFill' => 'Dodaj sva',
        'ImportExportFieldsClear' => 'Ukloni sva',
        'ImportExportFieldsEmpty' => 'Moraš da izabereš barem jedno polje',
        'ImportExportFileEmpty' => 'Moraš da navedeš ime fajla',
        'ImportFieldsTitle' => 'Polja za uvoženje',
        'ImportFieldsTip' => 'Odaberi polja koja želiš da uvezeš',
        'ImportNewList' => 'Napravi novu kolekciju',
        'ImportCurrentList' => 'Dodaj u trenutnu kolekciju',
        'ImportDropError' => 'Došlo je do greške pri otvaranju najmanje jednog fajla. Učitaće se prethodna lista.',
        'ImportGenerateId' => 'Generate identifier for each item',

        'FileOverwrite' => 'Ovaj fajl već postoji. Da li želite da ga zamenite novim fajlom?',

        'PanelCompact' => 'Sažeti',
        'PanelReadOnly' => 'Samo Za čitanje',
        'PanelForm' => 'Kartice',

        'PanelSearchButton' => 'Prikupi informacije',
        'PanelSearchTip' => 'Pretraži internet za informacije o ovom filmu',
        'PanelImageTipOpen' => 'Klikni na sliku da odabereš neku drugu.',
        'PanelImageTipView' => 'Click on the picture to view it in real size.',
        'PanelImageTipMenu' => ' Desni klik za više opcija.',
        'PanelImageTitle' => 'Odaberi sliku',
        'PanelImageNoImage' => 'No image',
        'PanelSelectFileTitle' => 'Odaberi fajl',
        'PanelRestoreDefault' => 'Restore default',

        'PanelFrom' =>'From',
        'PanelTo' =>'To',

        'PanelWeb' => 'Pogledaj Informacije',
        'PanelWebTip' => 'Pogledaj Informacije o ovom filmu na internetu',
        'PanelRemoveTip' => 'Obriši ovaj film',

        'PanelDateSelect' => 'Odaberi datum',
        'PanelNobody' => 'Niko',
        'PanelUnknown' => 'Nepoznat',
        'PanelAdded' => 'Add date',
        'PanelRating' => 'Ocena',
        'PanelLocation' => 'Lokacija',

        'PanelLending' => 'Pozajmljivanje',
        'PanelBorrower' => 'Pozajmio',
        'PanelLendDate' => 'Pozajmljen Od',
        'PanelHistory' => 'Istorija Pozajmljivanja',
        'PanelReturned' => 'Vraćen Film',
        'PanelReturnDate' => 'Datum vraćanja',
        'PanelLendedYes' => 'Pozajmljen',
        'PanelLendedNo' => 'Ovde',

        'PanelTags' => 'Tags',
        'PanelFavourite' => 'Favourite',
        'TagsAssigned' => 'Assigned Tags', 

        'PanelUser' => 'User fields',

        'CheckUndef' => 'Ili',
        'CheckYes' => 'Da',
        'CheckNo' => 'Ne',

        'ToolbarAll' => 'Vidi sve',
        'ToolbarAllTooltip' => 'Vidi sve filmove',
        'ToolbarGroupBy' => 'Group by',
        'ToolbarGroupByTooltip' => 'Select the field to use to group items in list',
        'ToolbarQuickSearch' => 'Quick search',
        'ToolbarQuickSearchLabel' => 'Search',
        'ToolbarQuickSearchTooltip' => 'Select the field to search in. Enter the search terms and press Enter',
        'ToolbarSeparator' => ' Separator',
        
        'PluginsTitle' => 'Traži po filmovima',
        'PluginsQuery' => 'Query',
        'PluginsFrame' => 'Traži po internet sajtu',
        'PluginsLogo' => 'Logo',
        'PluginsName' => 'Ime',
        'PluginsSearchFields' => 'Search fields',
        'PluginsAuthor' => 'Autor',
        'PluginsLang' => 'Jezik',
        'PluginsUseSite' => 'Koristi odabrani sajt za sledeće pretrage',

        'BorrowersTitle' => 'Opcije za pozajmljivače',
        'BorrowersList' => 'Pozajmljivači',
        'BorrowersName' => 'Ime',
        'BorrowersEmail' => 'E-mail',
        'BorrowersAdd' => 'Dodaj',
        'BorrowersRemove' => 'Obriši',
        'BorrowersEdit' => 'Promeni',
        'BorrowersTemplate' => 'Predefinisani mail šablon',
        'BorrowersSubject' => 'Naslov maila',
        'BorrowersNotice1' => '%1 će biti zamenjeno imenom onog kome pozajmljuješ',
        'BorrowersNotice2' => '%2 će biti zamenjeno imenom filma',
        'BorrowersNotice3' => '%3 će biti zamenjeno datumom pozajmice',

        'BorrowersImportTitle' => 'Import borrowers information',
        'BorrowersImportType' => 'File format:',
        'BorrowersImportFile' => 'File:',

        'BorrowedTitle' => 'Pozajmljeni filmovi',
        'BorrowedDate' => 'Od',

        'MailTitle' => 'Pošalji mu e-mail',
        'MailFrom' => 'Od: ',
        'MailTo' => 'Za: ',
        'MailSubject' => 'Naslov: ',
        'MailSmtpError' => 'Problem sa povezivanjem na server za slanje maila (SMTP server)',
        'MailSendmailError' => 'Problem sa startovanjem mail servera (sendmail)',

        'SearchTooltip' => 'Pretraži sve filmove',
        'SearchTitle' => 'Traži film',

        'QueryReplaceField' => 'Field to replace',
        'QueryReplaceOld' => 'Trenutno ime',
        'QueryReplaceNew' => 'Novo ime',
        'QueryReplaceLaunch' => 'Replace',
        
        'ImportWindowTitle' => 'Odaberi polja koja će se uvesti',
        'ImportViewPicture' => 'Vidi sliku',
        'ImportSelectAll' => 'Odaberi sve',
        'ImportSelectNone' => 'Poništi odabrano',

        'MultiSiteTitle' => 'Za pretragu koristi ove sajtove',
        'MultiSiteUnused' => 'Nekorišćeni dodaci',
        'MultiSiteUsed' => 'Koristi ove dodatke',
        'MultiSiteLang' => 'Ubaci u listu dodatke na engleskom',
        'MultiSiteEmptyError' => 'Lista sajtova je prazna',
        'MultiSiteClear' => 'Obriši listu',
        
        'DisplayOptionsTitle' => 'Prikaži sledeće',
        'DisplayOptionsAll' => 'Odaberi sve',
        'DisplayOptionsSearch' => 'Taster pretrage',

        'GenresTitle' => 'Menjanje Žanrova',
        'GenresCategoryName' => 'Žanr',
        'GenresCategoryMembers' => 'Umesto žanra',
        'GenresLoad' => 'Učitaj listu',
        'GenresExport' => 'Sačuvaj listu kao fajl',
        'GenresModify' => 'Izmeni menjanje žanrova',

        'PropertiesName' => 'Collection name',
        'PropertiesLang' => 'Language code',
        'PropertiesOwner' => 'Owner',
        'PropertiesEmail' => 'Email',
        'PropertiesDescription' => 'Description',
        'PropertiesFile' => 'File Information',
        'PropertiesFilePath' => 'Full path',
        'PropertiesItemsNumber' => 'Number of items',
        'PropertiesFileSize' => 'Size',
        'PropertiesFileSizeSymbols' => ['Bytes', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'],
        'PropertiesCollection' => 'Collection properties',

        'MailProgramsTitle' => 'Programs for mail sending',
        'MailProgramsName' => 'Name',
        'MailProgramsCommand' => 'Command line',
        'MailProgramsRestore' => 'Restore defaults',
        'MailProgramsAdd' => 'Add a program',
        'MailProgramsInstructions' => 'In command line, some substitutions are made:
 %f is replaced with user\'s e-mail address.
 %t is replaced with the recipient address.
 %s is replaced with the subject of the message.
 %b is replaced with the body of the message.',

        'BookmarksBookmarks' => 'Bookmarks',
        'BookmarksFolder' => 'Directory',
        'BookmarksLabel' => 'Label',
        'BookmarksPath' => 'Path',
        'BookmarksNewFolder' => 'New folder',

        'AdvancedSearchType' => 'Type of search',
        'AdvancedSearchTypeAnd' => 'Items matching all criteria',
        'AdvancedSearchTypeOr' => 'Items matching at least one criterion',
        'AdvancedSearchCriteria' => 'Criteria',
        'AdvancedSearchAnyField' => 'Any field',
        'AdvancedSearchSaveTitle' => 'Save search',
        'AdvancedSearchSaveName' => 'Name',

        'BugReportSubject' => 'Bug report generated from GCstar',
        'BugReportVersion' => 'Version',
        'BugReportPlatform' => 'Operating system',
        'BugReportMessage' => 'Error message',
        'BugReportInformation' => 'Additional information',
    );
}
1;
