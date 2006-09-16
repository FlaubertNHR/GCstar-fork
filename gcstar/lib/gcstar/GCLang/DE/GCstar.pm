{
    package GCLang::DE;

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

        'LangName' => 'Deutsch',

        'Separator' => ': ',
        
        'Warning' => '<b>Warnung</b>:
        
Informationen, die Sie (durch Plugins) von Webseiten herunterladen, 
sind <b>ausschließlich für den persönlichen Gebrauch </b>.

Jede <b>Weiterverbreitung</b> ist ohne die explizite Erlaubnis 
der Seite <b>verboten</b>.

Der Button unter den Filminformationen verweist Sie auf die 
jeweilige Webseite, von der die Informationen stammen.',

    'AllItemsFiltered' => 'Kein Film erfüllt Ihre Filtereinstellungen.',
        
	'InstallDirInfo' => 'Installiere nach ',
	'InstallMandatory' => 'Erforderliche Komponenten',
	'InstallOptional' => 'Optionale Komponenten',
	'InstallErrorMissing' => 'Fehler : Die folgenden Komponenten müssen installiert sein: ',
	'InstallPrompt' => 'Basisverzeichnis für die Installation [/usr/local]: ',
	'InstallEnd' => 'Ende der Installation',
	'InstallNoError' => 'Keine Fehler',
	'InstallLaunch' => 'Um die Anwendung zu verwenden starten Sie ',
	'InstallDirectory' => 'Basisverzeichnis',
	'InstallTitle' => 'Installation von GCstar',
	'InstallDependencies' => 'Abhängigkeiten',
    'InstallPath' => 'Pfad',
    'InstallOptions' => 'Optionen',
	'InstallSelectDirectory' => 'Wählen Sie ein Basisverzeichnis für die Installation',
	'InstallWithClean' => 'Daten im Installationsverzeichnis löschen',
	'InstallWithMenu' => 'GCstar zum Anwendungsmenü hinzufügen',
    'InstallNoPermission' => 'Fehler: Sie haben keine Rechte um im gewählten Verzeichnis zu schreiben',
	'InstallMissingMandatory' => 'Notwendige Abhängigkeiten fehlen auf ihrem System. Sie müssen diese auf ihrem System ergänzen, um GCstar installieren zu können.',
	'InstallMissingOptional' => 'Einige unten aufgelistete optionale Abhängigkeiten fehlen. GCstar kann installiert werden, aber einige Features werden nicht verfügbar sein.',
	'InstallMissingNone' => 'Es gibt keine fehlenden Abhängigkeiten. Sie können mit der Installation fortfahren.',
	'InstallOK' => 'OK',
	'InstallMissing' => 'Fehlt',
	'InstallMissingFor' => 'Fehlt für',

#Update
    'UpdateUseProxy' => 'Proxy to use (just press enter if none): ',
    'UpdateNoPermission' => 'Write permission denied in this directory: ',
    'UpdateNone' => 'No update have been found',
    'UpdateFileNotFound' => 'File not found',

#Splash
	'SplashInit' => 'Initialisiere',
	'SplashLoad' => 'Lade Filme',
    'SplashDisplay' => 'Displaying Collection',
	'SplashDone' => 'Fertig',

#Import from GCfilms
    'GCfilmsImportQuestion' => 'It seems you were using GCfilms before. What do you want to import from GCfilms to GCstar (it won\'t impact GCfilms if you still want to use it)?',
    'GCfilmsImportOptions' => 'Settings',
    'GCfilmsImportData' => 'Movies list',

#Menus
	'MenuFile' => '_Datei',
		'MenuNewList' => '_Neue Filmliste',
		'MenuHistory' => '_Letzte Filmlisten',
		'MenuLend' => '_Verliehene Filme anzeigen',
		'MenuImport' => '_Importieren',	
		'MenuExport' => '_Exportieren',

	'MenuEdit'  => '_Bearbeiten',
   	    'MenuDuplicate' => 'Film _duplizieren',
		'MenuEditDeleteCurrent' => 'Film _entfernen',
        'MenuEditFields' => '_Change collection fields',
		'MenuEditLockItems' => 'Filmliste _sperren',

	'MenuDisplay' => '_Filter',
		'MenuViewAllItems' => '_Alle Filme anzeigen',
		'MenuNoFilter' => '_Alle',

	'MenuConfiguration' => '_Einstellungen',
		'MenuDisplayOptions' => 'Sichtbare _Felder',
		'MenuBorrowers' => 'Ent_leiher',
        'MenuGenresConversion' => 'Genres _konvertieren',

    'MenuBookmarks' => 'My _Collections',
        'MenuBookmarksAdd' => '_Add current collection',
        'MenuBookmarksEdit' => '_Edit bookmarked collections',

	'MenuHelp' => '_Hilfe',
    	'MenuHelpContent' => '_Hilfe',
		'MenuAbout' => '_Über GCstar',

	'MenuNewWindow' => 'Film in neuem _Fenster zeigen',
        
        'ContextExpandAll' => 'Expand all',
        'ContextCollapseAll' => 'Collapse all',

        'DialogEnterNumber' => 'Please enter value',

        'RemoveConfirm' => 'Wollen Sie diesen Film wirklich entfernen?',
        'DefaultNewItem' => 'New item',
        'NewItemTooltip' => 'Film hinzufügen',
        'NoItemFound' => 'Film nicht gefunden. Möchten Sie auf einer anderen Seite suchen?',
        'OpenList' => 'Bitte wählen Sie eine Filmliste',
        'SaveList' => 'Bitte wählen Sie den Speicherort für die Filmliste',
        'SaveListTooltip' => 'Aktuelle Filmliste speichern',
        'SaveCurrentList' => 'Möchten Sie die aktuelle Filmliste speichern?',
        'SaveUnsavedChanges' => 'There are unsaved changes in your collection. Do you want to save them?',
        'SaveDontSave' => 'Don\'t save',
        'PreferencesTooltip' => 'Ändern der Programmeinstellungen',
        'ViewTooltip' => 'Anzeige der Filmliste ändern',
        'PlayTooltip' => 'Mit dem Film verknüpftes Video abspielen',

        'StatusSave' => 'Saving...',
        'StatusLoad' => 'Loading...',
        'StatusSearch' => 'Suche...',
        'StatusGetInfo' => 'Lade Informationen...',
        'StatusGetImage' => 'Lade Bild...',
                
        'SaveError' => 'Filmliste kann nicht gespeichert werden. Bitte überprüfen Sie die Dateirechte, und ob genügend freier Speicherplatz zur Verfügung steht.',
        'OpenError' => 'Kann die Filmliste nicht öffnen. Bitte überprüfen Sie die Dateirechte.',
        'OpenFormatError' => 'Kann die Filmliste nicht öffnen.',
        'ImageError' => 'Das Verzeichnis zum Speichern der Bilder ist nicht korrekt. Bitte wählen Sie ein anderes.',
        'OptionsCreationError'=> 'Kann die Einstellungsdatei nicht erstellen: ',
        'OptionsOpenError'=> 'Kann die Einstellungen nicht laden: ',
        'OptionsSaveError'=> 'Kann die Einstellungen nicht speichern: ',
        
        'RandomTooltip' => 'Film für heute Abend vorschlagen',
        'RandomError'=> 'Sie haben keine ungesehenen Filme',
        'RandomEnd'=> 'Keine weiteren Filme verfügbar',
        'RandomNextTip'=> 'Nächster Vorschlag',
        'RandomOkTip'=> 'Diesen Film akzeptieren',
        
        'AboutTitle' => 'Über GCstar',
        'AboutDesc' => 'Gtk2 Filmdatenbank',
        'AboutVersion' => 'Version',
        'AboutTeam' => 'Team',
        'AboutWho' => 'Tian : Projektmanager, Programmierer
Adolfo González : Programmierer',
        'AboutLicense' => 'Veröffentlicht unter den Bedingungen der GNU GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Deutsche Übersetzung von Gabriel Meier',
        'AboutDesign' => 'Logo und webdesign von le Spektre',
        
        'ToolbarRandom' => 'Heute Abend',
        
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
        'ModelFieldTypeLongText' => 'Long text',
        'ModelFieldTypeYesNo' => 'Yes/No',
        'ModelFieldTypeNumber' => 'Number',
        'ModelFieldTypeDate' => 'Date',
        'ModelFieldTypeOptions' => 'Pre-defined values list',
        'ModelFieldTypeImage' => 'Image',
        'ModelFieldTypeSingleList' => 'Simple list',
        'ModelFieldTypeFile' => 'File',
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

        'ResultsTitle' => 'Wählen Sie einen Film',
        'ResultsNextTip' => 'Auf der nächsten Seite suchen',
        
        'OptionsTitle' => 'Einstellungen',
        'OptionsBrowser' => 'Web-Browser',
        'OptionsPlayer' => 'Video-Player',
        'OptionsAudio' => 'Audio-player',
        'OptionsImages' => 'Verzeichnis für Bilder',
        'OptionsUseRelativePaths' => 'Relative Pfade für Bilder verwenden',
        'OptionsLayout' => 'Layout',
        'OptionsStatus' => 'Statusleiste am unteren Fensterrand anzeigen',
        'OptionsWarning' => 'Warnung: Die Einstellungen in diesem Panel werden erst nach dem Neustart der Anwendung wirksam!',
        'OptionsRemoveConfirm' => 'Löschen von Filmen bestätigen lassen',
        'OptionsAutoSave' => 'Filmliste automatisch speichern',
        'OptionsAutoLoad' => 'Load previous collection on startup',
        'OptionsSplash' => 'Splash-Screen anzeigen',
        'OptionsImagesTitle' => 'Wählen Sie ein Verzeichnis',
        'OptionsProgramTitle' => 'Wählen Sie die gewünschte Anwendung',
		'OptionsPlugins' => 'Seite zum Bezug von Informationen',
		'OptionsAskPlugins' => 'Fragen (Alle Seiten)',
		'OptionsPluginsMulti' => 'Mehrere...',
		'OptionsPluginsMultiAsk' => 'Fragen (Mehrere...)',
		'OptionsPluginsList' => 'Liste bearbeiten',
        'OptionsAskImport' => 'Zu importierende Felder wählen',
		'OptionsProxy' => 'Proxy verwenden',
        'OptionsLang' => 'Sprache',
        'OptionsMain' => 'Allgemein',
        'OptionsPaths' => 'Pfade',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Features',
        'OptionsDisplay' => 'Anzeige',
        'OptionsToolbar' => 'Toolbar',
        'OptionsToolbars' => {0 => 'Keine', 1 => 'Klein', 2 => 'Gross'},
        'OptionsToolbarPosition' => 'Position',
        'OptionsToolbarPositions' => {0 => 'Oben', 1 => 'Unten', 2 => 'Links', 3 => 'Rechts'},
        'OptionsView' => 'Listenansicht',
        'OptionsViews' => {0 => 'Text', 1 => 'Bilder', 2 => 'Detailliert'},
        'OptionsColumns' => 'Spalten',
        'OptionsMailer' => 'E-Mail-Versand per',
        'OptionsSMTP' => 'Server',
        'OptionsFrom' => 'E-Mail-Adresse des Absenders',
        'OptionsTransform' => 'Artikel ans Ende des Titels stellen',
        'OptionsArticles' => 'Artikel (getrennt durch Kommata)',
        'OptionsSearchStop' => 'Suche kann abgebrochen werden',
        'OptionsAlwaysOriginal' => 'Titel statt Originaltitel verwenden, wenn dieser nicht vorhanden ist',
        'OptionsHistory' => 'Größe des Verlaufs',
        'OptionsClearHistory' => 'Verlauf löschen',
		'OptionsStyle' => 'Skin',
        'OptionsDontAsk' => 'Nicht mehr fragen',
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
        'OptionsPicturesFormat' => 'Prefix to use for pictures:',
        'OptionsPicturesFormatInternal' => 'gcstar__',
        'OptionsPicturesFormatTitle' => 'Title or name of the associated item',
        'OptionsConfigureMailers' => 'Configure mailing programs',

        'ImagesOptionsButton' => 'Einstellungen',
        'ImagesOptionsTitle' => 'Einstellungen für die Bilderliste',
        'ImagesOptionsSelectColor' => 'Farbe wählen',
        'ImagesOptionsBg' => 'Hintergrund',
        'ImagesOptionsBgPicture' => 'Hintergrundbild verwenden',
        'ImagesOptionsFg'=> 'Auswahl',
        'ImagesOptionsBgTooltip' => 'Hintergrundfarbe ändern',
        'ImagesOptionsFgTooltip'=> 'Farbe für die Auswahl einstellen',
        'ImagesOptionsSizeLabel' => 'Größe',
        'ImagesOptionsSizeList' => {0 => 'Sehr klein', 1 => 'Klein', 2 => 'Mittel', 3 => 'Groß', 4 => 'Sehr Groß'},
        'ImagesOptionsSizeTooltip' => 'Bildgröße auswählen',
		        
        'DetailedOptionsTitle' => 'Einstellungen für die detaillierte Liste',
        'DetailedOptionsImageSize' => 'Bildgröße',
        'DetailedOptionsGroupItems' => 'Group items by',
		'DetailedOptionsFields' => 'Anzuzeigende Felder wählen',
		'DetailedOptionsMasterOption' => 'Group master is',
		'DetailedOptionsMasterGenerated' => 'Auto generated',
		'DetailedOptionsMasterOrdered' => 'Determined by',

        'ExtractButton' => 'Information',
        'ExtractTitle' => 'Dateiinformationen',
        'ExtractSize' => 'Größe',
        'ExtractLength' => 'Laufzeit (minuten)',
        'ExtractType' => 'Videoformat',
        'ExtractAudioEncoding' => 'Audioformat',
        'ExtractImport' => 'Werte verwenden',

        'FieldsListOpen' => 'Load a fields list from a file',
        'FieldsListSave' => 'Save fields list to a file',
        'FieldsListError' => 'This fields list cannot be used with this kind of collection',

        'ExportTitle' => 'Filmliste exportieren',
        'ExportFilter' => 'Nur angezeigte Filme exportieren',
        'ExportFieldsTitle' => 'Zu exportierende Felder',
        'ExportFieldsTip' => 'Wählen Sie die zu exportierenden Felder',
        'ExportWithPictures' => 'Bilder in ein Unterverzeichnis kopieren',

        'ImportListTitle' => 'Eine weitere Filmliste importieren',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'Datei',
        'ImportExportSave' => 'Bitte wählen Sie die zu verwendende Datei',
        'ImportExportFieldsUnused' => 'Freie Felder',
        'ImportExportFieldsUsed' => 'Verwendete Felder',
        'ImportExportFieldsFill' => 'Alle hinzufügen',
        'ImportExportFieldsClear' => 'Alle entfernen',
        'ImportExportFieldsEmpty' => 'Sie müssen mindestens ein Feld wählen',
        'ImportExportFileEmpty' => 'Sie müssen einen Dateinamen angeben',
        'ImportFieldsTitle' => 'Zu importierende Felder',
        'ImportFieldsTip' => 'Wählen Sie die zu importierenden Felder',
        'ImportNewList' => 'Eine Neue Filmliste erstellen',
        'ImportCurrentList' => 'Zur aktuellen Filmliste hinzufügen',
        'ImportDropError' => 'There was an error opening at least one file. Previous list will be reloaded.',

        'FileOverwrite' => 'Diese Datei existiert bereits. Möchten Sie sie überschreiben?',

        'PanelCompact' => 'Compact',
        'PanelReadOnly' => 'Read Only',
        'PanelForm' => 'Tabs',

        'PanelSearchButton' => 'Internetsuche',
        'PanelSearchTip' => 'Im Internet nach Informationen zu diesem Titel suchen',
        'PanelImageTipOpen' => 'Klicken, um das Bild zu ändern.',
        'PanelImageTipView' => 'Click on the picture to view it in real size.',
        'PanelImageTipMenu' => ' Rechtsklick für weitere Optionen.',
        'PanelImageTitle' => 'Wählen Sie ein Bild',
        'PanelSelectFileTitle' => 'Datei auswählen',

        'PanelFrom' =>'From',
        'PanelTo' =>'To',

        'PanelWeb' => 'Zeige Informationen',
        'PanelWebTip' => 'Zeige Informationen über diesen Film im Internet',
        'PanelRemoveTip' => 'Diesen Film entfernen',

        'PanelDateSelect' => 'Wählen Sie ein Datum',
        'PanelNobody' => 'Niemand',
        'PanelUnknown' => 'Unbekannt',

        'PanelLending' => 'Verleih',
        'PanelBorrower'=> 'Entleiher',
        'PanelLendDate'=> 'verliehen am',
        'PanelHistory'=> 'Verlauf',
        'PanelReturned' => 'Film zurückgegeben',
        'PanelReturnDate' => 'Rückgabedatum',
        'PanelLendedYes' => 'Verliehen',
        'PanelLendedNo' => 'Verfügbar',

        'CheckUndef' => 'Egal',
        'CheckYes' => 'Ja',
        'CheckNo' => 'Nein',

        'ToolbarAll' => 'Zeige alle',
        'ToolbarAllTooltip' => 'Alle Filme anzeigen',
        'ToolbarGroupBy' => 'Group by',
        'ToolbarGroupByTooltip' => 'Select the field to use to group items in list',
        
        'PluginsTitle' => 'Nach einem Film suchen',
        'PluginsFrame' => 'Eine Website durchsuchen',
        'PluginsLogo' => 'Logo',
        'PluginsName' => 'Name',
        'PluginsAuthor' => 'Autor',
        'PluginsLang' => 'Sprache',
        'PluginsUseSite' => 'Gewählte Seite für zukünftige Suchen verwenden',

        'BorrowersTitle' => 'Entleiher bearbeiten',
		'BorrowersList' => 'Entleiher',
        'BorrowersName' => 'Name',
        'BorrowersEmail' => 'E-Mail',
        'BorrowersAdd' => 'Hinzufügen',
        'BorrowersRemove' => 'Entfernen',
        'BorrowersEdit' => 'Bearbeiten',
        'BorrowersTemplate' => 'E-Mail Vorlage',
        'BorrowersSubject' => 'E-Mail Betreff',
        'BorrowersNotice1' => '%1 wird durch den Namen des Entleihers ersetzt',
        'BorrowersNotice2' => '%2 wird durch den Filmtitel ersetzt',
        'BorrowersNotice3' => '%3 wird durch das Entleihdatum ersetzt',

        'BorrowersImportTitle' => 'Import borrowers information',
        'BorrowersImportType' => 'File format:',
        'BorrowersImportFile' => 'File:',

        'BorrowedTitle' => 'Verliehene Filme',
        'BorrowedDate' => 'Seit',

        'MailTitle' => 'E-Mail senden',
        'MailFrom' => 'Von: ',
        'MailTo' => 'An: ',
        'MailSubject' => 'Betreff: ',
        'MailSmtpError' => 'Problem beim Verbinden zum SMTP-Server',
        'MailSendmailError' => 'Problem beim Starten von Sendmail',

        'SearchTooltip' => 'Alle Filme durchsuchen',
        'SearchTitle' => 'Filmsuche',

        'QueryReplaceField' => 'Field to replace',
        'QueryReplaceOld' => 'Bisheriger Name',
        'QueryReplaceNew' => 'Neuer Name',
        'QueryReplaceLaunch' => 'Replace',
        
        'ImportWindowTitle' => 'Wählen Sie die zu importierenden Felder',
        'ImportViewPicture' => 'Bild ansehen',
        'ImportSelectAll' => 'Alles auswählen',
        'ImportSelectNone' => 'Nichts auswählen',

        'MultiSiteTitle' => 'Seite für Internetrecherche',
        'MultiSiteUnused' => 'Nicht verwendete Plugins',
        'MultiSiteUsed' => 'Zu verwendende Plugins',
        'MultiSiteLang' => 'Deutsche Plugins verwenden',
        'MultiSiteEmptyError' => 'Die Liste der zu verwendenden Plugins ist leer!',
        'MultiSiteClear' => 'Liste löschen',

        'DisplayOptionsTitle' => 'Anzuzeigende Felder',
        'DisplayOptionsAll' => 'Alle auswählen',
        'DisplayOptionsSearch' => 'Suchbutton',

        'GenresTitle' => 'Genre konvertieren',
        'GenresCategoryName' => 'Verwendete Genres',
        'GenresCategoryMembers' => 'Zu ersetzende Genres',
        'GenresLoad' => 'Lade eine Liste',
        'GenresExport' => 'Liste in Datei speichern',
        'GenresModify' => 'Genre bearbeiten',

        'PropertiesName' => 'Collection name',
        'PropertiesOwner' => 'Owner',
        'PropertiesEmail' => 'Email',
        'PropertiesDescription' => 'Description',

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
    );
}
1;
