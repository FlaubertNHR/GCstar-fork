{
    package GCLang::CA;
    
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

        'LangName' => 'Català',
        
        'Separator' => ' : ',

        'Warning' => '<b>Avís</b>:

La informació descarregada des d\'Internet (gràcies als
plugins de recerca) és només per a <b>ús personal</b>

Qualsevol redistribució queda prohibida <b>sense 
l\'explícita autorització dels respectius webs</b>.

Per a saber quina és la web a la que pertany la informació,
pots usar <b>el botó situat devall dels detalls de la pel·lícula</b>.',

        'AllItemsFiltered' => 'Cap pel·lícula compleix amb els criteris de filtrat',

#Installation
        'InstallDirInfo' => 'Instal·lar a ',
        'InstallMandatory' => 'Components obligatoris',
        'InstallOptional' => 'Components opcionals',
        'InstallErrorMissing' => 'Error: els components següents han d\'instal·lar-se: ',
        'InstallPrompt' => 'Directori predeterminat per a la instal·lació [/usr/local]: ',
        'InstallEnd' => 'Fi de la instal·lació',
        'InstallNoError' => 'Cap error',
        'InstallLaunch' => 'Per emprar l\'aplicació, executa ',
        'InstallDirectory' => 'Repertori bàsic',
        'InstallTitle' => 'Instal·lació de GCstar',
        'InstallDependencies' => 'Dependències',	
        'InstallPath' => 'Ruta',
        'InstallOptions' => 'Opcions',
        'InstallSelectDirectory' => 'Tria el directori per a la instal·lació',   
        'InstallWithClean' => 'Eliminar arxius del directori d\'instal·lació.',
       	'InstallWithMenu' => 'Afegir GCstar al menú d\'Aplicacions',
       	'InstallNoPermission' => 'Error: No tens permisos per a instal·lar en el directori seleccionat!!',
        'InstallMissingMandatory' => 'Algunes dependències obligatories no estan disponibles. No podràs instal·lar GCstar fins que s\'instal·lin en el sistema.',
        'InstallMissingOptional' => 'Algunes dependències opcionals no estan disponibles. Es detallen abaix. GCstar s\'instal·larà amb algunes funcions deshabilitades.',
        'InstallMissingNone' => 'Dependències satisfetes. Pots continuar i instal·lar GCstar.',
        'InstallOK' => 'OK',
        'InstallMissing' => 'No disponible',
        'InstallMissingFor' => 'No disponible per',
        'InstallCleanDirectory' => 'Eliminats fitxers de GCstar del directori: ',
        'InstallCopyDirectory' => 'Copiant fitxers en el directori: ',
        'InstallCopyDesktop' => 'Copiant el fitxer .desktop a: ',
        
#Update
        'UpdateUseProxy' => 'Proxy a emprar (si no n\'empres cap presiona Enter): ',
        'UpdateNoPermission' => 'Permís d\'escriptura denegat en aquest directori: ',
        'UpdateNone' => 'No s\'ha trobat cap actualització',
        'UpdateFileNotFound' => 'Fitxer no trobat',

#Splash
        'SplashInit' => 'Inicialització',
        'SplashLoad' => 'Carregant pel·lícules',
        'SplashDisplay' => 'Mostrant Col·lecció',
        'SplashDone' => 'Llest',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'Sembla que has emprat GCfilms abans. Què vols importar des de GCfilms a GCstar (no afectarà a GCfilms si el vols seguir emprant)?',
        'GCfilmsImportOptions' => 'Configuració',
        'GCfilmsImportData' => 'Llista de pel.lícules',

#Menus
        'MenuFile' => '_Fitxer',
            'MenuNewList' => '_Nova llista de pel·lícules',	
            'MenuHistory' => '_Fitxers oberts recentment',
            'MenuLend' => '_Veure pel·lícules prestades',	
            'MenuImport' => '_Importar',
            'MenuExport' => '_Exportar',	

        'MenuEdit'  => '_Editar',
       	    'MenuDuplicate' => '_Duplicar pel·lícula',
            'MenuEditDeleteCurrent' => '_Eliminar pel·lícula actual',
            'MenuEditFields' => '_Canviar camps Col·lecció',
            'MenuEditLockItems' => '_Bloquejar la informació',
        
        'MenuDisplay' => '_Visualització',        
            'MenuAdvancedSearch' => '_Cerca avançada',
            'MenuViewAllItems' => '_Veure totes les pel·lícules',	
            'MenuNoFilter' => '_Totes les pel·lícules',	

        'MenuConfiguration' => '_Configuració',	
            'MenuDisplayOptions' => '_Informació a mostrar',
            'MenuBorrowers' => '_Prestataris',	
            'MenuGenresConversion' => '_Conversió de gèneres',

        'MenuBookmarks' => 'Les _meves Col·leccions',
            'MenuBookmarksAdd' => '_Afegir Col·lecció actual',
            'MenuBookmarksEdit' => '_Editar Col·leccions marcades',

        'MenuHelp' => '_?',
            'MenuHelpContent' => '_?',
            'MenuAllPlugins' => 'Veure _complements',
            'MenuBugReport' => 'Comunicar un _error',
            'MenuAbout' => 'A propòsit de _GCstar',	

        'MenuNewWindow' => 'Mostrar pel·lícules a una nova finestra',
        
        'ContextExpandAll' => 'Expandir tots',
        'ContextCollapseAll' => 'Colapsar tots',

        'DialogEnterNumber' => 'Si us plau, entra un valor',

        'RemoveConfirm' => 'Realment vols eliminar aquesta pel·lícula?',  
        'DefaultNewItem' => 'Nou element',
        'NewItemTooltip' => 'Afegir una nova pel·lícula',
        'NoItemFound' => 'Cap pel·lícula trobada. Vols intentar una nova cerca a un altre lloc?',
        'OpenList' => 'Quina llista de pel·lícules vols obrir?',
        'SaveList' => 'A quin fitxer vols guardar el llistat?',	
        'SaveListTooltip' => 'Guardar el llistat actual', 
        'SaveCurrentList' => 'Primer has de triar a quin fitxer vols guardar el llistat actual',
        'SaveUnsavedChanges' => 'Hi ha canvis no guardats a la Col·lecció. Vols guardar-los?',
        'SaveDontSave' => 'No ho guardis',
        'PreferencesTooltip' => 'Canviar les preferències',
        'ViewTooltip' => 'Canviar el tipus de llista',
        'PlayTooltip' => 'Reproduïr arxiu de vídeo associat a la pel·lícula',
        
        'StatusSave' => 'Guardant...',
        'StatusLoad' => 'Carregant...',
        'StatusSearch' => 'Cercant...',
        'StatusGetInfo' => 'Descarregant la informació...',
        'StatusGetImage' => 'Descarrega a distància de la imatge...',	
        
        'SaveError' => 'Impossible guardar la llista de pel·lícules. Comprova els permisos i l\'espai disponible en el disc.',
        'OpenError' => 'Impossible obrir la llista de pel·lícules. Comprova els permisos.',
        'OpenFormatError' => 'Impossible obrir la llista de pel·lícules.',
        'ImageError' => 'El repertori triat per a guardar les imatges no és correcte. Vols triar-ne un altre?',
        'OptionsCreationError'=> 'Impossible crear el fitxer d\'opcions: ',
        'OptionsOpenError'=> 'Impossible obrir el fitxer d\'opcions: ',
        'OptionsSaveError'=> 'Impossible guardar el fitxer d\'opcions',

        'RandomTooltip' => 'Qué vols veure aquesta nit?',
        'RandomError'=> 'No queden pel·lícules per a veure',
        'RandomEnd'=> 'No hi ha més pel·lícules',
        'RandomNextTip'=> 'Següent suggerència',
        'RandomOkTip'=> 'Acceptar aquesta pel·lícula',
                        
        'AboutTitle' => 'A propòsit de GCstar',
        'AboutDesc' => 'Gtk2 Catàleg de pel·lícules',
        'AboutVersion' => 'Versió',
        'AboutTeam' => 'Equip',
        'AboutWho' => 'Tian: Gestió del projecte, Programació
Adolfo González: Programació',
        'AboutLicense' => 'Distribuït segons els termes de la GNU GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Traducció: Ponç J. Llaneras',
        'AboutDesign' => 'Logo y disseny web per le Spektre',
        
        'ToolbarRandom' => 'Aquesta nit',

        'ModelsSelect' => 'Selecciona un tipus de Col·lecció',
        'ModelsPersonal' => 'Models personals',
        'ModelsDefault' => 'Models predeterminats',
        'ModelsList' => 'Definició de Col·lecció',
        'ModelSettings' => 'Opcions de Col·lecció',
        'ModelNewType' => 'Nou tipus de Col·lecció',
        'ModelName' => 'Nom del tipus de Col·lecció:',
		'ModelFields' => 'Fields',
		'ModelOptions'	=> 'Options',
		'ModelFilters'	=> 'Filters',
        'ModelNewField' => 'Nou camp',
        'ModelFieldInformation' => 'Informació',
        'ModelFieldName' => 'Etiqueta:',
        'ModelFieldType' => 'Tipus:',
        'ModelFieldGroup' => 'Grup:',
        'ModelFieldValues' => 'Valors',
        'ModelFieldInit' => 'Predeterminat:',
        'ModelFieldMin' => 'Mínim:',
        'ModelFieldMax' => 'Màxim:',
        'ModelFieldList' => 'Llista de valors:',
        'ModelFieldListLegend' => '<i>Separat per a coma</i>',
        'ModelFieldTypeShortText' => 'Text curt',
        'ModelFieldTypeLongText' => 'Text llarg',
        'ModelFieldTypeYesNo' => 'Si/No',
        'ModelFieldTypeNumber' => 'Nombre',
        'ModelFieldTypeDate' => 'Data',
        'ModelFieldTypeOptions' => 'Llista de valors predefinits',
        'ModelFieldTypeImage' => 'Imatge',
        'ModelFieldTypeSingleList' => 'Llista simple',
        'ModelFieldTypeFile' => 'Fitxer',
        'ModelFieldTypeFormatted' => 'Dependant on other fields',
        'ModelFieldParameters' => 'per ameters',
        'ModelFieldHasHistory' => 'Empra un històric',
        'ModelFieldFlat' => 'Mostra amb una línia',
        'ModelFieldStep' => 'Increment:',
        'ModelFieldFileFormat' => 'Format del fitxer:',
        'ModelFieldFileFile' => 'Fitxer simple',
        'ModelFieldFileImage' => 'Imatge',
        'ModelFieldFileVideo' => 'Vídeo',
        'ModelFieldFileAudio' => 'Audio',
        'ModelFieldFileProgram' => 'Programa',
        'ModelFieldFileUrl' => 'URL',
        'ModelOptionsFields' => 'Camps a emprar',
        'ModelOptionsFieldsAuto' => 'Automàtic',
        'ModelOptionsFieldsNone' => 'Cap',
        'ModelOptionsFieldsTitle' => 'Com a títol',
        'ModelOptionsFieldsId' => 'Com a identificador',
        'ModelOptionsFieldsCover' => 'Com a coberta',
        'ModelOptionsFieldsPlay' => 'Com a botó de "Play"',
        'ModelCollectionSettings' => 'Opcions de col·lecció',
        'ModelCollectionSettingsLending' => 'Elements poden ser prestats',
        'ModelFilterActivated' => 'Podria estar a la finestra de cerca',
        'ModelFilterComparison' => 'Comparació',
        'ModelFilterContain' => 'Conté',
        'ModelFilterRange' => 'Rang',
        'ModelFilterNumeric' => 'Comparació és numèrica',
        'ModelFilterQuick' => 'Crear un filtre ràpid',
        'ModelTooltipName' => 'Emprar un nom per a reutilitzar aquest model per a moltes Col·leccions. Si està buid, les opcions seran guardades directament dins la mateixa Col·lecció',
        'ModelTooltipLabel' => 'El camp nom serà mostrat tal qual',
        'ModelTooltipGroup' => 'Emprat per a agrupar camps. Elements sense valor aquí seran al grup predeterminat',
        'ModelTooltipHistory' => 'Els valors entrats anteriorment seran guardats a una llista associada al camp',
        'ModelTooltipFormat' => 'Aquest format s\'empra per determinar l\'acció per a obrir el fitxer amb el botó "Play"',
        'ModelTooltipLending' => 'Aquest afegirà alguns camps per manejar els préstecs',
        'ModelTooltipNumeric' => 'Els valors seran considerats com nombres per a la comparació',
        'ModelTooltipQuick' => 'Aquest afegirà un submenú al de filtres',

        'ResultsTitle' => 'Tria una pel·lícula',
        'ResultsNextTip' => 'Cerca en el següent lloc',
        'ResultsPreview' => 'Previsualitza',

        'OptionsTitle' => 'Preferències',
        'OptionsBrowser' => 'Navegador d\'Internet',
        'OptionsPlayer' => 'Reproductor de vídeo',
        'OptionsAudio' => 'Reproductor d\'audio',
        'OptionsImages' => 'Directori d\'imatges',
        'OptionsUseRelativePaths' => 'Emprar rutes relatives per a les imatges',
        'OptionsLayout' => 'Disposició',
        'OptionsStatus' => 'Barra d\'estat',	
        'OptionsWarning' => 'Alerta: Els canvis fets a n\'aquesta pestanya no es tindran en compte fins reiniciar l\'aplicació', 
        'OptionsRemoveConfirm' => 'Demanar confirmació abans d\'eliminar',
        'OptionsAutoSave' => 'Protecció automàtica de la llista de pel·lícules',
        'OptionsAutoLoad' => 'Carrega la Col·lecció prèvia a l\'inici',
        'OptionsSplash' => 'Mostrar la pantalla d\'inici', 
        'OptionsImagesTitle' => 'Tria un directori',	
        'OptionsProgramTitle' => 'Tria el programa que ha d\'emprar-se',
        'OptionsPlugins' => 'Lloc per a descarregar les fitxes',
        'OptionsAskPlugins' => 'Preguntar',
        'OptionsPluginsMulti' => 'Diversos llocs',
        'OptionsPluginsMultiAsk' => 'Preguntar (Diversos llocs)',
        'OptionsPluginsList' => 'Definir la llista',
        'OptionsAskImport' => 'Triar els camps que han d\'importar-se',	
        'OptionsProxy' => 'Emprar un proxy',	
        'OptionsMain' => 'Principal',	
        'OptionsLang' => 'Idioma',	
        'OptionsPaths' => 'Directoris',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Opcions',	
        'OptionsDisplay' => 'Visualització',
        'OptionsToolbar' => 'Barra d\'eines',	
        'OptionsToolbars' => {0 => 'Cap', 1 => 'Petita', 2 => 'Gran'},
        'OptionsToolbarPosition' => 'Posició',
        'OptionsToolbarPositions' => {0 => 'Amunt', 1 => 'Avall', 2 => 'Esquerra', 3 => 'Dreta'},
        'OptionsView' => 'Visualització de les pel·lícules',
        'OptionsViews' => {0 => 'Text', 1 => 'Imatge', 2 => 'Detallada'},
        'OptionsColumns' => 'Columnes',	
        'OptionsMailer' => 'Mètode d\'enviament dels correus electrònics',
        'OptionsSMTP' => 'Servidor',
        'OptionsFrom' => 'Correu electrònic del remitent',	
        'OptionsTransform' => 'Posar al final dels títols els articles',	
        'OptionsArticles' => 'Articles (separats per una coma)',	
        'OptionsSearchStop' => 'L\'usuari pot aturar las cerques',
        'OptionsAlwaysOriginal' => 'Emprar títol principal com l\'original si no se\'n troba cap',
        'OptionsHistory' => 'Mida de l\'historial',
        'OptionsClearHistory' => 'Netejar l\'historial',
        'OptionsStyle' => 'Pell',
        'OptionsDontAsk' => 'No demanar mai més',
        'OptionsPathProgramsGroup' => 'Aplicacions',
        'OptionsProgramsSystem' => 'Use programs defined by system',
        'OptionsProgramsUser' => 'Use specified programs',
        'OptionsProgramsSet' => 'Set programs',
        'OptionsPathImagesGroup' => 'Imatges',
        'OptionsInternetDataGroup' => 'Importar dades',
        'OptionsInternetSettingsGroup' => 'Opcions',
        'OptionsDisplayInformationGroup' => 'Mostra informació',
        'OptionsDisplayArticlesGroup' => 'Articles',
        'OptionsImagesDisplayGroup' => 'Mostra',
        'OptionsImagesStyleGroup' => 'Estil',
        'OptionsDetailedPreferencesGroup' => 'Preferències',
        'OptionsFeaturesConveniencesGroup' => 'Conveniències',
        'OptionsPicturesFormat' => 'Prefixe a emprar per a les imatges:',
        'OptionsPicturesFormatInternal' => 'gcstar__',
        'OptionsPicturesFormatTitle' => 'Títol o nom de l\'element associat',
        'OptionsPicturesWorkingDir' => '%WORKING_DIR% or . will be replaced with collection directory (use only on beginning of path)',
        'OptionsPicturesFileBase' => '%FILE_BASE% will be replaced by collection file name without suffix (.gcs)',
        'OptionsPicturesWorkingDirError' => '%WORKING_DIR% could only be used on the beginning of the path for pictures',
        'OptionsConfigureMailers' => 'Configurar programes de correu',
		       
	'ImagesOptionsButton' => 'Preferències',
        'ImagesOptionsTitle' => 'Preferències per al llistat d\'imatges',
        'ImagesOptionsSelectColor' => 'Tria un color',
        'ImagesOptionsBg' => 'Fons',
        'ImagesOptionsBgPicture' => 'Emprar una imatge de fons',
        'ImagesOptionsFg'=> 'Selecció',
        'ImagesOptionsBgTooltip' => 'Canviar el color de fons',
        'ImagesOptionsFgTooltip'=> 'Canviar el color de la selecció',
        'ImagesOptionsSizeLabel' => 'Mida',
        'ImagesOptionsSizeList' => {0 => 'Molt Petit', 1 => 'Petit', 2 => 'Mitjà', 3 => 'Gran', 4 => 'Molt Gran'},
        'ImagesOptionsSizeTooltip' => 'Selecciona la mida de la imatge',

        'DetailedOptionsTitle' => 'Preferències del llistat detallat',
        'DetailedOptionsImageSize' => 'Mida de la imatge',
        'DetailedOptionsGroupItems' => 'Agrupar elements per',
        'DetailedOptionsFields' => 'Selecciona els camps a mostrar',
	'DetailedOptionsMasterOption' => 'El grup mestre és',
	'DetailedOptionsMasterGenerated' => 'Generat automàticament',
	'DetailedOptionsMasterOrdered' => 'Determinat per',

        'ExtractButton' => 'Informació',
        'ExtractTitle' => 'Informació del fitxer de Vídeo',
        'ExtractImport' => 'Emprar valors',

        'FieldsListOpen' => 'Carrega una llista de camps des d\'un fitxer',
        'FieldsListSave' => 'Guarda una llista de camps a un fitxer',
        'FieldsListError' => 'Aquesta llista de camps no es pot emprar amb aquesta classe de Col·lecció',

        'ExportTitle' => 'Exportar el llistat de pel·lícules',	
        'ExportFilter' => 'Exportar només les pel·lícules mostrades',
        'ExportFieldsTitle' => 'Camps a exportar',
        'ExportFieldsTip' => 'Tria els camps a exportar',
        'ExportWithPictures' => 'Copiar les imatges a un subdirectori',

        'ImportListTitle' => 'Importar un altre llistat de pel·lícules',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'fitxer',
        'ImportExportSave' => 'A quin fitxer guardar?', 	
        'ImportExportFieldsUnused' => 'Camps sense emprar',
        'ImportExportFieldsUsed' => 'Camps emprats',
        'ImportExportFieldsFill' => 'Tots els camps',
        'ImportExportFieldsClear' => 'Cap camp',
        'ImportExportFieldsEmpty' => 'Has de marcar al menys un camp',
        'ImportExportFileEmpty' => 'Especifica un nom per al fitxer',
        'ImportFieldsTitle' => 'Camps a importar',
        'ImportFieldsTip' => 'Tria els camps a importar',
        'ImportNewList' => 'Crear un nou llistat',
        'ImportCurrentList' => 'Afegir al llistat actual',
        'ImportDropError' => 'Hi ha hagut un error obrint al menys un fitxer. Es recarregarà el llistat anterior.',
        'ImportGenerateId' => 'Generate identifier for each item',

        'FileOverwrite' => 'Aquest fitxer existeix. Vols substituir-lo?',

        'PanelCompact' => 'Compacte',
        'PanelReadOnly' => 'Només Lectura',
        'PanelForm' => 'Pestanyes',

        'PanelSearchButton' => 'Descarregar',
        'PanelSearchTip' => 'Cercar informació relativa a la pel·lícula',
        'PanelImageTipOpen' => 'Pitja a la imatge per a triar-ne una altre.',
        'PanelImageTipView' => 'Pitja a la imatge per a veure-la a mida real.',
        'PanelImageTipMenu' => 'Pitja amb el botó dret per a més opcions.',
        'PanelImageTitle' => 'Seleccionar una imatge',	
        'PanelImageNoImage' => 'Sense imatge',
        'PanelSelectFileTitle' => 'Selecciona un fitxer',
        'PanelRestoreDefault' => 'Restore default',

        'PanelFrom' =>'De',
        'PanelTo' =>'Per a',

        'PanelWeb' => 'Veure la fitxa a Internet',
        'PanelWebTip' => 'Veure la fitxa de la pel·lícula a Internet',	
        'PanelRemoveTip' => 'Eliminar la pel·lícula anteriorment esmentada', 

        'PanelDateSelect' => 'Canviar la data',	
        'PanelNobody' => 'Ningú',	
        'PanelUnknown' => 'Desconegut',	
        'PanelAdded' => 'Add date',
        'PanelLocation' => 'Lloc',

        'PanelLending' => 'Préstec',
        'PanelBorrower' => 'Prestatari',
        'PanelLendDate' => 'Data',
        'PanelHistory' => 'Historial',
        'PanelReturned' => 'Pel·lícula retornada',	
        'PanelReturnDate' => 'Data de devolució',
        'PanelLendedYes' => 'Prestada',
        'PanelLendedNo' => 'Disponible',

        'CheckUndef' => 'Qualsevol',
        'CheckYes' => 'Si',
        'CheckNo' => 'No',

        'ToolbarAll' => 'Veure totes',
        'ToolbarAllTooltip' => 'Veure totes les pel·lícules',	
        'ToolbarGroupBy' => 'Agrupar per',
        'ToolbarGroupByTooltip' => 'Selecciona el camp per agrupar elements a la llista',

        'PluginsTitle' => 'Cercar una pel·lícula',
        'PluginsQuery' => 'Petició',
        'PluginsFrame' => 'Lloc on cercar ',
        'PluginsLogo' => 'Logo',
        'PluginsName' => 'Nom',
        'PluginsSearchFields' => 'Camps de cerca',
        'PluginsAuthor' => 'Autor',
        'PluginsLang' => 'Idioma',
        'PluginsUseSite' => 'Emprar lloc seleccionat per a futures cerques',
        
        'BorrowersTitle' => 'Configuració dels prestataris',	
        'BorrowersList' => 'Prestataris',
        'BorrowersName' => 'Nom',
        'BorrowersEmail' => 'Correu electrònic',	
        'BorrowersAdd' => 'Afegir',
        'BorrowersRemove' => 'Eliminar',	
        'BorrowersEdit' => 'Modificar',	
        'BorrowersTemplate' => 'Model de correu electrònic',	
        'BorrowersSubject' => 'Títol del correu electrònic: ',	
        'BorrowersNotice1' => '%1 es substituirà pel nom del prestatari',	
        'BorrowersNotice2' => '%2 es substituirà pel títol de la pel·lícula',	
        'BorrowersNotice3' => '%3 es substituirà per la data del préstec',	
      
        'BorrowersImportTitle' => 'Importar informació dels prestataris',
        'BorrowersImportType' => 'Format del fitxer:',
        'BorrowersImportFile' => 'Fitxer:',

        'BorrowedTitle' => 'Pel·lícules prestades',	
        'BorrowedDate' => 'Des del',
        
        'MailTitle' => 'Enviar un correu electrònic',	
        'MailFrom' => 'De: ',	
        'MailTo' => 'A: ',	
        'MailSubject' => 'Tema: ',
        'MailSmtpError' => 'Problema de connexió amb el servidor',	
        'MailSendmailError' => 'Problema executant sendmail',	

        'SearchTooltip' => 'Cercar a totes les pel·lícules',	
        'SearchTitle' => 'Cerca de pel·lícules',	
                
        'QueryReplaceField' => 'Camp per a canviar',
        'QueryReplaceOld' => 'Nom actual',	
        'QueryReplaceNew' => 'Nom nou',	
        'QueryReplaceLaunch' => 'Canviar',
        
        'ImportWindowTitle' => 'Triar els camps que han d\'importar-se',	
        'ImportViewPicture' => 'Veure la imatge',
        'ImportSelectAll' => 'Seleccionar-ho tot',	
        'ImportSelectNone' => 'No seleccionar res',  

        'MultiSiteTitle' => 'Llocs on cercar',
        'MultiSiteUnused' => 'Mòduls no emprats',
        'MultiSiteUsed' => 'Mòduls a emprar',
        'MultiSiteLang' => 'Emprar tots els mòduls espanyols',
        'MultiSiteEmptyError' => 'La llista de llocs està buida',
        'MultiSiteClear' => 'Buidar la llista',

        'DisplayOptionsTitle' => 'Elements a mostrar',
        'DisplayOptionsAll' => 'Seleccionar-ho tot',
        'DisplayOptionsSearch' => 'Cercar',

        'GenresTitle' => 'Conversió de gèneres',
        'GenresCategoryName' => 'Gènere a emprar',
        'GenresCategoryMembers' => 'Gèneres a canviar',
        'GenresLoad' => 'Carregar una llista predefinida',
        'GenresExport' => 'Exportar llistat a un fitxer',
        'GenresModify' => 'Editar conversió',

        'PropertiesName' => 'Nom de Col·lecció',
        'PropertiesOwner' => 'Propietari',
        'PropertiesEmail' => 'Correu electrònic',
        'PropertiesDescription' => 'Descripció',
        'PropertiesFile' => 'Informació del fitxer',
        'PropertiesFilePath' => 'Ruta completa',
        'PropertiesItemsNumber' => 'Nombre d\'elements',
        'PropertiesFileSize' => 'Mida',
        'PropertiesFileSizeSymbols' => ['Bytes', 'KB', 'MB', 'GB', 'TB', 'PB', 'EB', 'ZB', 'YB'],
        'PropertiesCollection' => 'Propietats de la col·lecció',

        'MailProgramsTitle' => 'Programes per enviar correu',
        'MailProgramsName' => 'Nom',
        'MailProgramsCommand' => 'Línia de comandament',
        'MailProgramsRestore' => 'Restaurar predeterminats',
        'MailProgramsAdd' => 'Afegir un programa',
        'MailProgramsInstructions' => 'A la línia de comandament, es fan algunes substitucions:
 %f es substituirà pel correu electrònic de l\'usuari.
 %t es substituirà per l\'adreça.
 %s es substituirà pel subjecte del missatge.
 %b es substituirà pel cos del missatge.',

        'BookmarksBookmarks' => 'Marques',
        'BookmarksFolder' => 'Directori',
        'BookmarksLabel' => 'Etiqueta',
        'BookmarksPath' => 'Ruta',
        'BookmarksNewFolder' => 'Nova carpeta',

        'AdvancedSearchType' => 'Tipus de cerca',
        'AdvancedSearchTypeAnd' => 'Elements que compleixen amb tots els criteris',
        'AdvancedSearchTypeOr' => 'Elements que compleixen al menys amb un criteri',
        'AdvancedSearchCriteria' => 'Criteri',
    );
}
1;
