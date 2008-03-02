{
    package GCLang::DE;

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

        'LangName' => 'Deutsch',

        'Separator' => ': ',
        
        'Warning' => '<b>Warnung</b>:
        
Informationen, die Sie (durch Plugins) von Webseiten herunterladen, 
sind <b>ausschließlich für den persönlichen Gebrauch bestimmt.</b>.

Jede <b>Weitergabe</b> ist ohne die explizite Erlaubnis der
Seitenbetreiber <b>verboten</b>.

Der Button unter den Elementen verweist Sie auf die jeweilige
Webseite, von der die Informationen stammen.',

    'AllItemsFiltered' => 'Kein Element erfüllt Ihre Filtereinstellungen.',
        
	'InstallDirInfo' => 'Installiere nach ',
	'InstallMandatory' => 'Erforderliche Komponenten',
	'InstallOptional' => 'Optionale Komponenten',
	'InstallErrorMissing' => 'Fehler : Die folgenden Komponenten müssen installiert sein: ',
	'InstallPrompt' => 'Basisverzeichnis für die Installation [/usr/local]: ',
	'InstallEnd' => 'Installation beendet',
	'InstallNoError' => 'Keine Fehler',
	'InstallLaunch' => 'Um die Anwendung zu verwenden starten Sie ',
	'InstallDirectory' => 'Installationsverzeichnis',
	'InstallTitle' => 'Installation von GCstar',
	'InstallDependencies' => 'Abhängigkeiten',
    'InstallPath' => 'Pfad',
    'InstallOptions' => 'Optionen',
	'InstallSelectDirectory' => 'Wählen Sie ein Basisverzeichnis für die Installation',
	'InstallWithClean' => 'Daten im Installationsverzeichnis löschen',
	'InstallWithMenu' => 'GCstar zum Anwendungsmenü hinzufügen',
    'InstallNoPermission' => 'Fehler: Sie haben keine Schreibrechte im gewählten Verzeichnis',
	'InstallMissingMandatory' => 'Abhängigkeiten können auf Ihrem System nicht gelöst werden. Sie müssen diese ergänzen, um GCstar installieren zu können.',
	'InstallMissingOptional' => 'Einige unten aufgelistete optionale Abhängigkeiten können nicht gelöst werden. GCstar kann installiert werden, aber einige Eigenschaften werden nicht verfügbar sein.',
	'InstallMissingNone' => 'Es gibt keine ungelösten Abhängigkeiten. Sie können mit der Installation fortfahren.',
	'InstallOK' => 'OK',
	'InstallMissing' => 'Fehlt',
	'InstallMissingFor' => 'Fehlt für',
    'InstallCleanDirectory' => 'Entferne GCstar\'s Dateien im Verzeichnis: ',
    'InstallCopyDirectory' => 'Kopiere Dateien in Verzeichnis: ',
    'InstallCopyDesktop' => 'Kopiere Desktop Datei nach: ',

#Update
    'UpdateUseProxy' => 'Proxy (drücken Sie Enter für keinen): ',
    'UpdateNoPermission' => 'Keine Schreibrechte im Verzeichnis: ',
    'UpdateNone' => 'Keine Updates gefunden',
    'UpdateFileNotFound' => 'Datei nicht gefunden',

#Splash
	'SplashInit' => 'Initialisiere',
	'SplashLoad' => 'Lade Sammlung',
    'SplashDisplay' => 'Sammlung anzeigen',
    'SplashSort' => 'Sammlung sortieren',
	'SplashDone' => 'Fertig',

#Import from GCfilms
    'GCfilmsImportQuestion' => 'Sie scheinen bereits GCfilms benutzt zu haben. Was möchten Sie von GCfilms nach GCstar importieren (die Daten von GCfilms bleiben erhalten)?',
    'GCfilmsImportOptions' => 'Einstellungen',
    'GCfilmsImportData' => 'Filmliste',

#Menus
	'MenuFile' => '_Datei',
		'MenuNewList' => '_Neue Liste',
		'MenuHistory' => '_Letzte Sammlung',
		'MenuLend' => '_Verliehenes anzeigen',
		'MenuImport' => '_Importieren',	
		'MenuExport' => '_Exportieren',

	'MenuEdit'  => '_Bearbeiten',
   	    'MenuDuplicate' => 'Element _duplizieren',
		'MenuEditDeleteCurrent' => 'Element _entfernen',
        'MenuEditFields' => 'Felder _bearbeiten',
		'MenuEditLockItems' => 'Liste _sperren',

	'MenuDisplay' => '_Filter',
        'MenuSavedSearches' => 'Saved searches',
            'MenuSavedSearchesEdit' => 'Modify saved searches',
        'MenuAdvancedSearch' => 'Erweiterte Suche',
		'MenuViewAllItems' => '_Alle Elemente anzeigen',
		'MenuNoFilter' => '_Alle',

	'MenuConfiguration' => '_Einstellungen',
		'MenuDisplayOptions' => 'Sichtbare _Felder',
		'MenuBorrowers' => 'Ent_leiher',
		'MenuToolbarConfiguration' => '_Toolbar controls',
        'MenuGenresConversion' => 'Genres _konvertieren',

    'MenuBookmarks' => 'Meine _Sammlung',
        'MenuBookmarksAdd' => 'aktuelle Sammlung _hinzufügen',
        'MenuBookmarksEdit' => 'Sammlung _bearbeiten',

	'MenuHelp' => '_Hilfe',
    	'MenuHelpContent' => '_Hilfe',
        'MenuAllPlugins' => 'Zeige _Plugins',
        'MenuBugReport' => '_Programmfehler melden',
		'MenuAbout' => '_Über GCstar',

	'MenuNewWindow' => 'Elemente in neuem _Fenster zeigen',
        
        'ContextExpandAll' => 'alle ausklappen',
        'ContextCollapseAll' => 'alle zusammenklappen',

        'DialogEnterNumber' => 'Bitte geben Sie einen Wert ein',

        'RemoveConfirm' => 'Wollen Sie dieses Element wirklich entfernen?',
        'DefaultNewItem' => 'Neues Element',
        'NewItemTooltip' => 'Element hinzufügen',
        'NoItemFound' => 'Element nicht gefunden. Möchten Sie auf einer anderen Seite suchen?',
        'OpenList' => 'Bitte wählen Sie eine Liste',
        'SaveList' => 'Bitte wählen Sie den Speicherort für die Liste',
        'SaveListTooltip' => 'Aktuelle Liste speichern',
        'SaveCurrentList' => 'Möchten Sie die aktuelle Liste speichern?',
        'SaveUnsavedChanges' => 'Es gibt ungespeicherte Änderungen in Ihrere Sammlung. Wollen Sie diese speichern?',
        'SaveDontSave' => 'Nicht speichern',
        'PreferencesTooltip' => 'Ändern der Programmeinstellungen',
        'ViewTooltip' => 'Anzeige der Liste ändern',
        'PlayTooltip' => 'Mit dem Film verknüpftes Video abspielen',

        'StatusSave' => 'Speichere...',
        'StatusLoad' => 'Lade...',
        'StatusSearch' => 'Suche...',
        'StatusGetInfo' => 'Lade Informationen...',
        'StatusGetImage' => 'Lade Bild...',
                
        'SaveError' => 'Die Liste kann nicht gespeichert werden. Bitte überprüfen Sie die Dateirechte, und ob genügend freier Speicherplatz zur Verfügung steht.',
        'OpenError' => 'Kann die Liste nicht öffnen. Bitte überprüfen Sie die Dateirechte.',
        'OpenFormatError' => 'Kann die Liste nicht öffnen.',
        'OpenVersionWarning' => 'Collection was created with a more recent version of GCstar. If you save it, you may loose some data.',
        'OpenVersionQuestion' => 'Do you still want to continue?',
        'ImageError' => 'Das Verzeichnis zum Speichern der Bilder ist nicht korrekt. Bitte wählen Sie ein anderes.',
        'OptionsCreationError'=> 'Kann die Einstellungsdatei nicht erstellen: ',
        'OptionsOpenError'=> 'Kann die Einstellungen nicht laden: ',
        'OptionsSaveError'=> 'Kann die Einstellungen nicht speichern: ',
        'ErrorModelNotFound' => 'Model not found: ',
        'ErrorModelUserDir' => 'User defined models are in: ',
        
        'RandomTooltip' => 'Film für heute Abend vorschlagen',
        'RandomError'=> 'Sie haben keine ungesehenen Filme',
        'RandomEnd'=> 'Keine weiteren Filme verfügbar',
        'RandomNextTip'=> 'Nächster Vorschlag',
        'RandomOkTip'=> 'Diesen Film akzeptieren',
        
        'AboutTitle' => 'Über GCstar',
        'AboutDesc' => 'Gtk2 Sammlungs Manager',
        'AboutVersion' => 'Version',
        'AboutTeam' => 'Team',
        'AboutWho' => 'Christian Jodar (Tian) : Projektmanager, Programmierer
Adolfo González : Programmierer
Nyall Dawson (Zombiepig) : Programmierer',
        'AboutLicense' => 'Veröffentlicht unter den Bedingungen der GNU GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Deutsche Übersetzung von Gabriel Meier und FrenkX',
        'AboutDesign' => 'Logo und Webdesign von le Spektre',
        
        'ToolbarRandom' => 'Heute Abend',
        
        'UnsavedCollection' => 'Unsaved Collection',
        'ModelsSelect' => 'Wählen Sie den Typ der Sammlung',
        'ModelsPersonal' => 'Eigene Modelle',
        'ModelsDefault' => 'Vorgegebene Modelle',
        'ModelsList' => 'Definitionen von Sammlungen',
        'ModelSettings' => 'Einstellungen von Sammlungen',
        'ModelNewType' => 'Neuer Sammlungstyp',
        'ModelName' => 'Name des Sammlungstypes:',
		'ModelFields' => 'Felder',
		'ModelOptions'	=> 'Optionen',
		'ModelFilters'	=> 'Filter',
        'ModelNewField' => 'Neues Feld',
        'ModelFieldInformation' => 'Information',
        'ModelFieldName' => 'Beschriftung:',
        'ModelFieldType' => 'Typ:',
        'ModelFieldGroup' => 'Gruppe:',
        'ModelFieldValues' => 'Werte',
        'ModelFieldInit' => 'Vorgaben:',
        'ModelFieldMin' => 'Minimum:',
        'ModelFieldMax' => 'Maximum:',
        'ModelFieldList' => 'Wertliste:',
        'ModelFieldListLegend' => '<i>Kommasepariert</i>',
        'ModelFieldTypeShortText' => 'Kurzer Text',
        'ModelFieldTypeLongText' => 'Langer Text',
        'ModelFieldTypeYesNo' => 'Ja/Nein',
        'ModelFieldTypeNumber' => 'Zahl',
        'ModelFieldTypeDate' => 'Datum',
        'ModelFieldTypeOptions' => 'Vordefinierte Auswahlliste',
        'ModelFieldTypeImage' => 'Bild',
        'ModelFieldTypeSingleList' => 'Einfache List',
        'ModelFieldTypeFile' => 'Datei',
        'ModelFieldTypeFormatted' => 'von anderen Feldern abhängig',
        'ModelFieldParameters' => 'Parameter',
        'ModelFieldHasHistory' => 'Benutze History',
        'ModelFieldFlat' => 'Auf einer Zeile anzeigen',
        'ModelFieldStep' => 'Schrittweite:',
        'ModelFieldFileFormat' => 'Dateiformat:',
        'ModelFieldFileFile' => 'Einfache Datei',
        'ModelFieldFileImage' => 'Bild',
        'ModelFieldFileVideo' => 'Video',
        'ModelFieldFileAudio' => 'Audio',
        'ModelFieldFileProgram' => 'Programm',
        'ModelFieldFileUrl' => 'URL',
        'ModelOptionsFields' => 'zu benutzende Felder',
        'ModelOptionsFieldsAuto' => 'Automatisch',
        'ModelOptionsFieldsNone' => 'Keine',
        'ModelOptionsFieldsTitle' => 'Als Titel',
        'ModelOptionsFieldsId' => 'Als Identifikator',
        'ModelOptionsFieldsCover' => 'Als Cover',
        'ModelOptionsFieldsPlay' => 'Für Abspielen Knopf',
        'ModelCollectionSettings' => 'Sammlungseinstellungen',
        'ModelCollectionSettingsLending' => 'Elemente können verborgt werden',
        'ModelCollectionSettingsTagging' => 'Elemente können getaggt werden',
        'ModelFilterActivated' => 'Soll in Suchfeld sein',
        'ModelFilterComparison' => 'Vergleich',
        'ModelFilterContain' => 'Beinhaltet',
        'ModelFilterDoesNotContain' => 'Does not contain',
        'ModelFilterRange' => 'Bereich',
        'ModelFilterNumeric' => 'numerischer Vergleich',
		'ModelFilterQuick' => 'Schnellen Filter erstellen',
        'ModelTooltipName' => 'Benutzen Sie einen Namen, der in vielen Sammlungen verwendet werden kann. Wenn Sie nichts angeben, werden die Einstellungen direkt in der Sammlung gespeichert',
        'ModelTooltipLabel' => 'Der Feldname, so wie er angezeigt wird',
        'ModelTooltipGroup' => 'Kann zum gruppieren verwendet werden. Elemente ohne Gruppenangabe werden in einer vorgegebenen Gruppe zusammengefasst',
        'ModelTooltipHistory' => 'Alle hier eingegebenen Werte werden in einer Liste gespeichert und können darüber auch wieder ausgewählt werden',
        'ModelTooltipFormat' => 'Das Format wird benutzt, um eine geeignete Anwendung mit dem "Öffnen"-Knopf zu verbinden',
        'ModelTooltipLending' => 'Fügt Felder zur Verwaltung der Ausleihe hinzu',
        'ModelTooltipTagging' => 'Fügt Felder zur Verwaltung von Tags hinzu',
        'ModelTooltipNumeric' => 'In Vergleichsoperationen wird der Wert als Zahl interpretiert',
        'ModelTooltipQuick' => 'Fügt ein Untermenü zu "Filter" hinzu',

        'ResultsTitle' => 'Wählen Sie einen Eintrag',
        'ResultsNextTip' => 'Auf der nächsten Seite suchen',
        'ResultsPreview' => 'Vorschau',
        'ResultsInfo' => 'Es können mehrere Elemente durch Auswahl bei gedrückter STRG oder UMSCHALT Taste zu der Sammlung hinzugefügt werden.',
        
        'OptionsTitle' => 'Einstellungen',
        'OptionsBrowser' => 'Web-Browser',
        'OptionsPlayer' => 'Videoabspielprogramm',
        'OptionsAudio' => 'Musikabspielprogramm',
        'OptionsImages' => 'Verzeichnis für Bilder',
        'OptionsUseRelativePaths' => 'Relative Pfade für Bilder verwenden',
        'OptionsLayout' => 'Layout',
        'OptionsStatus' => 'Statusleiste am unteren Fensterrand anzeigen',
        'OptionsWarning' => 'Warnung: Die Einstellungen in diesem Panel werden erst nach dem Neustart der Anwendung wirksam!',
        'OptionsRemoveConfirm' => 'Löschen von Elementen bestätigen lassen',
        'OptionsAutoSave' => 'Sammlung automatisch speichern',
        'OptionsAutoLoad' => 'Vorhergehende Sammlung beim Programmstart laden',
        'OptionsSplash' => 'Splash-Screen anzeigen',
        'OptionsTearoffMenus' => 'Enable tear-off menus',
        'OptionsSpellCheck' => 'Rechtschreibprüfung für lange Textfelder verwenden',
        'OptionsImagesTitle' => 'Wählen Sie ein Verzeichnis',
        'OptionsProgramTitle' => 'Wählen Sie die gewünschte Anwendung',
		'OptionsPlugins' => 'Seite zum Bezug von Informationen',
		'OptionsAskPlugins' => 'Fragen (Alle Seiten)',
		'OptionsPluginsMulti' => 'Mehrere...',
		'OptionsPluginsMultiAsk' => 'Fragen (Mehrere...)',
		'OptionsPluginsList' => 'Sammlung bearbeiten',
        'OptionsAskImport' => 'Zu importierende Felder wählen',
		'OptionsProxy' => 'Proxy verwenden',
		'OptionsCookieJar' => 'Nutze diese jar-Datei für Cookies',
        'OptionsLang' => 'Sprache',
        'OptionsMain' => 'Allgemein',
        'OptionsPaths' => 'Pfade',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Eigenschaften',
        'OptionsDisplay' => 'Anzeige',
        'OptionsToolbar' => 'Werkzeugleiste',
        'OptionsToolbars' => {0 => 'Keine', 1 => 'Klein', 2 => 'Groß', 3 => 'Systemeinstellung'},
        'OptionsToolbarPosition' => 'Position',
        'OptionsToolbarPositions' => {0 => 'Oben', 1 => 'Unten', 2 => 'Links', 3 => 'Rechts'},
        'OptionsExpandersMode' => 'ausklappbare Zeile zu lang',
        'OptionsExpandersModes' => {'asis' => 'Tue nichts', 'cut' => 'Abschneiden', 'wrap' => 'Zeilenumbruch'},
        'OptionsDateFormat' => 'Datumsformat',
        'OptionsDateFormatTooltip' => 'Das Format entspricht dem bei der Funktion strftime(3) genutzten. Voreinstellung ist %d/%m/%Y',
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
        'OptionsRestoreAccelerators' => 'Restore accelerators',
        'OptionsHistory' => 'Größe des Verlaufs',
        'OptionsClearHistory' => 'Verlauf löschen',
		'OptionsStyle' => 'Skin',
        'OptionsDontAsk' => 'Nicht mehr fragen',
        'OptionsPathProgramsGroup' => 'Anwendungsprogramme',
        'OptionsProgramsSystem' => 'Nutze systemweite Einstellungen',
        'OptionsProgramsUser' => 'Nutze hier angegebene Programme',
        'OptionsProgramsSet' => 'Setze Programme',
        'OptionsPathImagesGroup' => 'Bilder',
        'OptionsInternetDataGroup' => 'Datenimport',
        'OptionsInternetSettingsGroup' => 'Einstellungen',
        'OptionsDisplayInformationGroup' => 'Informationsanzeige',
        'OptionsDisplayArticlesGroup' => 'Artikel',
        'OptionsImagesDisplayGroup' => 'Anzeige',
        'OptionsImagesStyleGroup' => 'Style',
        'OptionsDetailedPreferencesGroup' => 'Einstellungen',
        'OptionsFeaturesConveniencesGroup' => 'Annehmlichkeiten',
        'OptionsPicturesFormat' => 'Prefix für Bilddateien:',
        'OptionsPicturesFormatInternal' => 'gcstar__',
        'OptionsPicturesFormatTitle' => 'Titel oder Name für das verbundene Element',
        'OptionsPicturesWorkingDir' => '%WORKING_DIR% oder . wird durch das Verzeichnis der Sammlung ersetzt (nur am Anfang der Pfadangabe nutzen!)',
        'OptionsPicturesFileBase' => '%FILE_BASE% wird durch den Dateinamen der Sammlung ohne Erweiterung (.gcs) ersetzt',
        'OptionsPicturesWorkingDirError' => '%WORKING_DIR% kann nur am Anfang der Pfadangabe für die Bilder genutzt werden',
        'OptionsConfigureMailers' => 'Email Programmeinstellung',

        'ImagesOptionsButton' => 'Einstellungen',
        'ImagesOptionsTitle' => 'Einstellungen für die Bilderliste',
        'ImagesOptionsSelectColor' => 'Farbe wählen',
        'ImagesOptionsUseOverlays' => '3D-Rahmen um Bild',
        'ImagesOptionsBg' => 'Hintergrund',
        'ImagesOptionsBgPicture' => 'Hintergrundbild verwenden',
        'ImagesOptionsFg'=> 'Auswahl',
        'ImagesOptionsBgTooltip' => 'Hintergrundfarbe ändern',
        'ImagesOptionsFgTooltip'=> 'Farbe für die Auswahl einstellen',
        'ImagesOptionsResizeImgList' => 'Automatically change number of columns',
        'ImagesOptionsSizeLabel' => 'Größe',
        'ImagesOptionsSizeList' => {0 => 'Sehr klein', 1 => 'Klein', 2 => 'Mittel', 3 => 'Groß', 4 => 'Sehr Groß'},
        'ImagesOptionsSizeTooltip' => 'Bildgröße auswählen',
		        
        'DetailedOptionsTitle' => 'Einstellungen für die detaillierte Sammlung',
        'DetailedOptionsImageSize' => 'Bildgröße',
        'DetailedOptionsGroupItems' => 'Gruppiere Elemente nach',
        'DetailedOptionsSecondarySort' => 'Sortiere gruppierte Felder nach',
		'DetailedOptionsFields' => 'Anzuzeigende Felder wählen',
        'DetailedOptionsGroupedFirst' => 'leere Elemente zusammenhalten',
        'DetailedOptionsAddCount' => 'Anzahl der enthaltenen Elemente anzeigen',

        'ExtractButton' => 'Information',
        'ExtractTitle' => 'Dateiinformationen',
        'ExtractImport' => 'Werte verwenden',

        'FieldsListOpen' => 'Lade Liste von Feldern aus Datei',
        'FieldsListSave' => 'Speichere Liste von Feldern in Datei',
        'FieldsListError' => 'Diese Liste von Feldern kann nicht für diese Sammlung benutzt werden',
        'FieldsListIgnore' => '--- Ignoriere',

        'ExportTitle' => 'Sammlung exportieren',
        'ExportFilter' => 'Nur angezeigte Elemente exportieren',
        'ExportFieldsTitle' => 'Zu exportierende Felder',
        'ExportFieldsTip' => 'Wählen Sie die zu exportierenden Felder',
        'ExportWithPictures' => 'Bilder in ein Unterverzeichnis kopieren',
        'ExportSortBy' => 'Sortierung nach',

        'ImportListTitle' => 'Eine weitere Sammlung importieren',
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
        'ImportNewList' => 'Eine Neue Sammlung erstellen',
        'ImportCurrentList' => 'Zur aktuellen Sammlung hinzufügen',
        'ImportDropError' => 'Es gab mindestens einen Fehler beim Öffnen der Dateien. Vorherige Liste wird wiederhergestellt.',
        'ImportGenerateId' => 'ID für jedes Element erzeugen',

        'FileOverwrite' => 'Diese Datei existiert bereits. Möchten Sie sie überschreiben?',

        'PanelCompact' => 'Komprimieren',
        'PanelReadOnly' => 'Nur Lesen',
        'PanelForm' => 'Tabs',

        'PanelSearchButton' => 'Internetsuche',
        'PanelSearchTip' => 'Im Internet nach Informationen zu diesem Titel suchen',
        'PanelImageTipOpen' => 'Klicken, um das Bild zu ändern.',
        'PanelImageTipView' => 'Klicken, um das Bild in Orginalgröße anzuzeigen.',
        'PanelImageTipMenu' => ' Rechtsklick für weitere Optionen.',
        'PanelImageTitle' => 'Wählen Sie ein Bild',
        'PanelImageNoImage' => 'kein Bild',
        'PanelSelectFileTitle' => 'Datei auswählen',
        'PanelRestoreDefault' => 'Voreinstellung herstellen',

        'PanelFrom' =>'Von',
        'PanelTo' =>'Bis',

        'PanelWeb' => 'Zeige Informationen',
        'PanelWebTip' => 'Zeige Informationen über dieses Element im Internet',
        'PanelRemoveTip' => 'Diesen Element entfernen',

        'PanelDateSelect' => 'Wählen Sie ein Datum',
        'PanelNobody' => 'Niemand',
        'PanelUnknown' => 'Unbekannt',
        'PanelAdded' => 'Hinzufügedatum',
        'PanelRating' => 'Bewertung',
        'PanelLocation' => 'Ort',

        'PanelLending' => 'Verleih',
        'PanelBorrower'=> 'Entleiher',
        'PanelLendDate'=> 'verliehen am',
        'PanelHistory'=> 'Verlauf',
        'PanelReturned' => 'Element zurückgegeben',
        'PanelReturnDate' => 'Rückgabedatum',
        'PanelLendedYes' => 'Verliehen',
        'PanelLendedNo' => 'Verfügbar',

        'PanelTags' => 'Tags',
        'PanelFavourite' => 'Favoriten',
        'TagsAssigned' => 'Zugeordnete Tags', 

        'PanelUser' => 'User fields',

        'CheckUndef' => 'Egal',
        'CheckYes' => 'Ja',
        'CheckNo' => 'Nein',

        'ToolbarAll' => 'Zeige alle',
        'ToolbarAllTooltip' => 'Alle Elemente anzeigen',
        'ToolbarGroupBy' => 'Gruppiere nach',
        'ToolbarGroupByTooltip' => 'Wählen Sie das Feld, nach dem die Einträge gruppiert werden sollen',
        'ToolbarQuickSearch' => 'Quick search',
        'ToolbarQuickSearchLabel' => 'Search',
        'ToolbarQuickSearchTooltip' => 'Select the field to search in. Enter the search terms and press Enter',
        'ToolbarSeparator' => ' Separator',
        
        'PluginsTitle' => 'Nach einem Element suchen',
        'PluginsQuery' => 'Query',
        'PluginsFrame' => 'Eine Website durchsuchen',
        'PluginsLogo' => 'Logo',
        'PluginsName' => 'Name',
        'PluginsSearchFields' => 'Suchfelder',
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
        'BorrowersNotice2' => '%2 wird durch den Titel ersetzt',
        'BorrowersNotice3' => '%3 wird durch das Entleihdatum ersetzt',

        'BorrowersImportTitle' => 'Importiere Informationen zum Ausleiher',
        'BorrowersImportType' => 'Dateiformat:',
        'BorrowersImportFile' => 'Datei:',

        'BorrowedTitle' => 'Verliehene Elemente',
        'BorrowedDate' => 'Seit',

        'MailTitle' => 'E-Mail senden',
        'MailFrom' => 'Von: ',
        'MailTo' => 'An: ',
        'MailSubject' => 'Betreff: ',
        'MailSmtpError' => 'Problem beim Verbinden zum SMTP-Server',
        'MailSendmailError' => 'Problem beim Starten von Sendmail',

        'SearchTooltip' => 'Alle Elemente durchsuchen',
        'SearchTitle' => 'Titelsuche',

        'QueryReplaceField' => 'Felder zu ersetzen',
        'QueryReplaceOld' => 'Bisheriger Name',
        'QueryReplaceNew' => 'Neuer Name',
        'QueryReplaceLaunch' => 'Ersetzen',
        
        'ImportWindowTitle' => 'Wählen Sie die zu importierenden Felder',
        'ImportViewPicture' => 'Bild ansehen',
        'ImportSelectAll' => 'Alles auswählen',
        'ImportSelectNone' => 'Nichts auswählen',

        'MultiSiteTitle' => 'Seite für Internetrecherche',
        'MultiSiteUnused' => 'Nicht verwendete Plugins',
        'MultiSiteUsed' => 'Zu verwendende Plugins',
        'MultiSiteLang' => 'deutschsprachige Plugins verwenden',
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

        'PropertiesName' => 'Name der Sammlung',
        'PropertiesLang' => 'Language code',
        'PropertiesOwner' => 'Besitzer',
        'PropertiesEmail' => 'Email',
        'PropertiesDescription' => 'Beschreibung',
        'PropertiesFile' => 'Dateieigenschaften',
        'PropertiesFilePath' => 'Vollständiger Pfad',
        'PropertiesItemsNumber' => 'Anzahl enthaltener Elemente',
        'PropertiesFileSize' => 'Dateigröße',
        'PropertiesFileSizeSymbols' => ['Bytes', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'],
        'PropertiesCollection' => 'Eigenschaften der Sammlung',

        'MailProgramsTitle' => 'Programm zum senden von Emails',
        'MailProgramsName' => 'Name',
        'MailProgramsCommand' => 'Kommandozeile',
        'MailProgramsRestore' => 'Vorgabe wiederherstellen',
        'MailProgramsAdd' => 'Programm hinzufügen',
        'MailProgramsInstructions' => 'In der Kommandozeile werden einige Ersetzungen vorgenommen:
 %f wird ersetzt mit der Email Adresse des Nutzers.
 %t wird ersetzt mit der Email Adresse des Empfängers.
 %s wird ersetzt mit dem Betreff der Nachricht.
 %b wird ersetzt mit dem Nachrichtentext.',

        'BookmarksBookmarks' => 'Lesezeichen',
        'BookmarksFolder' => 'Verzeichnis',
        'BookmarksLabel' => 'Beschriftung',
        'BookmarksPath' => 'Pfad',
        'BookmarksNewFolder' => 'Neues Verzeichnis',

        'AdvancedSearchType' => 'Art der Suche',
        'AdvancedSearchTypeAnd' => 'Elemente, die alle Kriterien erfüllen',
        'AdvancedSearchTypeOr' => 'Elemente, die mindestens ein Kriterium erfüllen',
        'AdvancedSearchCriteria' => 'Suchkriterium',
        'AdvancedSearchAnyField' => 'In allen Elementen',
        'AdvancedSearchSaveTitle' => 'Save search',
        'AdvancedSearchSaveName' => 'Name',
        'AdvancedSearchSaveOverwrite' => 'A saved search already exists with that name. Please use a different one.',

        'BugReportSubject' => 'Fehlermeldung erstellt von GCstar',
        'BugReportVersion' => 'Version',
        'BugReportPlatform' => 'Betriebssystem',
        'BugReportMessage' => 'Fehlermeldung',
        'BugReportInformation' => 'Zusätzliche Informationen',
    );
}
1;
