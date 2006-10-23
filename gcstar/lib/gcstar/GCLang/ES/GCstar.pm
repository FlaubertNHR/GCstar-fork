{
    package GCLang::ES;
    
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

        'LangName' => 'Español',
        
        'Separator' => ' : ',

        'Warning' => '<b>Aviso</b> :

La información descargada desde Internet (gracias a
los plugins de búsqueda) es sólo para <b>uso personal</b>

Cualquier redistribución queda prohibida <b> sin la
explícita autorización de las respectivas webs</b>.

Para saber cual es la web a la que pertenece la información,
puede usar <b>el botón situado debajo de los detalles de la película</b>.',

        'AllItemsFiltered' => 'Ninguna películas cumple con los criterios de filtrado',

#Installation
        'InstallDirInfo' => 'Instalar en ',
        'InstallMandatory' => 'Componentes obligatorios',
        'InstallOptional' => 'Componentes opcionales',
        'InstallErrorMissing' => 'Error : los componentes siguientes deben instalarse : ',
        'InstallPrompt' => 'Directorio predeterminado para la instalación [/usr/local] : ',
        'InstallEnd' => 'Fin de la instalación',	
        'InstallNoError' => 'Ningún error',
        'InstallLaunch' => 'Para utilizar la aplicación, ejecute ',
        'InstallDirectory' => 'Repertorio básico',
        'InstallTitle' => 'Instalación de GCstar',
        'InstallDependencies' => 'Dependencias',	
        'InstallPath' => 'Ruta',
        'InstallOptions' => 'Opciones',
        'InstallSelectDirectory' => 'Elija el directorio para la instalación',   
        'InstallWithClean' => 'Eliminar archivos del directorio de instalación.',
       	'InstallWithMenu' => 'Añadir GCstar al menu de Aplicaciones',
       	'InstallNoPermission' => 'Error : No tiene permisos para instalar en el directorio seleccionado!!',
        'InstallMissingMandatory' => 'Algunas dependencias obligatorias no están disponibles. No podrá instalar GCstar hasta que se instalen en el sistema.',
        'InstallMissingOptional' => 'Algunas depencias opcionales no están disponibles. Se detallan debajo. GCstar se instalará con algunas funciones deshabilitadas.',
        'InstallMissingNone' => 'Dependencias satisfechas. Puede continuar e instalar GCstar.',
        'InstallOK' => 'OK',
        'InstallMissing' => 'No disponible',
        'InstallMissingFor' => 'No disponible por',
        'InstallCleanDirectory' => 'Removing GCstar\'s files in directory: ',
        'InstallCopyDirectory' => 'Copying files in directory: ',
        'InstallCopyDesktop' => 'Copying desktop file in: ',
        
#Update
        'UpdateUseProxy' => 'Proxy a usar (si no usa ninguno presione Enter): ',
        'UpdateNoPermission' => 'Permiso de escritura denegado en este directorio: ',
        'UpdateNone' => 'No se ha encontrado ninguna actualización',
        'UpdateFileNotFound' => 'Fichero no encontrado',

#Splash
        'SplashInit' => 'Inicialización',
        'SplashLoad' => 'Cargando películas',
        'SplashDisplay' => 'Displaying Collection',
        'SplashDone' => 'Listo',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'It seems you were using GCfilms before. What do you want to import from GCfilms to GCstar (it won\'t impact GCfilms if you still want to use it)?',
        'GCfilmsImportOptions' => 'Settings',
        'GCfilmsImportData' => 'Movies list',

#Menus
        'MenuFile' => '_Películas',	
            'MenuNewList' => '_Nueva lista de películas',	
            'MenuHistory' => '_Ficheros abiertos recientemente',
            'MenuLend' => '_Ver las películas prestadas',	
            'MenuImport' => '_Importar',
            'MenuExport' => '_Exportar',	

        'MenuEdit'  => '_Editar',
       	    'MenuDuplicate' => '_Duplicar película',
            'MenuEditDeleteCurrent' => '_Eliminar película actual',
            'MenuEditFields' => '_Change collection fields',
            'MenuEditLockItems' => '_Bloquear la información',
        
        'MenuDisplay' => '_Visualización',        
            'MenuAdvancedSearch' => 'A_dvanced Search',
            'MenuViewAllItems' => '_Ver todas las películas',	
            'MenuNoFilter' => 'Todas las películas',	

        'MenuConfiguration' => '_Configuración',	
            'MenuDisplayOptions' => '_Información a mostrar',
            'MenuBorrowers' => 'Pres_tatarios',	
            'MenuGenresConversion' => 'Conversión de _géneros',

        'MenuBookmarks' => 'My _Collections',
            'MenuBookmarksAdd' => '_Add current collection',
            'MenuBookmarksEdit' => '_Edit bookmarked collections',

        'MenuHelp' => '_?',
            'MenuHelpContent' => '_?',
            'MenuBugReport' => 'Report a _bug',
            'MenuAbout' => 'A propósito de _GCstar',	

        'MenuNewWindow' => 'Mostrar películas en una nueva ventana',
        
        'ContextExpandAll' => 'Expand all',
        'ContextCollapseAll' => 'Collapse all',

        'DialogEnterNumber' => 'Please enter value',

        'RemoveConfirm' => '¿Realmente quiere eliminar esta película?',  
        'DefaultNewItem' => 'New item',
        'NewItemTooltip' => 'Añadir una nueva película',
        'NoItemFound' => 'Ninguna película encontrada. ¿Quiere intentar una nueva búsqueda en otro sitio?',
        'OpenList' => '¿Qué lista de películas abrir?',	
        'SaveList' => '¿En qué fichero quiere guardar el listado?',	
        'SaveListTooltip' => 'Guardar el listado actual', 
        'SaveCurrentList' => 'Primero debe eligir en que fichero quiere guardar el listado actual',
        'SaveUnsavedChanges' => 'There are unsaved changes in your collection. Do you want to save them?',
        'SaveDontSave' => 'Don\'t save',
        'PreferencesTooltip' => 'Cambiar sus preferencias',
        'ViewTooltip' => 'Cambiar el tipo de lista',
        'PlayTooltip' => 'Reproducir archivo de video asociado a la película',
        
        'StatusSave' => 'Saving...',
        'StatusLoad' => 'Loading...',
        'StatusSearch' => 'Búsqueda en curso...',
        'StatusGetInfo' => 'Descargando la información...',
        'StatusGetImage' => 'Descarga a distancia de la imagen...',	
        
        'SaveError' => 'Imposible guardar la lista de películas. Compruebe los permisos y el espacio disponible en el disco.',
        'OpenError' => 'Imposible abrir la lista de películas. Compruebe los permisos.',
        'OpenFormatError' => 'Imposible abrir la lista de películas.',
        'ImageError' => 'El repertorio elegido para salvar las imágenes no es correcto.¿Quiere elegir otro?',
        'OptionsCreationError'=> 'Imposible crear el fichero de opciones : ',
        'OptionsOpenError'=> 'Imposible abrir el fichero de opciones : ',
        'OptionsSaveError'=> 'Imposible guardar el fichero de opciones',

        'RandomTooltip' => '¿Qué quieres ver esta noche?',
        'RandomError'=> 'No quedan películas sin ver',
        'RandomEnd'=> 'No hay mas películas',
        'RandomNextTip'=> 'Siguiente sugerencia',
        'RandomOkTip'=> 'Aceptar esta película',
                        
        'AboutTitle' => 'A propósito de GCstar',
        'AboutDesc' => 'Gtk2 Catálogo de Películas',
        'AboutVersion' => 'Versión',
        'AboutTeam' => 'Equipo',
        'AboutWho' => 'Tian : Gestión del proyecto, Programación
Adolfo González : Programación',
        'AboutLicense' => 'Distribuido según los términos de la GNU GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Traducción : Adolfo González',
        'AboutDesign' => 'Logo y diseño web por le Spektre',
        
        'ToolbarRandom' => 'Esta noche',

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

        'ResultsTitle' => 'Elija una película',
        'ResultsNextTip' => 'Buscar en el siguiente sitio',
        'ResultsPreview' => 'Preview',

        'OptionsTitle' => 'Preferencias',
        'OptionsBrowser' => 'Navegador de Internet',
        'OptionsPlayer' => 'Reproductor de video',
        'OptionsAudio' => 'Audio player',
        'OptionsImages' => 'Directorio de imágenes', 	
        'OptionsUseRelativePaths' => 'Usar rutas relativas para las imágenes',
        'OptionsLayout' => 'Disposición',		
        'OptionsStatus' => 'Barra de estado',	
        'OptionsWarning' => 'Cuidado : Los cambios efectuados en este pestaña no se tendrán en cuenta hasta reiniciar la aplicación', 
        'OptionsRemoveConfirm' => 'Pedir confirmación antes de eliminar',
        'OptionsAutoSave' => 'Protección automática de la lista de películas',
        'OptionsAutoLoad' => 'Load previous collection on startup',
        'OptionsSplash' => 'Mostrar la pantalla de arranque', 
        'OptionsImagesTitle' => 'Elija un directorio',	
        'OptionsProgramTitle' => 'Elija el programa que debe utilizarse',
        'OptionsPlugins' => 'Sitio para descargar las fichas',
        'OptionsAskPlugins' => 'Preguntar',		
        'OptionsPluginsMulti' => 'Varios sitios',
        'OptionsPluginsMultiAsk' => 'Preguntar (Algunos sitios)',
        'OptionsPluginsList' => 'Definir la lista',		
        'OptionsAskImport' => 'Elegir los campos que deben importarse',	
        'OptionsProxy' => 'Utilizar un proxy',	
        'OptionsMain' => 'Principal',	
        'OptionsLang' => 'Idioma',	
        'OptionsPaths' => 'Directorios',
        'OptionsInternet' => 'Internet',
        'OptionsConveniences' => 'Opciones',	
        'OptionsDisplay' => 'Visualización',
        'OptionsToolbar' => 'Barra de herramientas',	
        'OptionsToolbars' => {0 => 'Ninguna', 1 => 'Pequeña', 2 => 'Grande'},
        'OptionsToolbarPosition' => 'Posición',
        'OptionsToolbarPositions' => {0 => 'Arriba', 1 => 'Abajo', 2 => 'Izquierda', 3 => 'Derecha'},
        'OptionsView' => 'Visualización de las películas',
        'OptionsViews' => {0 => 'Texto', 1 => 'Imagen', 2 => 'Detallada'},
        'OptionsColumns' => 'Columnas',	
        'OptionsMailer' => 'Método de envío de los correos electrónicos',
        'OptionsSMTP' => 'Servidor',	
        'OptionsFrom' => 'Correo electrónico del remitente',	
        'OptionsTransform' => 'Poner al final de los títulos los artículos',	
        'OptionsArticles' => 'Artículos (separados por una coma)',	
        'OptionsSearchStop' => 'El usuario puede parar las búsquedas',
        'OptionsAlwaysOriginal' => 'Usar título principal como el original si no se encuentra ninguno',
        'OptionsHistory' => 'Tamaño del historial',
        'OptionsClearHistory' => 'Limpiar el historial',
        'OptionsStyle' => 'Piel',
        'OptionsDontAsk' => 'No preguntar nunca más',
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
		       
		'ImagesOptionsButton' => 'Preferencias',
        'ImagesOptionsTitle' => 'Preferencias para el listado de imágenes',
        'ImagesOptionsSelectColor' => 'Elija un color',
        'ImagesOptionsBg' => 'Fondo',
        'ImagesOptionsBgPicture' => 'Usar una imagen de fondo',
        'ImagesOptionsFg'=> 'Selección',
        'ImagesOptionsBgTooltip' => 'Cambiar el color de fondo',
        'ImagesOptionsFgTooltip'=> 'Cambiar el color de la selección',
        'ImagesOptionsSizeLabel' => 'Tamaño',
        'ImagesOptionsSizeList' => {0 => 'Muy Pequeño', 1 => 'Pequeño', 2 => 'Mediano', 3 => 'Grande', 4 => 'Extra Grande'},
        'ImagesOptionsSizeTooltip' => 'Seleccione el tamaño de imagen',

        'DetailedOptionsTitle' => 'Preferencias del listado detallado',
        'DetailedOptionsImageSize' => 'Tamaño de la imagen',
        'DetailedOptionsGroupItems' => 'Group items by',
        'DetailedOptionsFields' => 'Seleccione los campos a mostrar',
		'DetailedOptionsMasterOption' => 'Group master is',
		'DetailedOptionsMasterGenerated' => 'Auto generated',
		'DetailedOptionsMasterOrdered' => 'Determined by',

        'ExtractButton' => 'Información',
        'ExtractTitle' => 'Información del Fichero de Video',
        'ExtractSize' => 'Tamaño',
        'ExtractLength' => 'Duración (minutos)',
        'ExtractType' => 'Formato de Video',
        'ExtractAudioEncoding' => 'Formato de Audio',
        'ExtractImport' => 'Usar valores',

        'FieldsListOpen' => 'Load a fields list from a file',
        'FieldsListSave' => 'Save fields list to a file',
        'FieldsListError' => 'This fields list cannot be used with this kind of collection',

        'ExportTitle' => 'Exportar el listado de películas',	
        'ExportFilter' => 'Exportar sólo las películas mostradas',
        'ExportFieldsTitle' => 'Campos a exportar',
        'ExportFieldsTip' => 'Elija los campos a exportar',
        'ExportWithPictures' => 'Copiar las imágenes a un subdirectorio',

        'ImportListTitle' => 'Importar otro listado de películas',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'Fichero',	 
        'ImportExportSave' => '¿En qué fichero guardar?', 	
        'ImportExportFieldsUnused' => 'Campos sin utilizar',
        'ImportExportFieldsUsed' => 'Campos utilizados',
        'ImportExportFieldsFill' => 'Todos los campos',
        'ImportExportFieldsClear' => 'Ningún campo',
        'ImportExportFieldsEmpty' => 'Debe señalar al menos un campo',
        'ImportExportFileEmpty' => 'Especifique un nombre para el fichero',
        'ImportFieldsTitle' => 'Campos a importar',
        'ImportFieldsTip' => 'Elija los campos a importar',
        'ImportNewList' => 'Crear un nuevo listado',
        'ImportCurrentList' => 'Añadir al listado actual',
        'ImportDropError' => 'Hubo un error abriendo al menos un fichero. Se recargará el listado anterior.',

        'FileOverwrite' => 'Este fichero existe. ¿Quiere sustituirlo?',

        'PanelCompact' => 'Compacto',
        'PanelReadOnly' => 'Sólo Lectura',
        'PanelForm' => 'Pestañas',

        'PanelSearchButton' => 'Descargar',
        'PanelSearchTip' => 'Buscar información relativa a la película',
        'PanelImageTipOpen' => 'Pulse en la imagen para elegir otra.',
        'PanelImageTipView' => 'Click on the picture to view it in real size.',
        'PanelImageTipMenu' => ' Click con el botón derecho para mas opciones.',
        'PanelImageTitle' => 'Seleccionar una imagen',	
        'PanelSelectFileTitle' => 'Seleccione un fichero',

        'PanelFrom' =>'From',
        'PanelTo' =>'To',

        'PanelWeb' => 'Ver la ficha en Internet',
        'PanelWebTip' => 'Ver la ficha de la película en Internet',	
        'PanelRemoveTip' => 'Eliminar la película anteriormente mencionada', 

        'PanelDateSelect' => 'Cambiar la fecha',	
        'PanelNobody' => 'Nadie',	
        'PanelUnknown' => 'Desconocido',	

        'PanelLending' => 'Préstamo',
        'PanelBorrower' => 'Prestatario',
        'PanelLendDate' => 'Fecha',
        'PanelHistory' => 'Historial',
        'PanelReturned' => 'Película devuelta',	
        'PanelReturnDate' => 'Fecha de devolución',
        'PanelLendedYes' => 'Prestada',
        'PanelLendedNo' => 'Disponible',

        'CheckUndef' => 'Either',
        'CheckYes' => 'Yes',
        'CheckNo' => 'No',

        'ToolbarAll' => 'Ver todas',	
        'ToolbarAllTooltip' => 'Ver todas las películas',	
        'ToolbarGroupBy' => 'Group by',
        'ToolbarGroupByTooltip' => 'Select the field to use to group items in list',

        'PluginsTitle' => 'Buscar una película',	
        'PluginsQuery' => 'Query',
        'PluginsFrame' => 'Sitio donde buscar ',
        'PluginsLogo' => 'Logo',
        'PluginsName' => 'Nombre',
        'PluginsAuthor' => 'Autor',
        'PluginsLang' => 'Idioma',
        'PluginsUseSite' => 'Usar sitio seleccionado para futuras búsquedas',
        
        'BorrowersTitle' => 'Configuración de los prestatarios',	
        'BorrowersList' => 'Prestatarios',	
        'BorrowersName' => 'Nombre',	
        'BorrowersEmail' => 'Correo electrónico',	
        'BorrowersAdd' => 'Añadir',	
        'BorrowersRemove' => 'Eliminar',	
        'BorrowersEdit' => 'Modificar',	
        'BorrowersTemplate' => 'Modelo de correo electrónico',	
        'BorrowersSubject' => 'Título del correo electrónico : ',	
        'BorrowersNotice1' => '%1 se sustituirá por el nombre del prestatario',	
        'BorrowersNotice2' => '%2 se sustituirá por el título de la película',	
        'BorrowersNotice3' => '%3 se sustituirá por la fecha del préstamo',	
      
        'BorrowersImportTitle' => 'Import borrowers information',
        'BorrowersImportType' => 'File format:',
        'BorrowersImportFile' => 'File:',

        'BorrowedTitle' => 'Películas prestadas',	
        'BorrowedDate' => 'Desde el',	
        
        'MailTitle' => 'Enviar un correo electrónico',	
        'MailFrom' => 'De : ',	
        'MailTo' => 'A : ',	
        'MailSubject' => 'Tema : ',
        'MailSmtpError' => 'Problema de conexión con el servidor',	
        'MailSendmailError' => 'Problema ejecutando sendmail',	

        'SearchTooltip' => 'Buscar en todas las películas',	
        'SearchTitle' => 'Búsqueda de películas',	
                
        'QueryReplaceField' => 'Field to replace',
        'QueryReplaceOld' => 'Nombre actual',	
        'QueryReplaceNew' => 'Nuevo nombre',	
        'QueryReplaceLaunch' => 'Replace',
        
        'ImportWindowTitle' => 'Elegir los campos que deben importarse',	
        'ImportViewPicture' => 'Ver la imagen',		
        'ImportSelectAll' => 'Seleccionarlo todo',	
        'ImportSelectNone' => 'No seleccionar nada',  

        'MultiSiteTitle' => 'Sitios donde buscar',
        'MultiSiteUnused' => 'Módulos no usados',
        'MultiSiteUsed' => 'Módulos a usar',
        'MultiSiteLang' => 'Usar todos los módulos españoles',
        'MultiSiteEmptyError' => 'La lista de sitios está vacía',
        'MultiSiteClear' => 'Vaciar la lista',

        'DisplayOptionsTitle' => 'Elementos a mostrar',
        'DisplayOptionsAll' => 'Seleccionarlo todo',
        'DisplayOptionsSearch' => 'Buscar',

        'GenresTitle' => 'Conversión de Géneros',
        'GenresCategoryName' => 'Género a usar',
        'GenresCategoryMembers' => 'Géneros a reemplazar',
        'GenresLoad' => 'Cargar una lista predefinida',
        'GenresExport' => 'Exportar listado a un fichero',
        'GenresModify' => 'Editar conversión',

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
