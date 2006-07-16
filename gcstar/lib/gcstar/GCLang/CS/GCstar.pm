{
    package GCLang::CS;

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

        'LangName' => 'Czech',
        
        'Separator' => ': ',
        
        'Warning' => '<b>Varování</b>:
        
Informace získané ze serverů (vyhledávacím pluginem) 
jsou pouze pro <b>osobní použití</b>.

Jakákoliv redistribuce je zakázána bez <b>přímého souhlasu</b> serverů.

K rozlišení, který server vlastní dané informace, můžete použít
<b>tlačítko pod detaily filmu</b>.',
        
        'AllItemsFiltered' => 'Žádný záznam pro Vaše zadání',
        
#Installation
        'InstallDirInfo' => 'Instaluji do ',
        'InstallMandatory' => 'Povinné součásti',
        'InstallOptional' => 'Volitelné součásti',
        'InstallErrorMissing' => 'Chyba: Musí být nainstalovány následující komponenty Perlu: ',
        'InstallPrompt' => 'Základní adresář pro instalaci [/usr/local]: ',
        'InstallEnd' => 'Konec instalace',
        'InstallNoError' => 'Bez chyb',
        'InstallLaunch' => 'Před použitím aplikace musíte spustit ',
        'InstallDirectory' => 'Základní adresář',
        'InstallTitle' => 'Instalace GCstar',
        'InstallDependencies' => 'Závislosti',
        'InstallPath' => 'Cesta',
        'InstallOptions' => 'Volby',
        'InstallSelectDirectory' => 'Vyberte adresář pro instalaci',
        'InstallWithClean' => 'Odstraňte soubory z adresáře pro instalaci',
        'InstallWithMenu' => 'Přidat GCstar do menu Aplikace',
        'InstallNoPermission' => 'Chyba: Nemáte oprávnění k zápisu do zvoleného adresáře',
        'InstallMissingMandatory' => 'Povinné závislosti chybí. Instalace GCstar není možná, dokud nebudou přidány do systému.',
        'InstallMissingOptional' => 'Několik volitelných součástí chybí. Jejich seznam je níže. GCstar může být nainstalován, ale některé vlastnosti nebudou dostupné.',
        'InstallMissingNone' => 'Všechny potřebné součásti jsou nainstalovány. Instalace může pokračovat.',
        'InstallOK' => 'OK',
        'InstallMissing' => 'Chybí',
        'InstallMissingFor' => 'Chybí',

#Update
        'UpdateUseProxy' => 'Použít Proxy (pokud není potřeba, stiskni enter): ',
        'UpdateNoPermission' => 'Nemáte právo zápisu v tomto adresáři: ',
        'UpdateNone' => 'Update není k dispozici',
        'UpdateFileNotFound' => 'Soubor nenalezen',

#Splash
        'SplashInit' => 'Inicializace',
        'SplashLoad' => 'Nahrávám sbírku',
        'SplashDone' => 'Hotovo',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'It seems you were using GCfilms before. What do you want to import from GCfilms to GCstar (it won\'t impact GCfilms if you still want to use it)?',
        'GCfilmsImportOptions' => 'Settings',
        'GCfilmsImportData' => 'Movies list',

#Menus
        'MenuFile' => '_Soubor',
            'MenuNewList' => '_Nová sbírka',
            'MenuHistory' => 'N_edávné sbírky',
            'MenuLend' => 'Zobraz _půjčené filmy',
            'MenuImport' => '_Import',	
            'MenuExport' => '_Export',
    
        'MenuEdit'  => '_Úpravy',
            'MenuDuplicate' => '_Duplikuj film',
            'MenuEditDeleteCurrent' => '_Vymaž film',
            'MenuEditFields' => '_Change collection fields',
            'MenuEditLockItems' => '_Zamkni sbírku',
    
        'MenuDisplay' => 'F_iltr',
            'MenuViewAllItems' => 'Zobrazit _všechny filmy',
            'MenuNoFilter' => '_Všechny filmy',
    
        'MenuConfiguration' => '_Nastavení',
            'MenuDisplayOptions' => '_Zobrazené informace',
            'MenuBorrowers' => '_Dlužníci',
            'MenuGenresConversion' => '_Konverze žánru',
        
        'MenuHelp' => '_Nápověda',
            'MenuHelpContent' => '_Nápověda',
            'MenuAbout' => '_O aplikaci GCstar',
    
        'MenuNewWindow' => 'Zobrazit filmy v _novém okně',
        
        'ContextExpandAll' => 'Expand all',
        'ContextCollapseAll' => 'Collapse all',
    
        'DialogEnterNumber' => 'Please enter value',

        'RemoveConfirm' => 'Opravdu chcete vymazat tento film?',
        'DefaultNewItem' => 'New item',
        'NewItemTooltip' => 'Přidat nový film',
        'NoItemFound' => 'Film nebyl nalezen. Chcete ho zkusit najít na jiném serveru?',
        'OpenList' => 'Prosím vyberte sbírku',
        'SaveList' => 'Prosím vyberte, kam uložit sbírku',
        'SaveListTooltip' => 'Uložit současnou sbírku',
        'SaveCurrentList' => 'Napřed specifikujte, kam uložit současnou sbírku',
        'PreferencesTooltip' => 'Umožňuje změnu nastavení',
        'ViewTooltip' => 'Změní zobrazení sbírky',
        'PlayTooltip' => 'Přehraje video associované filmem',

        'StatusSearch' => 'Hledám...',
        'StatusGetInfo' => 'Stahuji informace...',
        'StatusGetImage' => 'Stahuji obrázek...',
                
        'SaveError' => 'Nemohu uložit seznam filmů. Prosím zkontrolujte přístupová práva a volné místo na disku.',
        'OpenError' => 'Nemohu otevřít seznam filmů. Prosím zkontrolujte přístupová práva.',
        'OpenFormatError' => 'Nemohu otevřít seznam filmů.',
        'ImageError' => 'Adresář vybraný k ukládání obrázků není správný. Prosím vyberte jiný.',
        'OptionsCreationError'=> 'Nemohu vytvořit soubor s nastavením: ',
        'OptionsOpenError'=> 'Nemohu otevřít soubor s nastavením: ',
        'OptionsSaveError'=> 'Nemohu uložit soubor s nastavením: ',
        
        'RandomTooltip' => 'Na co se dnes večer podívám?',
        'RandomError'=> 'Nemáte žádné filmy, které jste neviděl',
        'RandomEnd'=> 'Nemáte další filmy',
        'RandomNextTip'=> 'Další tip',
        'RandomOkTip'=> 'Přijmout tento film',
        
        'AboutTitle' => 'O aplikaci GCstar',
        'AboutDesc' => 'Gtk2 katalog filmů',
        'AboutVersion' => 'Verze',
        'AboutTeam' => 'Tým',
        'AboutWho' => 'Tian: Project manager, Programmer
Adolfo González : Programmer',
        'AboutLicense' => 'Distribuováno za podmínek GNU GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Český překlad připravil TomCat1',
        'AboutDesign' => 'Logo a webdesign od le Spektre',

        'ToolbarRandom' => 'Dnes večer',
        
        'ModelsSelect' => 'Select a collection type',
        'ModelsPersonal' => 'Personal models',
        'ModelsDefault' => 'Default models',
        'ModelsList' => 'Collection definition',
        'ModelSettings' => 'Collection settings',
        'ModelNewType' => 'New collection type',
        'ModelName' => 'Name of the collection type:',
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
        'ModelFieldTypeHistoryText' => 'Short text with history',
        'ModelFieldTypeLongText' => 'Long text',
        'ModelFieldTypeYesNo' => 'Yes/No',
        'ModelFieldTypeNumber' => 'Number',
        'ModelFieldTypeDate' => 'Date',
        'ModelFieldTypeOptions' => 'Pre-defined values list',
        'ModelFieldTypeImage' => 'Image',
        'ModelFieldTypeSingleList' => 'Simple list',
        'ModelFieldTypeDoubleList' => '2-columns list',
        'ModelFieldTypeButton' => 'Button',
        'ModelFieldTypeUrl' => 'Url',
        'ModelFieldTypeFile' => 'File',
        'ModelFieldParameters' => 'Parameters',
        'ModelFieldHasHistory' => 'Use an history',
        'ModelFieldStep' => 'Increment step',
        'ModelFieldFileFormat' => 'File format',
        'ModelFieldFileFile' => 'Simple file',
        'ModelFieldFileImage' => 'Image',
        'ModelFieldFileVideo' => 'Video',
        'ModelFieldFileAudio' => 'Audio',
        'ModelFieldFileProgram' => 'Program',
        'ModelFieldFileUrl' => 'URL',
        'ModelOptionsFields' => 'Fields to use',
        'ModelOptionsFieldsAuto' => 'Automatic',
        'ModelOptionsFieldsTitle' => 'As title',
        'ModelOptionsFieldsId' => 'As identifier',
        'ModelOptionsFieldsCover' => 'As cover',
        'ModelCollectionSettings' => 'Collection settings',
        'ModelCollectionSettingsLending' => 'Items could be borrowed',
        'ModelFilterActivated' => 'Should be in search box',
        'ModelFilterComparison' => 'Comparison',
        'ModelFilterContain' => 'Contains',
        'ModelFilterRange' => 'Range',
        'ModelFilterNumeric' => 'Comparison is numeric',
        'ModelFilterQuick' => 'Create a quick filter',

        'ResultsTitle' => 'Vyberte film',
        'ResultsNextTip' => 'Hledat na dalším serveru',
        
        'OptionsTitle' => 'Možnosti',
        'OptionsBrowser' => 'Webový prohlížeč',
        'OptionsPlayer' => 'Přehrávač videa',
        'OptionsAudio' => 'Audio player',
        'OptionsImages' => 'Adresář s obrázky',
        'OptionsUseRelativePaths' => 'Pro obrázky používat relativní cesty',
        'OptionsLayout' => 'Rozložení',
        'OptionsStatus' => 'Zobrazit stavový řádek',
        'OptionsWarning' => 'Varování: Změny v této záložce budou bez efektu až do restartu aplikace',
        'OptionsRemoveConfirm' => 'Před smazáním filmu požadovat potvrzení',
        'OptionsAutoSave' => 'Automaticky ukládat sbírku',
        'OptionsSplash' => 'Zobrazit úvodní obrázek',
        'OptionsImagesTitle' => 'Vyberte adresář pro ukládání obrázků',
        'OptionsProgramTitle' => 'Vyberte webový prohlížeč',
		'OptionsPlugins' => 'Server, odkud stahovat data',
		'OptionsAskPlugins' => 'Zeptat se (všechny servery)',
		'OptionsPluginsMulti' => 'Více serverů',
		'OptionsPluginsMultiAsk' => 'Zeptat se (více serverů)',
		'OptionsPluginsList' => 'Nastavit seznam',
        'OptionsAskImport' => 'Vyberte pole, která se importují',
		'OptionsProxy' => 'Použít proxy',
        'OptionsLang' => 'Jazyk',
        'OptionsMain' => 'Hlavní',
        'OptionsPaths' => 'Cesty',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Vlastnosti',
        'OptionsDisplay' => 'Zobrazení',
        'OptionsToolbar' => 'Nástrojová lišta',
        'OptionsToolbars' => {0 => 'Žádná', 1 => 'Malá', 2 => 'Velká'},
        'OptionsToolbarPosition' => 'Umístění',
        'OptionsToolbarPositions' => {0 => 'Nahoře', 1 => 'Dole', 2 => 'Vlevo', 3 => 'Vpravo'},
        'OptionsView' => 'Zobrazení',
        'OptionsViews' => {0 => 'Text', 1 => 'Obrázek', 2 => 'Detailní'},
        'OptionsColumns' => 'Sloupce',
        'OptionsMailer' => 'E-mailer',
        'OptionsSMTP' => 'Server',
        'OptionsFrom' => 'E-mail',
        'OptionsTransform' => 'Členy umístit na konce názvů',
        'OptionsArticles' => 'Členy (odděleny čárkou)',
        'OptionsSearchStop' => 'Umožnit zrušení hledání',
        'OptionsAlwaysOriginal' => 'Použít hlavní titul jako originální titul, pokud není vyplněn',
        'OptionsHistory' => 'Velikost historie',
        'OptionsClearHistory' => 'Vyčistit historii',
		'OptionsStyle' => 'Skin',
        'OptionsDontAsk' => 'Příště se nedotazovat',
        'OptionsPathProgramsGroup' => 'Applications',
        'OptionsPathImagesGroup' => 'Images',
        'OptionsInternetDataGroup' => 'Data import',
        'OptionsInternetSettingsGroup' => 'Settings',
        'OptionsDisplayInformationGroup' => 'Information display',
        'OptionsDisplayArticlesGroup' => 'Articles',
        'OptionsImagesDisplayGroup' => 'Display',
        'OptionsImagesStyleGroup' => 'Style',
        'OptionsDetailedPreferencesGroup' => 'Preferences',
        'OptionsFeaturesConveniencesGroup' => 'Conveniences',

        'ImagesOptionsButton' => 'Nastavení',
        'ImagesOptionsTitle' => 'Nastavení pro seznam obrázků',
        'ImagesOptionsSelectColor' => 'Vybrat barvu',
        'ImagesOptionsBg' => 'Pozadí',
        'ImagesOptionsBgPicture' => 'Použít obrázek na pozadí',
        'ImagesOptionsFg'=> 'Výběr',
        'ImagesOptionsBgTooltip' => 'Změna barvy pozadí',
        'ImagesOptionsFgTooltip'=> 'Změna barvy výběru',
        'ImagesOptionsSizeLabel' => 'Velikost obrázků',
        'ImagesOptionsSizeList' => {0 => 'Velmi malé', 1 => 'Malé', 2 => 'Středně velké', 3 => 'Velké', 4 => 'Velmi velké'},
        'ImagesOptionsSizeTooltip' => 'Výběr velikosti obrázků',
		        
        'DetailedOptionsTitle' => 'Nastavení detailního seznamu',
        'DetailedOptionsImageSize' => 'Velikost obrázků',
        'DetailedOptionsGroupItems' => 'Group items by',
		'DetailedOptionsFields' => 'Výběr zobrazených polí',
		'DetailedOptionsMasterOption' => 'Group master is',
		'DetailedOptionsMasterGenerated' => 'Auto generated',
		'DetailedOptionsMasterOrdered' => 'Determined by',

        'ExtractButton' => 'Informace',
        'ExtractTitle' => 'Informace o video souboru',
        'ExtractSize' => 'Velikost',
        'ExtractLength' => 'Délka (v minutách)',
        'ExtractType' => 'Video formát',
        'ExtractAudioEncoding' => 'Audio formát',
        'ExtractImport' => 'Použít hodnoty',

        'ExportTitle' => 'Export seznamu filmů',
        'ExportFilter' => 'Export pouze zobrazených filmů',
        'ExportFieldsTitle' => 'Pole k exportu',
        'ExportFieldsTip' => 'Vyber pole k exportu',
        'ExportWithPictures' => 'Zkopírovat obrázky do podadresáře',

        'ImportListTitle' => 'Import dalšího seznamu filmů',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'Soubor',
        'ImportExportSave' => 'Prosím vyberte soubor',
        'ImportExportFieldsUnused' => 'Nepoužité pole',
        'ImportExportFieldsUsed' => 'Použité pole',
        'ImportExportFieldsFill' => 'Přidat vše',
        'ImportExportFieldsClear' => 'Odebrat vše',
        'ImportExportFieldsEmpty' => 'Musíte vybrat alespoň jedno pole',
        'ImportExportFileEmpty' => 'Musíte zadat jméno souboru',
        'ImportFieldsTitle' => 'Pole k importu',
        'ImportFieldsTip' => 'Vyberte pole k importu',
        'ImportNewList' => 'Vytvořit novou kolekci',
        'ImportCurrentList' => 'Přidat do stávojící kolekce',
        'ImportDropError' => 'Při otevírání souboru se vyskytl problém. Znovu se načte předchozí seznam.',

        'FileOverwrite' => 'Tento soubor již existuje. Chcete jej přepsat?',

        'PanelCompact' => 'Kompaktní',
        'PanelReadOnly' => 'Pouze pro čtení',
        'PanelForm' => 'Záložky',

        'PanelSearchButton' => 'Stáhnout Informace',
        'PanelSearchTip' => 'Hledá informace o tomto filmu na webu',
        'PanelImageTipOpen' => 'Pro výběr jiného obrázku klikněte na obrázek.',
        'PanelImageTipView' => 'Click on the picture to view it in real size.',
        'PanelImageTipMenu' => ' Pod pravým tlačítkem je více voleb.',
        'PanelImageTitle' => 'Vyberte obrázek',
        'PanelSelectFileTitle' => 'Vyberte soubor',

        'PanelFrom' =>'From',
        'PanelTo' =>'To',

        'PanelWeb' => 'Zobrazit informace',
        'PanelWebTip' => 'Zobrazí informace o filmu na webu',
        'PanelRemoveTip' => 'Odstraní stávající film',

        'PanelDateSelect' => 'Vyberte datum',
        'PanelNobody' => 'Nikomu',
        'PanelUnknown' => 'Neznámo',

        'PanelLending' => 'Zápůjčky',
        'PanelBorrower' => 'Dlužník',
        'PanelLendDate' => 'Půjčeno od',
        'PanelHistory' => 'Historie zápůjček',
        'PanelReturned' => 'Film vrácen',
        'PanelReturnDate' => 'Datum vrácení',
        'PanelLendedYes' => 'Půjčeno',
        'PanelLendedNo' => 'Dostupné',

        'CheckUndef' => 'Nezáleží',
        'CheckYes' => 'Ano',
        'CheckNo' => 'Ne',

        'ToolbarAll' => 'Zobrazit vše',
        'ToolbarAllTooltip' => 'Zobrazí všechny filmy',
        'ToolbarGroupBy' => 'Group by',
        'ToolbarGroupByTooltip' => 'Select the field to use to group items in list',
        
        'PluginsTitle' => 'Hledat film',
        'PluginsFrame' => 'Hledat na serveru',
        'PluginsLogo' => 'Logo',
        'PluginsName' => 'Jméno',
        'PluginsAuthor' => 'Autor',
        'PluginsLang' => 'Jazyk',
        'PluginsUseSite' => 'Použít vybraný server pro další hledání',

        'BorrowersTitle' => 'Konfigurace dlužníků',
        'BorrowersList' => 'Dlužníci',
        'BorrowersName' => 'Jméno',
        'BorrowersEmail' => 'E-mail',
        'BorrowersAdd' => 'Přidat',
        'BorrowersRemove' => 'Odebrat',
        'BorrowersEdit' => 'Editace',
        'BorrowersTemplate' => 'Šablona mailu',
        'BorrowersSubject' => 'Předmět mailu',
        'BorrowersNotice1' => '%1 bude nahrazen jménem dlužníka',
        'BorrowersNotice2' => '%2 bude nahrazen názvem filmu',
        'BorrowersNotice3' => '%3 bude nahrazen datem výpujčky',

        'BorrowedTitle' => 'Půjčené filmy',
        'BorrowedDate' => 'Od',

        'MailTitle' => 'Poslat e-mail',
        'MailFrom' => 'Od: ',
        'MailTo' => 'Komu: ',
        'MailSubject' => 'Předmět: ',
        'MailSmtpError' => 'Problém s připojením k SMTP serveru',
        'MailSendmailError' => 'Problém se spuštěním sendmailu',

        'SearchTooltip' => 'Prohledává všechny filmy',
        'SearchTitle' => 'Hledání filmů',

        'QueryReplaceField' => 'Field to replace',
        'QueryReplaceOld' => 'Současné jméno',
        'QueryReplaceNew' => 'Nové jméno',
        'QueryReplaceLaunch' => 'Replace',
        
        'ImportWindowTitle' => 'Vyberte pole k importu',
        'ImportViewPicture' => 'Zobrazit obrázek',
        'ImportSelectAll' => 'Vybrat vše',
        'ImportSelectNone' => 'Nevybírat nic',

        'MultiSiteTitle' => 'Pro hledání použít tyto servery',
        'MultiSiteUnused' => 'Nepoužité servery',
        'MultiSiteUsed' => 'Použité servery',
        'MultiSiteLang' => 'Vybrat české servery',
        'MultiSiteEmptyError' => 'Máte prázdný seznam serverů',
        'MultiSiteClear' => 'Vymazat seznam',
        
        'DisplayOptionsTitle' => 'Zobrazit položky',
        'DisplayOptionsAll' => 'Vybrat vše',
        'DisplayOptionsSearch' => 'Stáhnout informace',

        'GenresTitle' => 'Konverze žánrů',
        'GenresCategoryName' => 'Použít žánr',
        'GenresCategoryMembers' => 'Nahradit žánr',
        'GenresLoad' => 'Nahrát seznam',
        'GenresExport' => 'Uložit seznam do souboru',
        'GenresModify' => 'Upravit konverzi',
    );
}
1;
