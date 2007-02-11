{
    package GCLang::PL;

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

        'LangName' => 'Polski',
        
        'Separator' => ': ',
        
        'Warning' => '<b>Ostrzeżenie</b>:
        
Informacje pobrane z internetu (za pomocą wtyczki 
do wyszukiwania) są <b>tylko do użytku prywatnego</b>.

Jakakolwiek dystrybucja pobranych danych bez
autoryzacji, <b>zabroniona</b>.

Aby dowiedzieć się skąd pochodzą dane pobrane
można użyć <b>przycisku pod szczegółami</b>.',
        
        'AllItemsFiltered' => 'Brak filmów pasujących do filtru',
        
#Installation
        'InstallDirInfo' => 'Instalacja w ',
        'InstallMandatory' => 'Pakiety wymagane',
        'InstallOptional' => 'Pakiety opcjonalne',
        'InstallErrorMissing' => 'Błąd : Następujące pakiety Perl, są wymagane: ',
        'InstallPrompt' => 'Katalog główny dla instalacji [/usr/local]: ',
        'InstallEnd' => 'Koniec instalacji',
        'InstallNoError' => 'Brak błędu',
        'InstallLaunch' => 'Może być uruchomiona tylko jedna kopia',
        'InstallDirectory' => 'Katalog główny',
        'InstallTitle' => 'Instalacja GCstar',
        'InstallDependencies' => 'Elementy',
        'InstallPath' => 'Ścieżka',
        'InstallOptions' => 'Opcje',
        'InstallSelectDirectory' => 'Wybierz katalog główny dla programu',
        'InstallWithClean' => 'Usuń pliku w katalogu instalacyjnym',
        'InstallWithMenu' => 'Dodaj GCstar do Menu aplikacji',
        'InstallNoPermission' => 'Błąd: Nie masz uprawnień do zapisywania w wybranym katalogu',
        'InstallMissingMandatory' => 'Brakuje wymaganych elementów. Nie będziesz w stanie zainstalować GCstar dopuki ich nie zainstalujesz.',
        'InstallMissingOptional' => 'Brakuje elementów opcjonalnych. Lista znajduje sie poniżej. Niektóre funkcje GCstar mogą nie działać, lub działać niepoprawnie.',
        'InstallMissingNone' => 'Możesz kontynuować instalacje GCstar.',
        'InstallOK' => 'OK',
        'InstallMissing' => 'Brak',
        'InstallMissingFor' => 'Brak',
        'InstallCleanDirectory' => 'Removing GCstar\'s files in directory: ',
        'InstallCopyDirectory' => 'Copying files in directory: ',
        'InstallCopyDesktop' => 'Copying desktop file in: ',

#Update
        'UpdateUseProxy' => 'Wybierz serwer proxy (naciśnij Enter aby pominąć): ', 
        'UpdateNoPermission' => 'Nie masz uprawnień do zapisu w tym katalogu: ', 
        'UpdateNone' => 'Nie znaleziono aktualizacji', 
        'UpdateFileNotFound' => 'Nie znaleziono pliku',

#Splash
        'SplashInit' => 'Uruchamianie',
        'SplashLoad' => 'Ładowanie Kolekcji',
        'SplashDisplay' => 'Displaying Collection',
        'SplashDone' => 'Gotowe',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'It seems you were using GCfilms before. What do you want to import from GCfilms to GCstar (it won\'t impact GCfilms if you still want to use it)?',
        'GCfilmsImportOptions' => 'Settings',
        'GCfilmsImportData' => 'Movies list',

#Menus
        'MenuFile' => 'Plik',
            'MenuNewList' => 'Nowa Kolekcja',
            'MenuHistory' => 'Ostatnio używana Kolekcja',
            'MenuLend' => 'Wyświetl Pożyczone Filmy',
            'MenuImport' => 'Import',	
            'MenuExport' => 'Eksport',
    
        'MenuEdit'  => 'Edycja',
            'MenuDuplicate' => 'Kopiuj film',
            'MenuEditDeleteCurrent' => 'Usuń Film',
            'MenuEditFields' => '_Change collection fields',
            'MenuEditLockItems' => 'Zablokuj Kolekcje',
    
        'MenuDisplay' => 'Filtr',
            'MenuAdvancedSearch' => 'A_dvanced Search',
            'MenuViewAllItems' => 'Pokaż wszystkie filmy',
            'MenuNoFilter' => 'Wszystkie',
    
        'MenuConfiguration' => 'Ustawienia',
            'MenuDisplayOptions' => 'Wyświetlane informacje',
            'MenuBorrowers' => 'Dłużnicy',
            'MenuGenresConversion' => 'Konwersja gatunków',
            
        'MenuBookmarks' => 'My _Collections',
            'MenuBookmarksAdd' => '_Add current collection',
            'MenuBookmarksEdit' => '_Edit bookmarked collections',

        'MenuHelp' => 'Pomoc',
            'MenuHelpContent' => 'Pomoc',
            'MenuAllPlugins' => 'View _plugins',
            'MenuBugReport' => 'Report a _bug',
            'MenuAbout' => 'O programie',
    
        'MenuNewWindow' => 'Pokaż film w nowym oknie',
        
        'ContextExpandAll' => 'Expand all',
        'ContextCollapseAll' => 'Collapse all',
    
        'DialogEnterNumber' => 'Please enter value',

        'RemoveConfirm' => 'Czy naprawdę chcesz usunąć ten film?',
        'DefaultNewItem' => 'New item',
        'NewItemTooltip' => 'Dodaj nowy film',
        'NoItemFound' => 'Nie znaleziono filmu, czy chcesz przeszukać następną stronę?',
        'OpenList' => 'Wybierz kolekcje',
        'SaveList' => 'Gdzie mam zapisać kolekcje?',
        'SaveListTooltip' => 'Zapisz kolekcje',
        'SaveCurrentList' => 'Określ, gdzie mam zapisać kolekcje',
        'SaveUnsavedChanges' => 'There are unsaved changes in your collection. Do you want to save them?',
        'SaveDontSave' => 'Don\'t save',
        'PreferencesTooltip' => 'Ustaw swoje preferencje',
        'ViewTooltip' => 'Zmień sposób wyświetlania kolekcji',
        'PlayTooltip' => 'Odtwórz wideo połączone z filmem',

        'StatusSave' => 'Saving...',
        'StatusLoad' => 'Loading...',
        'StatusSearch' => 'Trwa wyszukiwanie...',
        'StatusGetInfo' => 'Pobieranie informacji...',
        'StatusGetImage' => 'Pobieranie zdjęcia...',
                
        'SaveError' => 'Nie mogę zapisać listy filmów. Sprawdź uprawnienia lub wolne miejsce na dysku.',
        'OpenError' => 'Nie mogę odczytać listy filmów. Sprawdź uprawnienia.',
        'OpenFormatError' => 'Nie mogę odczytać listy filmów.',
        'ImageError' => 'Wybrany katalog dla obrazów jest niewłaściwy. Wybierz inny.',
        'OptionsCreationError'=> 'Nie mogę stworzyć pliku konfiguracji: ',
        'OptionsOpenError'=> 'Nie mogę otworzyć pliku konfiguracji: ',
        'OptionsSaveError'=> 'Nie mogę zapisać pliku konfiguracji: ',
        
        'RandomTooltip' => 'Co by tu dziś obejrzeć ?',
        'RandomError'=> 'Obejrzałeś wszystkie filmy',
        'RandomEnd'=> 'Nie ma więcej filmów',
        'RandomNextTip'=> 'Kolejna Propozycja',
        'RandomOkTip'=> 'Wybierz ten film',
        
        'AboutTitle' => 'O programie',
        'AboutDesc' => 'Katalog Filmów Gtk2',
        'AboutVersion' => 'Wersja',
        'AboutTeam' => 'Organizacja',
        'AboutWho' => 'Tian: Project manager, Programmer
Adolfo González : Programmer',
        'AboutLicense' => 'Distributed under the terms of the GNU GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Tłumaczenie: kepin & zomers',
        'AboutDesign' => 'Logo i webmaster: le Spektre',

        'ToolbarRandom' => 'Dziś wieczór',
        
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
        'ModelFilterActivated' => 'Should be in search box',
        'ModelFilterComparison' => 'Comparison',
        'ModelFilterContain' => 'Contains',
        'ModelFilterRange' => 'Range',
        'ModelFilterNumeric' => 'Comparison is numeric',
        'ModelFilterQuick' => 'Create a quick filter',
        'ModelTooltipName' => 'Use a name to re-use this model for many collections. If empty, the settings will be directly stored in the collection itself',
        'ModelTooltipLabel' => 'The field name as it will be displayed',
        'ModelTooltipGroup' => 'Used to group fields. Items with no value here will be in a default group',
        'ModelTooltipHistory' => 'Should the previous entered values be stored in a list associated to the field',
        'ModelTooltipFormat' => 'This format is used to determine the action to open the file with the Play button',
        'ModelTooltipLending' => 'This will add some fields to manage lendings',
        'ModelTooltipNumeric' => 'Should the values be consider as numbers for comparison',
        'ModelTooltipQuick' => 'This will add a submenu in the Filters one',

        'ResultsTitle' => 'Wybierz film',
        'ResultsNextTip' => 'Szukaj na następnej stronie',
        'ResultsPreview' => 'Preview',
        
        'OptionsTitle' => 'Preferencje',
        'OptionsBrowser' => 'Przeglądarka',
        'OptionsPlayer' => 'Odtwarzacz multimedialny',
        'OptionsAudio' => 'Audio player',
        'OptionsImages' => 'Katalog obrazków',
        'OptionsUseRelativePaths' => 'Używaj odpowiednich ścieżek dla obrazów',
        'OptionsLayout' => 'Położenie',
        'OptionsStatus' => 'Wyświetlaj pasek statusu',
        'OptionsWarning' => 'Ostrzeżenie: Zmiany zostaną wprowadzone dopiero po ponownym uruchomieniu programu.',
        'OptionsRemoveConfirm' => 'Potwierdzaj przed usunięciem filmu',
        'OptionsAutoSave' => 'Auto zapis kolekcji',
        'OptionsAutoLoad' => 'Load previous collection on startup',
        'OptionsSplash' => 'Pokazuj logo przy uruchamianiu',
        'OptionsImagesTitle' => 'Wybierz katalog',
        'OptionsProgramTitle' => 'Wybierz program który chcesz używać',
		'OptionsPlugins' => 'Strona do pobierania danych',
		'OptionsAskPlugins' => 'Pytaj (Wszystkie strony)',
		'OptionsPluginsMulti' => 'Wiele stron',
		'OptionsPluginsMultiAsk' => 'Pytaj (Wiele stron)',
		'OptionsPluginsList' => 'Ustaw listę',
        'OptionsAskImport' => 'Wybierz pola do importu',
		'OptionsProxy' => 'Używaj proxy',
        'OptionsLang' => 'Język',
        'OptionsMain' => 'Główny',
        'OptionsPaths' => 'Ścieżki',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Opcje',
        'OptionsDisplay' => 'Wyświetl',
        'OptionsToolbar' => 'Menu podręczne',
        'OptionsToolbars' => {0 => 'Brak', 1 => 'Mało', 2 => 'Dużo'},
        'OptionsToolbarPosition' => 'Pozycja',
        'OptionsToolbarPositions' => {0 => 'Góra', 1 => 'Dół', 2 => 'Lewa', 3 => 'Prawa'},
        'OptionsView' => 'Wyświetlanie',
        'OptionsViews' => {0 => 'Tekst', 1 => 'Obrazek', 2 => 'Szczegółowy'},
        'OptionsColumns' => 'Kolumny',
        'OptionsMailer' => 'E-mailer',
        'OptionsSMTP' => 'Serwer',
        'OptionsFrom' => 'Twój adres e-mail',
        'OptionsTransform' => 'Umieszczaj artykuły na końcu',
        'OptionsArticles' => 'Artykuły',
        'OptionsSearchStop' => 'Zezwalaj na zatrzymanie szukania',
        'OptionsAlwaysOriginal' => 'Używaj głównego tytułu jako tytułu oryginalnego',
        'OptionsHistory' => 'Rozmiar historii',
        'OptionsClearHistory' => 'Czyść historie',
		'OptionsStyle' => 'Skin',
        'OptionsDontAsk' => 'Nie pytaj więcej',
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

        'ImagesOptionsButton' => 'Ustawienia',
        'ImagesOptionsTitle' => 'Ustawienia listy obrazków',
        'ImagesOptionsSelectColor' => 'Wybierz kolor',
        'ImagesOptionsBg' => 'Tło',
        'ImagesOptionsBgPicture' => 'Obrazek jako tło',
        'ImagesOptionsFg'=> 'Zaznaczenie',
        'ImagesOptionsBgTooltip' => 'Zmień kolor tła',
        'ImagesOptionsFgTooltip'=> 'Zmień kolor zaznaczenia',
        'ImagesOptionsSizeLabel' => 'Rozmiar',
        'ImagesOptionsSizeList' => {0 => 'Bardzo mały', 1 => 'Mały', 2 => 'Średni', 3 => 'Duży', 4 => 'Ogromny'},
        'ImagesOptionsSizeTooltip' => 'Wybierz rozmiar obrazka',
		        
        'DetailedOptionsTitle' => 'Ustawienia dokładnej listy',
        'DetailedOptionsImageSize' => 'Rozmiar obrazków',
        'DetailedOptionsGroupItems' => 'Group items by',
		'DetailedOptionsFields' => 'Wybierz wyświetlane pola',
		'DetailedOptionsMasterOption' => 'Group master is',
		'DetailedOptionsMasterGenerated' => 'Auto generated',
		'DetailedOptionsMasterOrdered' => 'Determined by',

        'ExtractButton' => 'Informacje',
        'ExtractTitle' => 'Informacja o pliku wideo',
        'ExtractImport' => 'Używaj wartości',

        'FieldsListOpen' => 'Load a fields list from a file',
        'FieldsListSave' => 'Save fields list to a file',
        'FieldsListError' => 'This fields list cannot be used with this kind of collection',

        'ExportTitle' => 'Eksportuj listę filmów',
        'ExportFilter' => 'Eksportuj tylko wyświetlane filmy',
        'ExportFieldsTitle' => 'Pola do eksportowania',
        'ExportFieldsTip' => 'Wybierz pola, które chcesz wyeksportować',
        'ExportWithPictures' => 'Kopiuj obrazy do podkatalogu',

        'ImportListTitle' => 'Importuj inną listę filmów',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'Plik',
        'ImportExportSave' => 'Wybierz plik, który chcesz użyć',
        'ImportExportFieldsUnused' => 'Nieużywane pola',
        'ImportExportFieldsUsed' => 'Używane pola',
        'ImportExportFieldsFill' => 'Dodaj wszystkie',
        'ImportExportFieldsClear' => 'Usuń wszystkie',
        'ImportExportFieldsEmpty' => 'Musisz zaznaczyć chociaż jedno pole',
        'ImportExportFileEmpty' => 'Musisz określić nazwę pliku',
        'ImportFieldsTitle' => 'Pola do zaimportowania',
        'ImportFieldsTip' => 'Wybierz pola, które chcesz zaimportować',
        'ImportNewList' => 'Stwórz nową kolekcje',
        'ImportCurrentList' => 'Dodaj do aktualnej kolekcji',
        'ImportDropError' => 'Jeden lub więcej z ładowanych plików spowodował błąd. Poprzednia lista zostanie przywrócona.',
        'ImportGenerateId' => 'Generate identifier for each item',

        'FileOverwrite' => 'Plik już istnieje. Czy chcesz go zastąpić?',

        'PanelCompact' => 'Kompaktowy',
        'PanelReadOnly' => 'Tylko do odczytu',
        'PanelForm' => 'Zakładki',

        'PanelSearchButton' => 'Pobierz informacje',
        'PanelSearchTip' => 'Szukaj w internecie informacji o tym tytule',
        'PanelImageTipOpen' => 'Kliknij na zdjęciu aby wybrać inne.',
        'PanelImageTipView' => 'Click on the picture to view it in real size.',
        'PanelImageTipMenu' => ' Right click for more options.',
        'PanelImageTitle' => 'Wybierz zdjęcie',
        'PanelImageNoImage' => 'No image',
        'PanelSelectFileTitle' => 'Wybierz plik',
        'PanelRestoreDefault' => 'Restore default',

        'PanelFrom' =>'From',
        'PanelTo' =>'To',

        'PanelWeb' => 'Sprawdź informacje',
        'PanelWebTip' => 'Sprawdź informacje w sieci, o tym filmie',
        'PanelRemoveTip' => 'Usuń wybrany film',

        'PanelDateSelect' => 'Wybierz datę',
        'PanelNobody' => 'Nikt',
        'PanelUnknown' => 'Nieznany',
        'PanelAdded' => 'Add date',
        'PanelLocation' => 'Lokalizacja',

        'PanelLending' => 'Pożyczanie',
        'PanelBorrower' => 'Dłużnik',
        'PanelLendDate' => 'Data pożyczenia',
        'PanelHistory' => 'Historia wypożyczania',
        'PanelReturned' => 'Zwrócony Film',
        'PanelReturnDate' => 'Data zwrotu',
        'PanelLendedYes' => 'Pożyczone',
        'PanelLendedNo' => 'Dostępne',

        'CheckUndef' => 'Oba',
        'CheckYes' => 'Tak',
        'CheckNo' => 'Nie',

        'ToolbarAll' => 'Zobacz wszystkie',
        'ToolbarAllTooltip' => 'Zobacz wszystkie filmy',
        'ToolbarGroupBy' => 'Group by',
        'ToolbarGroupByTooltip' => 'Select the field to use to group items in list',
        
        'PluginsTitle' => 'Szukaj filmu',
        'PluginsQuery' => 'Query',
        'PluginsFrame' => 'Szukaj strony',
        'PluginsLogo' => 'Logo',
        'PluginsName' => 'Nazwa',
        'PluginsSearchFields' => 'Search fields',
        'PluginsAuthor' => 'Autor',
        'PluginsLang' => 'Język',
        'PluginsUseSite' => 'Używaj wybranej strony w kolejnych wyszukiwaniach',

        'BorrowersTitle' => 'Konfiguracja dłużnika',
        'BorrowersList' => 'Dłużnicy',
        'BorrowersName' => 'Nazwa',
        'BorrowersEmail' => 'E-mail',
        'BorrowersAdd' => 'Dodaj',
        'BorrowersRemove' => 'Usuń',
        'BorrowersEdit' => 'Edytuj',
        'BorrowersTemplate' => 'Kopia e-mail',
        'BorrowersSubject' => 'Temat e-mail',
        'BorrowersNotice1' => '%1 - nazwa dłużnika',
        'BorrowersNotice2' => '%2 - tytuł filmu',
        'BorrowersNotice3' => '%3 - data wypożyczenia',

        'BorrowersImportTitle' => 'Import borrowers information',
        'BorrowersImportType' => 'File format:',
        'BorrowersImportFile' => 'File:',

        'BorrowedTitle' => 'Pożyczone filmy',
        'BorrowedDate' => 'Od',

        'MailTitle' => 'Wyślij e-mail',
        'MailFrom' => 'Od: ',
        'MailTo' => 'Do: ',
        'MailSubject' => 'Temat: ',
        'MailSmtpError' => 'Problem z serwerem SMTP',
        'MailSendmailError' => 'Błąd załadowania funkcji sendmail',

        'SearchTooltip' => 'Szukaj w wszystkich filmach',
        'SearchTitle' => 'Szukanie filmu',

        'QueryReplaceField' => 'Field to replace',
        'QueryReplaceOld' => 'Aktualna nazwa',
        'QueryReplaceNew' => 'Nowa nazwa',
        'QueryReplaceLaunch' => 'Replace',
        
        'ImportWindowTitle' => 'Wybierz pola do importu',
        'ImportViewPicture' => 'Zobacz obraz',
        'ImportSelectAll' => 'Zaznacz wszystkie',
        'ImportSelectNone' => 'Odznacz wszystkie',

        'MultiSiteTitle' => 'Strony używane do wyszukiwania',
        'MultiSiteUnused' => 'Nieużywane wtyczki',
        'MultiSiteUsed' => 'Używane wtyczki',
        'MultiSiteLang' => 'Wypełnij listę angielskimi wtyczkami',
        'MultiSiteEmptyError' => 'Twoja lista stron jest pusta',
        'MultiSiteClear' => 'Wyczyść list',
        
        'DisplayOptionsTitle' => 'Pozycje do wyświetlenia',
        'DisplayOptionsAll' => 'Zaznacz wszystkie',
        'DisplayOptionsSearch' => 'Przycisk Szukania',

        'GenresTitle' => 'Konwersja gatunków',
        'GenresCategoryName' => 'Użyj gatunku',
        'GenresCategoryMembers' => 'Zastąp gatunek',
        'GenresLoad' => 'Załaduj listę',
        'GenresExport' => 'Zapisz listę do pliku',
        'GenresModify' => 'Edytuj konwersje',

        'PropertiesName' => 'Collection name',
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
    );
}

1;
