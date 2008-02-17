{
    package GCLang::SV; # Use the swedish language package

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

        'LangName' => 'Svenska',
        
        'Separator' => ': ',
        
        'Warning' => '<b>Varning</b>:
        
Information nerladdad från hemsidor (genom söktilläggen) är <b>enbart för privat bruk</b>.        

Alla nydistribueringar är förbjudna utan respektive hemsidors <b>explicita medgivande</b>. 

För att avgöra vilken hemsida som äger informationen, så kan du använda <b>knappen under artikelns detaljer</b>.',
        
        'AllItemsFiltered' => 'Inga artiklar matchar ditt filteringskriterium',
        
#Installation
        'InstallDirInfo' => 'Installera i ',
        'InstallMandatory' => 'Nödvändiga komponenter',
        'InstallOptional' => 'Valfria komponenter',
        'InstallErrorMissing' => 'Fel : Följande Perl komponenter måste installeras',
        'InstallPrompt' => 'Grundkatalog för installation [/usr/local]: ',
        'InstallEnd' => 'Installationen slutförd',
        'InstallNoError' => 'Inga fel påträffades',
        'InstallLaunch' => 'För att starta programmet, så kan du starta ',
        'InstallDirectory' => 'Grundkatalog',
        'InstallTitle' => 'GCstar installation',
        'InstallDependencies' => 'Beroenden',
        'InstallPath' => 'Sökväg',
        'InstallOptions' => 'Inställningar',
        'InstallSelectDirectory' => 'Välj grundkatalog för installationen',
        'InstallWithClean' => 'Ta bort filer som hittats i installationskatalogen',
        'InstallWithMenu' => 'Lägg till GCstar till Program-menyn',
        'InstallNoPermission' => 'Fel: Du har inte rättighet att skriva till vald katalog',
        'InstallMissingMandatory' => 'Nödvändiga beroenden fattas. Du kommer inte kunna installera GCstar förrän de har lagts till i ditt system.',
        'InstallMissingOptional' => 'Valfria beroenden fattas. De är listade under. GCstar kommer att installeras men viss funktionalitet kommer inte vara tillgänglig.',
        'InstallMissingNone' => 'Inga beroenden fattas. Du bör fortsätta installationen av GCstar.',
        'InstallOK' => 'OK',
        'InstallMissing' => 'Fattas',
        'InstallMissingFor' => 'Fattas för',
        'InstallCleanDirectory' => 'Tar bort GCstar\'s filer i katalogen: ',
        'InstallCopyDirectory' => 'Kopiera filer i katalogen: ',
        'InstallCopyDesktop' => 'Kopiera skrivbordsfilen i: ',

#Update
        'UpdateUseProxy' => 'Proxy att använda (Tryck bara enter om ingen): ',
        'UpdateNoPermission' => 'Skrivrättighet nekad i denna katalog: ',
        'UpdateNone' => 'Inga updateringar har hittats',
        'UpdateFileNotFound' => 'Filen ej hittad',

#Splash
        'SplashInit' => 'Initiering',
        'SplashLoad' => 'Laddar Samling',
        'SplashDisplay' => 'Visar Samling',
        'SplashSort' => 'Sorterar samling',
        'SplashDone' => 'Färdig',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'Det verkar som du använt GCfilms tidigare. Vad vill du importera från GCfilms till GCstar (det kommer inte att påverka GCfilms ifall du fortfarande vill använda det)?',
        'GCfilmsImportOptions' => 'Inställningar',
        'GCfilmsImportData' => 'Filmlista',

#Menus
        'MenuFile' => '_Arkiv',
            'MenuNewList' => '_Ny Samling',
            'MenuHistory' => '_Tidigare Samlingar',
            'MenuLend' => 'Visa _Lånade Artiklar',
            'MenuImport' => '_Importera',	
            'MenuExport' => '_Exportera',
    
        'MenuEdit'  => '_Redigera',
            'MenuDuplicate' => 'Ko_piera artikel',
            'MenuEditDeleteCurrent' => '_Ta bort artikel',
            'MenuEditFields' => '_Ändra samlingens fält',
            'MenuEditLockItems' => '_Lås Samling',
    
        'MenuDisplay' => 'F_ilter',
            'MenuSavedSearches' => 'Saved searches',
            'MenuAdvancedSearch' => 'A_vancerad Sök',
            'MenuViewAllItems' => 'Visa _Alla artiklar',
            'MenuNoFilter' => '_Någon',
    
        'MenuConfiguration' => '_Inställningar',
            'MenuDisplayOptions' => '_Visad Information',
            'MenuBorrowers' => '_Låntagare',
            'MenuToolbarConfiguration' => '_Toolbar controls',
            'MenuGenresConversion' => 'Genre _Konvertering',
        
        'MenuBookmarks' => 'Mina _Samlingar',
            'MenuBookmarksAdd' => '_Lägg till aktuell samling',
            'MenuBookmarksEdit' => '_Redigera sparade samlingar',

        'MenuHelp' => '_Hjälp',
            'MenuHelpContent' => '_Innehåll',
            'MenuAllPlugins' => 'Visa _tillägg',
            'MenuBugReport' => 'Rapportera en _bugg',
            'MenuAbout' => '_Om GCstar',
    
        'MenuNewWindow' => 'Visa artikel i _Nytt Fönster',
        
        'ContextExpandAll' => 'Expandera alla',
        'ContextCollapseAll' => 'Komprimera alla',
        
        'DialogEnterNumber' => 'Var god ange ett värde',

        'RemoveConfirm' => 'Är du säker på att du vill ta bort denna artikel?',
        'DefaultNewItem' => 'Ny artikel',
        'NewItemTooltip' => 'Lägg till en ny artikel',
        'NoItemFound' => 'Ingenting hittades. Vill du söka på en annan hemsida?',
        'OpenList' => 'Var god välj samling',
        'SaveList' => 'Var god välj vart du vill spara samlingen',
        'SaveListTooltip' => 'Spara aktuell samling',
        'SaveCurrentList' => 'Specificera först vart du vill spara aktuell samling',
        'SaveUnsavedChanges' => 'Det finns osparade ändringar i din samling. Vill du spara dem?',
        'SaveDontSave' => 'Spara inte',
        'PreferencesTooltip' => 'Ställ in dina inställningar',
        'ViewTooltip' => 'Ändra samlingsvisning',
        'PlayTooltip' => 'Spela video associerad med artikel',

        'StatusSave' => 'Sparar...',
        'StatusLoad' => 'Laddar...',
        'StatusSearch' => 'Sökning pågår...',
        'StatusGetInfo' => 'Hämtar information...',
        'StatusGetImage' => 'Hämtar bild...',
                
        'SaveError' => 'Artikellistan kunde inte sparas. Var god kontrollera rättigheter och ledigt diskutrymme.',
        'OpenError' => 'Artikellistan kunde inte öppnas. Var god kontrollera rättigheter.',
		'OpenFormatError' => 'Artikellistan kunde inte öppnas. Formatet kan vara felaktigt.',
        'OpenVersionWarning' => 'Collection was created with a more recent version of GCstar. If you save it, you may loose some data.',
        'OpenVersionQuestion' => 'Do you still want to continue?',
        'ImageError' => 'Vald katalog att spara bilder till är felaktig. Var god välj en annan.',
        'OptionsCreationError'=> 'Kan inte skapa inställningsfil: ',
        'OptionsOpenError'=> 'Kan inte öppna inställningsfil: ',
        'OptionsSaveError'=> 'Kan inte spara inställningsfil: ',
        
        'RandomTooltip' => 'Vad ska vi se ikväll ?',
        'RandomError'=> 'Du har inga artiklar som kan bli valda',
        'RandomEnd'=> 'Det finns inga fler artiklar',
        'RandomNextTip'=> 'Nästa förslag',
        'RandomOkTip'=> 'Acceptera denna artikel',
        
        'AboutTitle' => 'Om GCstar',
        'AboutDesc' => 'Samlingshanterare',
        'AboutVersion' => 'Version',
        'AboutTeam' => 'Team',
        'AboutWho' => 'Christian Jodar (Tian): Projektföreståndare, Programmerare
Adolfo González: Programmerare
Nyall Dawson (Zombiepig): Programmerare',
        'AboutLicense' => 'Distribuerad under GNU GPL Licensen, Logotyper Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Svensk översättning av anonym medarbetare',
        'AboutDesign' => 'Logotyper och webbdesign skapad av le Spektre',

        'ToolbarRandom' => 'Ikväll',

        'UnsavedCollection' => 'Unsaved Collection',
        'ModelsSelect' => 'Välj en samlingstyp',
        'ModelsPersonal' => 'Personliga samlingar',
        'ModelsDefault' => 'Förvalda samlingar',
        'ModelsList' => 'Samlingsdefinition',
        'ModelSettings' => 'Samlingsinställningar',
        'ModelNewType' => 'Ny samlingstyp',
        'ModelName' => 'Namn på samlingstyp:',
		'ModelFields' => 'Fält',
		'ModelOptions'	=> 'Inställningar',
		'ModelFilters'	=> 'Filter',
        'ModelNewField' => 'Nytt fält',
        'ModelFieldInformation' => 'Information',
        'ModelFieldName' => 'Beteckning:',
        'ModelFieldType' => 'Typ:',
        'ModelFieldGroup' => 'Grupp:',
        'ModelFieldValues' => 'Värden',
        'ModelFieldInit' => 'Förvalt:',
        'ModelFieldMin' => 'Minimum:',
        'ModelFieldMax' => 'Maximum:',
        'ModelFieldList' => 'Värdelista:',
        'ModelFieldListLegend' => '<i>Separerat med komma</i>',
        'ModelFieldTypeShortText' => 'Kort text',
        'ModelFieldTypeLongText' => 'Lång text',
        'ModelFieldTypeYesNo' => 'Ja/Nej',
        'ModelFieldTypeNumber' => 'Nummer',
        'ModelFieldTypeDate' => 'Datum',
        'ModelFieldTypeOptions' => 'Fördefinierad värdelista',
        'ModelFieldTypeImage' => 'Bild',
        'ModelFieldTypeSingleList' => 'Enkel lista',
        'ModelFieldTypeFile' => 'Fil',
        'ModelFieldTypeFormatted' => 'Beroende av andra fält',
        'ModelFieldParameters' => 'Parametrar',
        'ModelFieldHasHistory' => 'Använd historik',
        'ModelFieldFlat' => 'Visa på en rad',
        'ModelFieldStep' => 'Öka steg:',
        'ModelFieldFileFormat' => 'Filformat:',
        'ModelFieldFileFile' => 'Enkel fil',
        'ModelFieldFileImage' => 'Bild',
        'ModelFieldFileVideo' => 'Video',
        'ModelFieldFileAudio' => 'Ljud',
        'ModelFieldFileProgram' => 'Program',
        'ModelFieldFileUrl' => 'Länk',
        'ModelOptionsFields' => 'Fält att använda',
        'ModelOptionsFieldsAuto' => 'Automatisk',
        'ModelOptionsFieldsNone' => 'Ingen',
        'ModelOptionsFieldsTitle' => 'Som titel',
        'ModelOptionsFieldsId' => 'Som identifierare',
        'ModelOptionsFieldsCover' => 'Som omslag',
        'ModelOptionsFieldsPlay' => 'För Spelaknapp',
        'ModelCollectionSettings' => 'Samlingsinställningar',
        'ModelCollectionSettingsLending' => 'Artiklar kan bli utlånade',
        'ModelCollectionSettingsTagging' => 'Produkter kan bli märkta',
        'ModelFilterActivated' => 'Bör vara i sökrutan',
        'ModelFilterComparison' => 'Jämförelser',
        'ModelFilterContain' => 'Innehåller',
        'ModelFilterDoesNotContain' => 'Does not contain',
        'ModelFilterRange' => 'Räckvidd',
        'ModelFilterNumeric' => 'Jämförelsen är numerisk',
        'ModelFilterQuick' => 'Skapa ett snabbt filter',
        'ModelTooltipName' => 'Använd ett namn för att återanvända denna modell för många samlingar. Om den är tom, så kommer inställningarna sparas direkt i själva samlingen',
        'ModelTooltipLabel' => 'Fältnamnet såsom den kommer visas',
        'ModelTooltipGroup' => 'Används för att gruppera fält. Artiklar utan värden här kommer att vara i den förinställda gruppen',
        'ModelTooltipHistory' => 'Bör de tidigare angivna värdena sparas i en lista associerad till fältet',
        'ModelTooltipFormat' => 'Detta format används för att avgöra hur filen skall öppnas med Spelaknappen',
        'ModelTooltipLending' => 'Detta kommer att lägga till några fält för att hantera utlåningar',
        'ModelTooltipTagging' => 'Detta kommer lägga till några fält för att hantera märkning',
        'ModelTooltipNumeric' => 'Bör värdena anses som nummer för jämförelse',
        'ModelTooltipQuick' => 'Detta kommer lägga till en undermeny i Filtermenyn',
        
        'ResultsTitle' => 'Välj en artikel',
        'ResultsNextTip' => 'Sök på nästa hemsida',
        'ResultsPreview' => 'Förhandsgranska',
        'ResultsInfo' => 'Du kan lägga till flera produkter till en samling genom att hålla ner Ctrl- eller Skift-tangenten för att markera dem',
        
        'OptionsTitle' => 'Inställningar',
        'OptionsBrowser' => 'Webbläsare',
        'OptionsPlayer' => 'Videospelare',
        'OptionsAudio' => 'Ljudspelare',
        'OptionsImages' => 'Bildkatalog',
        'OptionsUseRelativePaths' => 'Använd relativa sökvägar för bilder',
        'OptionsLayout' => 'Layout',
        'OptionsStatus' => 'Visa statusfält',
        'OptionsWarning' => 'Varning: Ändringar i denna flik kommer ej ta effekt förrän applikationen startas om.',
        'OptionsRemoveConfirm' => 'Fråga efter godkännande innan artikel tas bort',
        'OptionsAutoSave' => 'Spara samling automatiskt',
        'OptionsAutoLoad' => 'Ladda senast valda samling vid uppstart',
        'OptionsSplash' => 'Visa splash screen',
        'OptionsTearoffMenus' => 'Enable tear-off menus',
        'OptionsSpellCheck' => 'Använd stavningskontroll för långa textfält',
        'OptionsImagesTitle' => 'Välj en katalog',
        'OptionsProgramTitle' => 'Välj program att använda',
		'OptionsPlugins' => 'Hemsida att hämta data från',
		'OptionsAskPlugins' => 'Fråga (Alla hemsidor)',
		'OptionsPluginsMulti' => 'Många hemsidor',
		'OptionsPluginsMultiAsk' => 'Fråga (Många hemsidor)',
		'OptionsPluginsList' => 'Ställ in lista',
        'OptionsAskImport' => 'Välj fält som ska importeras',
		'OptionsProxy' => 'Använd en proxy',
		'OptionsCookieJar' => 'Använd denna kak-jarfil',
        'OptionsLang' => 'Språk',
        'OptionsMain' => 'Huvud',
        'OptionsPaths' => 'Sökväg',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Funktioner',
        'OptionsDisplay' => 'Visning',
        'OptionsToolbar' => 'Verktygsfält',
        'OptionsToolbars' => {0 => 'Inget', 1 => 'Litet', 2 => 'Stort', 3 => 'Systeminställningar'},
        'OptionsToolbarPosition' => 'Position',
        'OptionsToolbarPositions' => {0 => 'Topp', 1 => 'Botten', 2 => 'Vänster', 3 => 'Höger'},
        'OptionsExpandersMode' => 'För lång expanderare',
        'OptionsExpandersModes' => {'asis' => 'Gör ingenting', 'cut' => 'Klipp ut', 'wrap' => 'Radbrytning'},
        'OptionsDateFormat' => 'Datumformat',
        'OptionsDateFormatTooltip' => 'Formatet är det som används av strftime(3). Standard är %d/%m/%y',
        'OptionsView' => 'Artikellista',
        'OptionsViews' => {0 => 'Text', 1 => 'Bild', 2 => 'Detaljerat'},
        'OptionsColumns' => 'Kolumner',
        'OptionsMailer' => 'E-post',
        'OptionsSMTP' => 'Server',
        'OptionsFrom' => 'Din e-post',
        'OptionsTransform' => 'Placera artiklar i slutet av titlarna',
        'OptionsArticles' => 'Artiklar (Separerat med komma)',
        'OptionsSearchStop' => 'Tillåt att pågående sökning avbryts',
        'OptionsAlwaysOriginal' => 'Använd huvudtitels som förvald titel om ingen finns',
        'OptionsRestoreAccelerators' => 'Återställ acceleratorer',
        'OptionsHistory' => 'Storlek av histori',
        'OptionsClearHistory' => 'Töm historik',
		'OptionsStyle' => 'Skal',
        'OptionsDontAsk' => 'Fråga inte längre',
        'OptionsPathProgramsGroup' => 'Program',
        'OptionsProgramsSystem' => 'Använd program som är definierade av systemet',
        'OptionsProgramsUser' => 'Använd specificerade program',
        'OptionsProgramsSet' => 'Ställ in program',
        'OptionsPathImagesGroup' => 'Bilder',
        'OptionsInternetDataGroup' => 'Importera data',
        'OptionsInternetSettingsGroup' => 'Inställningar',
        'OptionsDisplayInformationGroup' => 'Informationsvisning',
        'OptionsDisplayArticlesGroup' => 'Artiklar',
        'OptionsImagesDisplayGroup' => 'Visning',
        'OptionsImagesStyleGroup' => 'Stil',
        'OptionsDetailedPreferencesGroup' => 'Inställningar',
        'OptionsFeaturesConveniencesGroup' => 'Bekvämlighet',
        'OptionsPicturesFormat' => 'Prefix att använda för bilder:',
        'OptionsPicturesFormatInternal' => 'gcstar__',
        'OptionsPicturesFormatTitle' => 'Titel eller namn att associera med artikel',
        'OptionsPicturesWorkingDir' => '%WORKING_DIR% eller . kommer att ersättas med samlingskatalogen (använd bara början av sökvägen)',
        'OptionsPicturesFileBase' => '%FILE_BASE% kommer att ersättas med samlingsfilnamnet utan suffix (.gcs)',
        'OptionsPicturesWorkingDirError' => '%WORKING_DIR% kan enbart användas i början av sökvägen för bilder',
        'OptionsPicturesWorkingDirError' => '%WORKING_DIR% kan enbart användas i början av sökvägen för bilder',
        'OptionsConfigureMailers' => 'Konfigurera e-postklienter',

        'ImagesOptionsButton' => 'Inställningar',
        'ImagesOptionsTitle' => 'Inställningar för bildlistan',
        'ImagesOptionsSelectColor' => 'Välj en färg',
        'ImagesOptionsUseOverlays' => 'Använd bildöverdrag',
        'ImagesOptionsBg' => 'Bakgrund',
        'ImagesOptionsBgPicture' => 'Använd en bakgrundsbild',
        'ImagesOptionsFg'=> 'Markering',
        'ImagesOptionsBgTooltip' => 'Ändra bakgrundsfärg',
        'ImagesOptionsFgTooltip'=> 'Ändra markeringsfärg',
        'ImagesOptionsResizeImgList' => 'Automatically change number of columns',
        'ImagesOptionsSizeLabel' => 'Storlek',
        'ImagesOptionsSizeList' => {0 => 'Väldigt liten', 1 => 'Liten', 2 => 'Mellan', 3 => 'Stor', 4 => 'Extra Stor'},
        'ImagesOptionsSizeTooltip' => 'Välj en bildstorlek',
		        
        'DetailedOptionsTitle' => 'Inställningar för detaljerad lista',
        'DetailedOptionsImageSize' => 'Bildstorlek',
        'DetailedOptionsGroupItems' => 'Gruppera artiklar efter',
        'DetailedOptionsSecondarySort' => 'Sortera fält för barn',
		'DetailedOptionsFields' => 'Välj fält att visa',
        'DetailedOptionsGroupedFirst' => 'Gruppera alla artiklar som har barn',
        'DetailedOptionsAddCount' => 'Ange antalet element för kategorier',

        'ExtractButton' => 'Information',
        'ExtractTitle' => 'Filinformation',
        'ExtractImport' => 'Använd värden',

        'FieldsListOpen' => 'Ladda en fältlista från en fil',
        'FieldsListSave' => 'Spara fältlista till en fil',
        'FieldsListError' => 'Dessa fältlistor kan inte användas med denna typ av samling',
        'FieldsListIgnore' => '--- Ignore',

        'ExportTitle' => 'Exportera artikellista',
        'ExportFilter' => 'Exportera enbart visade artiklar',
        'ExportFieldsTitle' => 'Fält som kommer exporteras',
        'ExportFieldsTip' => 'Välj fält som du vill exportera',
        'ExportWithPictures' => 'Kopiera bilder i en underkatalog',
        'ExportSortBy' => 'Sortera på',

        'ImportListTitle' => 'Importa en annan artikellista',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'Fil',
        'ImportExportSave' => 'Var god välj en fil att använda',
        'ImportExportFieldsUnused' => 'Osparade fält',
        'ImportExportFieldsUsed' => 'Använda fält',
        'ImportExportFieldsFill' => 'Lägg till Alla',
        'ImportExportFieldsClear' => 'Ta bort Alla',
        'ImportExportFieldsEmpty' => 'Du måste välja minst ett fält',
        'ImportExportFileEmpty' => 'Du måste specificera ett filnamn',
        'ImportFieldsTitle' => 'Fält som kommer importeras',
        'ImportFieldsTip' => 'Välj fält du vill importera',
        'ImportNewList' => 'Skapa en ny samling',
        'ImportCurrentList' => 'Lägg till aktuell samling',
        'ImportDropError' => 'Det uppstod ett fel med att öppna åtminstone en fil. Föregående lista kommer laddas om.',
        'ImportGenerateId' => 'Generera identifierare för varje artikel',

        'FileOverwrite' => 'Den här filen existerar redan. Vill du skriva över den?',

        #Some default panels
        'PanelCompact' => 'Kompakt',
        'PanelReadOnly' => 'Enbart läsning',
        'PanelForm' => 'Flikar',

        'PanelSearchButton' => 'Hämta Information',
        'PanelSearchTip' => 'Sök webben för information om detta namn',
        'PanelImageTipOpen' => 'Klicka på bilden för att välja en annan.',
        'PanelImageTipView' => 'Klicka på bilden för att visa den i dess riktiga storlek.',
        'PanelImageTipMenu' => ' Högerklicka för ytterligare alternativ.',
        'PanelImageTitle' => 'Välj en bild',
        'PanelImageNoImage' => 'Ingen bild',
        'PanelSelectFileTitle' => 'Välj en fil',
        'PanelRestoreDefault' => 'Återställ förvald',

        'PanelFrom' =>'Från',
        'PanelTo' =>'Till',

        'PanelWeb' => 'Visa Information',
        'PanelWebTip' => 'Visa information på webben om denna artikel',
        'PanelRemoveTip' => 'Ta bort aktuell artikel',

        'PanelDateSelect' => 'Välj',
        'PanelNobody' => 'Ingen',
        'PanelUnknown' => 'Okänd',
        'PanelAdded' => 'Lägg till datum',
        'PanelRating' => 'Betyg',
        'PanelLocation' => 'Lokalisering',

        'PanelLending' => 'Utlåning',
        'PanelBorrower' => 'Låntagare',
        'PanelLendDate' => 'Utlånad sedan',
        'PanelHistory' => 'Utlåningshistorik',
        'PanelReturned' => 'Artikel Returnerad',
        'PanelReturnDate' => 'Returnerad datum',
        'PanelLendedYes' => 'Lånad',
        'PanelLendedNo' => 'Tillgänglig',

        'PanelTags' => 'Etikett',
        'PanelFavourite' => 'Favorit',
        'TagsAssigned' => 'Tilldelad etikett', 

        'PanelUser' => 'User fields',

        'CheckUndef' => 'Både',
        'CheckYes' => 'Ja',
        'CheckNo' => 'Nej',

        'ToolbarAll' => 'Visa Alla',
        'ToolbarAllTooltip' => 'Visa alla artiklar',
        'ToolbarGroupBy' => 'Gruppera på',
        'ToolbarGroupByTooltip' => 'Välj det fält att använda för att gruppera artiklar i listan',
        'ToolbarQuickSearch' => 'Quick search',
        'ToolbarQuickSearchLabel' => 'Search',
        'ToolbarQuickSearchTooltip' => 'Select the field to search in. Enter the search terms and press Enter',
        'ToolbarSeparator' => ' Separator',
        
        'PluginsTitle' => 'Sök en artikel',
        'PluginsQuery' => 'Förfrågan',
        'PluginsFrame' => 'Sök hemsida',
        'PluginsLogo' => 'Logotyp',
        'PluginsName' => 'Namn',
        'PluginsSearchFields' => 'Sök fält',
        'PluginsAuthor' => 'Författare',
        'PluginsLang' => 'Språk',
        'PluginsUseSite' => 'Använd valda hemsidor för framtida sökningar',

        'BorrowersTitle' => 'Konfigurera låntagare',
        'BorrowersList' => 'Låntagare',
        'BorrowersName' => 'Namn',
        'BorrowersEmail' => 'E-post',
        'BorrowersAdd' => 'Lägg till',
        'BorrowersRemove' => 'Ta bort',
        'BorrowersEdit' => 'Redigera',
        'BorrowersTemplate' => 'E-post mall',
        'BorrowersSubject' => 'E-post ämne',
        'BorrowersNotice1' => '%1 kommer att ersättas med låntagarens namn',
        'BorrowersNotice2' => '%2 kommer att ersättas med artikelns titel',
        'BorrowersNotice3' => '%3 kommer att ersättas med låningsdatum',

        'BorrowersImportTitle' => 'Importera låntagarens information',
        'BorrowersImportType' => 'Filformat:',
        'BorrowersImportFile' => 'Fil:',

        'BorrowedTitle' => 'Lånade artiklar',
        'BorrowedDate' => 'Sedan',

        'MailTitle' => 'Skicka e-post',
        'MailFrom' => 'Från: ',
        'MailTo' => 'Till: ',
        'MailSubject' => 'Ämne: ',
        'MailSmtpError' => 'Problem med att ansluta till SMTP servern',
        'MailSendmailError' => 'Problem med att köra sendmail',

        'SearchTooltip' => 'Sök alla artiklar',
        'SearchTitle' => 'Artikelsökning',

        'QueryReplaceField' => 'Fält att ersätta',
        'QueryReplaceOld' => 'Aktuellt värde',
        'QueryReplaceNew' => 'Nytt värde',
        'QueryReplaceLaunch' => 'Ersätt',
        
        'ImportWindowTitle' => 'Välj Fält att Importera',
        'ImportViewPicture' => 'Visa bild',
        'ImportSelectAll' => 'Välj alla',
        'ImportSelectNone' => 'Välj ingen',

        'MultiSiteTitle' => 'Hemsida att använda för sökningar',
        'MultiSiteUnused' => 'Oanvända tillägg',
        'MultiSiteUsed' => 'Tillägg att använda',
        'MultiSiteLang' => 'Fyll lista med Svenska tillägg',
        'MultiSiteEmptyError' => 'Du har en tom hemsidelista',
        'MultiSiteClear' => 'Töm lista',
        
        'DisplayOptionsTitle' => 'Artiklar att visa',
        'DisplayOptionsAll' => 'Välj alla',
        'DisplayOptionsSearch' => 'Sök knapp',

        'GenresTitle' => 'Genre Konvertering',
        'GenresCategoryName' => 'Genre att använda',
        'GenresCategoryMembers' => 'Genre att ersätta',
        'GenresLoad' => 'Ladda en lista',
        'GenresExport' => 'Spara listan till en fil',
        'GenresModify' => 'Redigera konvertering',

        'PropertiesName' => 'Namn på samling',
        'PropertiesLang' => 'Language code',
        'PropertiesOwner' => 'Ägare',
        'PropertiesEmail' => 'E-post',
        'PropertiesDescription' => 'Beskrivning',
        'PropertiesFile' => 'Filinformation',
        'PropertiesFilePath' => 'Full sökväg',
        'PropertiesItemsNumber' => 'Antal artiklar',
        'PropertiesFileSize' => 'Storlek',
        'PropertiesFileSizeSymbols' => ['Bytes', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'],
        'PropertiesCollection' => 'Egenskap för samling',

        'MailProgramsTitle' => 'Program för att skicka e-post',
        'MailProgramsName' => 'Namn',
        'MailProgramsCommand' => 'Kommandorad',
        'MailProgramsRestore' => 'Återställ förvalda',
        'MailProgramsAdd' => 'Lägg till ett program',
        'MailProgramsInstructions' => 'I kommandoraden, så görs några ersättningar:
 %f ersätts med användarens e-postadress.
 %t ersätts med mottagarens adress.
 %s ersätts med ämnet för meddelandet.
 %b ersätts med meddelandets kropp.',

        'BookmarksBookmarks' => 'Bokmärken',
        'BookmarksFolder' => 'Kataloger',
        'BookmarksLabel' => 'Beteckning',
        'BookmarksPath' => 'Sökväg',
        'BookmarksNewFolder' => 'Ny mapp',

        'AdvancedSearchType' => 'Typ av sökning',
        'AdvancedSearchTypeAnd' => 'Artiklarna matchade alla kriterier',
        'AdvancedSearchTypeOr' => 'Artiklarna matchade åtminstone ett kriterium',
        'AdvancedSearchCriteria' => 'Kriterium',
        'AdvancedSearchAnyField' => 'Any field',
        'AdvancedSearchSaveTitle' => 'Save search',
        'AdvancedSearchSaveName' => 'Name',
 
        'BugReportSubject' => 'Felrapport genererad från GCstar',
        'BugReportVersion' => 'Version',
        'BugReportPlatform' => 'Operativsystem',
        'BugReportMessage' => 'Felmeddelande',
        'BugReportInformation' => 'Ytterligare information',
    );
}
1;
