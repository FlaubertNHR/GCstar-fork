{
    package GCLang::RU;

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

        'LangName' => 'Russian',
        
        'Separator' => ': ',
        
        'Warning' => '<b>Предупреждение</b>:
        
Информация загруженная с вэб-сайтов (через плагин поиска) 
предназначена только для <b>персонального</b> использования.

Любое её распространение запрещено без
<b>соответсвующего разрешения</b> сайта.

Для того что определить какой сайт является владельцем информации 
вы можете использоватье <b>кнопку на закладке детальной информации о фильме</b>.',
        
        'AllItemsFiltered' => 'Нет фильмов удовлетворяющих вашим критериям',
        
#Installation
        'InstallDirInfo' => 'Инсталлировать в ',
        'InstallMandatory' => 'Необходимые компоненты',
        'InstallOptional' => 'Допонительные (необязательные) компоненты',
        'InstallErrorMissing' => 'Ошибка : Следующие Perl-компонеты должны быть установлены: ',
        'InstallPrompt' => 'Базовая директория для инсталляции [/usr/local]: ',
        'InstallEnd' => 'Конец инсталляции',
        'InstallNoError' => 'Без ошибок',
        'InstallLaunch' => 'Для того что бы использоватть это приложение вы можете запустить ',
        'InstallDirectory' => 'Базовая директория',
        'InstallTitle' => 'Инсталляция GCstar',
        'InstallDependencies' => 'Зависимости',
        'InstallPath' => 'Путь',
        'InstallOptions' => 'Опции',
        'InstallSelectDirectory' => 'Выберите базовую директорию для инсталляции',
        'InstallWithClean' => 'Удалить файлы найденные в директории для инсталляции',
        'InstallWithMenu' => 'Добавить GCstar tв меню Приложений',
        'InstallNoPermission' => 'Ошибка : У вас нет прав на запись в указанную директорию',
        'InstallMissingMandatory' => 'Необходимые зависмости не удовлетворены. Вы не можете проинсталлировать GCfilms пока не будут установлены зависимые компоненты.',
        'InstallMissingOptional' => 'Некоторые из дополнительных компонентов отсутствуют. Они перечислены ниже. GCfilms может быть проинсталлированн, но некоторые возможности не будут доступны.',
        'InstallMissingNone' => 'Не неудовлетворённых зависимостей. Вы можете продолжить инсталляцию GCfilms',
        'InstallOK' => 'OK',
        'InstallMissing' => 'Отсутствует',
        'InstallMissingFor' => 'Отсутствует',
        'InstallCleanDirectory' => 'Removing GCstar\'s files in directory: ',
        'InstallCopyDirectory' => 'Copying files in directory: ',
        'InstallCopyDesktop' => 'Copying desktop file in: ',

#Update
        'UpdateUseProxy' => 'Использовать прокси-сервер (или просто нажмите Enter если не нужно): ',
        'UpdateNoPermission' => 'Права записи в эту директорию отсутствуют : ',
        'UpdateNone' => 'Обновлений не найдены',
        'UpdateFileNotFound' => 'Файл не найден',

#Splash
        'SplashInit' => 'Инициализация',
        'SplashLoad' => 'Загружается',
        'SplashDisplay' => 'Displaying Collection',
        'SplashDone' => 'Всё готово',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'It seems you were using GCfilms before. What do you want to import from GCfilms to GCstar (it won\'t impact GCfilms if you still want to use it)?',
        'GCfilmsImportOptions' => 'Settings',
        'GCfilmsImportData' => 'Movies list',

#Menus
        'MenuFile' => '_Файл',
            'MenuNewList' => '_Новая коллекция',
            'MenuHistory' => '_Последние коллеции',
            'MenuLend' => 'Показать фильмы на _Руках',
            'MenuImport' => '_Импорт',	
            'MenuExport' => '_Экспорт',

        'MenuEdit'  => '_Редактирование',
            'MenuDuplicate' => '_Дублировать фильм',
            'MenuEditDeleteCurrent' => '_Удалить фильм',
            'MenuEditFields' => '_Change collection fields',
            'MenuEditLockItems' => '_Зафиксировать коллекцию',
    
        'MenuDisplay' => '_Фильтр',
            'MenuAdvancedSearch' => 'A_dvanced Search',
            'MenuViewAllItems' => 'Показать _ВСЕ фильмы',
            'MenuNoFilter' => '_Любой',
    
        'MenuConfiguration' => '_Настройки',
            'MenuDisplayOptions' => '_Отображаемая информация',
            'MenuBorrowers' => '_Должники',
            'MenuGenresConversion' => '_Преобразование жанров',
        
        'MenuBookmarks' => 'My _Collections',
            'MenuBookmarksAdd' => '_Add current collection',
            'MenuBookmarksEdit' => '_Edit bookmarked collections',

        'MenuHelp' => '_Помощь',
            'MenuHelpContent' => '_Помощь',
            'MenuBugReport' => 'Report a _bug',
            'MenuAbout' => '_О GCstar',
    
        'MenuNewWindow' => 'Показать фильм в _Новом Окне',
        
        'ContextExpandAll' => 'Expand all',
        'ContextCollapseAll' => 'Collapse all',
    
        'DialogEnterNumber' => 'Please enter value',

        'RemoveConfirm' => 'Вы действительно хотите удалить этот фильм?',
        'DefaultNewItem' => 'New item',
        'NewItemTooltip' => 'Добавить новый фильм',
        'NoItemFound' => 'Фильм не был найде. Хотите поискать на другом сайте?',
        'OpenList' => 'Пожалуйста выберите коллекцию',
        'SaveList' => 'Пожалуйста выберите куда сохранить коллекцию',
        'SaveListTooltip' => 'Сохранить текущую коллекцию',
        'SaveCurrentList' => 'Сначала укажите куда сохранить текущую коллекцию',
        'SaveUnsavedChanges' => 'There are unsaved changes in your collection. Do you want to save them?',
        'SaveDontSave' => 'Don\'t save',
        'PreferencesTooltip' => 'Установите свои предпочтения',
        'ViewTooltip' => 'Изменить отоюражение коллекции',
        'PlayTooltip' => 'Воспроизвести видео ассоциируемое с фильмом',

        'StatusSave' => 'Saving...',
        'StatusLoad' => 'Loading...',
        'StatusSearch' => 'Идёт поиск...',
        'StatusGetInfo' => 'Получается информация...',
        'StatusGetImage' => 'Получается изображение...',
                
        'SaveError' => 'Не могу сохранить список фильмов. Пожалуйста проверьте права доступа и свободное мето на диске.',
        'OpenError' => 'Не могу открыть список фильмо. Пожалуйста проверьте права доступа.',
        'OpenFormatError' => 'Не могу открыть список фильмо.',
        'ImageError' => 'Выбранная для сохранения изображение директория не верна. Пожалуйста выюерите другую.',
        'OptionsCreationError'=> 'Не могу создать файл опций: ',
        'OptionsOpenError'=> 'Не могу открыть файл опций: ',
        'OptionsSaveError'=> 'Не могу сохранить файл опций: ',
        
        'RandomTooltip' => 'Чего бы посмотреть сегодня вечером ?',
        'RandomError'=> 'У вас нет непросмотренных фильмов',
        'RandomEnd'=> 'Больше нет фильмов',
        'RandomNextTip'=> 'Следущее предложение',
        'RandomOkTip'=> 'Я согласен на этот фильм',
        
        'AboutTitle' => 'О GCstar',
        'AboutDesc' => 'Gtk2 Каталог Фиьмов',
        'AboutVersion' => 'Версия',
        'AboutTeam' => 'Команда',
        'AboutWho' => 'Tian: Руководитель проекта, Программист
Adolfo González : Программист',
        'AboutLicense' => 'Распространяется под лицензией GNU GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'Русский перевод Андрей Гуселетов',
        'AboutDesign' => 'Логотипы и вэб-дизайн : le Spektre',

        'ToolbarRandom' => 'Сегодня вечером',
        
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

        'ResultsTitle' => 'Выберите фильм',
        'ResultsNextTip' => 'искать на следующем сайте',
        'ResultsPreview' => 'Preview',
        
        'OptionsTitle' => 'Предпочтения',
        'OptionsBrowser' => 'Вэб браузер',
        'OptionsPlayer' => 'Видео проигрыватель',
        'OptionsAudio' => 'Audio player',
        'OptionsImages' => 'Директория с изображения',
        'OptionsUseRelativePaths' => 'Использовать относительные пути для изображений',
        'OptionsLayout' => 'Расположение',
        'OptionsStatus' => 'Отображать строку статуса',
        'OptionsWarning' => 'Внимание : изменения на этой вкладке не будут применыны до перезагрузки приложения.',
        'OptionsRemoveConfirm' => 'Спрашивать подтверждение перед удалением фильма',
        'OptionsAutoSave' => 'Автоматически сохранять коллекцию',
        'OptionsAutoLoad' => 'Load previous collection on startup',
        'OptionsSplash' => 'Показывать стартовый экран',
        'OptionsImagesTitle' => 'Выберите директорию',
        'OptionsProgramTitle' => 'Выберите программу',
		'OptionsPlugins' => 'Сайт с которого нужно получать данные',
		'OptionsAskPlugins' => 'Спрашивать (Все сайты)',
		'OptionsPluginsMulti' => 'Несколько сайтов',
		'OptionsPluginsMultiAsk' => 'Спрашивать (Несколько сайтов)',
		'OptionsPluginsList' => 'Задать список',
        'OptionsAskImport' => 'Выберите поля для импортирования',
		'OptionsProxy' => 'Использовать прокси',
        'OptionsLang' => 'Язык',
        'OptionsMain' => 'Основные',
        'OptionsPaths' => 'Пути',
        'OptionsInternet' => 'Интернет',
        'OptionsConveniences' => 'Возможности',
        'OptionsDisplay' => 'Отображение',
        'OptionsToolbar' => 'Панель инструментов',
        'OptionsToolbars' => {0 => 'Нет', 1 => 'Маленькая', 2 => 'Большая'},
        'OptionsToolbarPosition' => 'Позиция',
        'OptionsToolbarPositions' => {0 => 'Вверху', 1 => 'Внизу', 2 => 'Слева', 3 => 'Справа'},
        'OptionsView' => 'Вид',
        'OptionsViews' => {0 => 'Текст', 1 => 'Картинка', 2 => 'Детально'},
        'OptionsColumns' => 'Колонки',
        'OptionsMailer' => 'Почтовый сервер',
        'OptionsSMTP' => 'Сервер',
        'OptionsFrom' => 'Ваш e-mail',
        'OptionsTransform' => 'Помещать артикли в конце названия',
        'OptionsArticles' => 'Артикли (разделённые запятой)',
        'OptionsSearchStop' => 'Разрешить прерывать поиск',
        'OptionsAlwaysOriginal' => 'Использовать основной заголовок вместо оригинального, если он отсутствует',
        'OptionsHistory' => 'Размер истории',
        'OptionsClearHistory' => 'Очистить историю',
		'OptionsStyle' => 'Шкура',
        'OptionsDontAsk' => 'Больше не спрашивать',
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

        'ImagesOptionsButton' => 'Настройки',
        'ImagesOptionsTitle' => 'Настройки для списка изображений',
        'ImagesOptionsSelectColor' => 'Выберите цвет',
        'ImagesOptionsBg' => 'Фон',
        'ImagesOptionsBgPicture' => 'Выберите фоновое изображение',
        'ImagesOptionsFg'=> 'Выделение',
        'ImagesOptionsBgTooltip' => 'Изменить цвет фона',
        'ImagesOptionsFgTooltip'=> 'Изменить цвет выделения',
        'ImagesOptionsSizeLabel' => 'Размер',
        'ImagesOptionsSizeList' => {0 => 'Очень маленькое', 1 => 'Маленькое', 2 => 'Среднее', 3 => 'Большое', 4 => 'Очень большое'},
        'ImagesOptionsSizeTooltip' => 'Выберите размер изображеня',
		        
        'DetailedOptionsTitle' => 'Настройки для детализированного списка',
        'DetailedOptionsImageSize' => 'Размер изображения',
        'DetailedOptionsGroupItems' => 'Group items by',
		'DetailedOptionsFields' => 'Выберите поля для отображения',
		'DetailedOptionsMasterOption' => 'Group master is',
		'DetailedOptionsMasterGenerated' => 'Auto generated',
		'DetailedOptionsMasterOrdered' => 'Determined by',

        'ExtractButton' => 'Информация',
        'ExtractTitle' => 'Информация из видеофайла',
        'ExtractSize' => 'Размер',
        'ExtractLength' => 'Длительность (минут)',
        'ExtractType' => 'Видео формат',
        'ExtractAudioEncoding' => 'Аудиоформат',
        'ExtractImport' => 'Использовать значения',

        'FieldsListOpen' => 'Load a fields list from a file',
        'FieldsListSave' => 'Save fields list to a file',
        'FieldsListError' => 'This fields list cannot be used with this kind of collection',

        'ExportTitle' => 'Экспортировать список фильмов',
        'ExportFilter' => 'Экспортировать только показанные фильмы',
        'ExportFieldsTitle' => 'Поля для экспорта',
        'ExportFieldsTip' => 'Выберите поля которые вы хотите экспортировать',
        'ExportWithPictures' => 'Скопировать изображения в под-директорию',

        'ImportListTitle' => 'Импортировать другой список фильмоа',
        'ImportExportData' => 'Data',
        'ImportExportFile' => 'Файл',
        'ImportExportSave' => 'Пожалуйста, выберите файл',
        'ImportExportFieldsUnused' => 'Неиспользуемые поля',
        'ImportExportFieldsUsed' => 'Используемые поля',
        'ImportExportFieldsFill' => 'Добавить все',
        'ImportExportFieldsClear' => 'Удалить все',
        'ImportExportFieldsEmpty' => 'Вы должны выбрать по карйней мере одно поле',
        'ImportExportFileEmpty' => 'Вы должны указать имя файла',
        'ImportFieldsTitle' => 'Поля для экспорта',
        'ImportFieldsTip' => 'Выберите поля которые вы хотите экспортировать',
        'ImportNewList' => 'Создать новую коллекцию',
        'ImportCurrentList' => 'Добавить к текущей коллекции',
        'ImportDropError' => 'Произошла ошибка в процессе открытия, по крайней мере в одном файле. Будет загружен предыдущий список.',

        'FileOverwrite' => 'Такой файл уже сущевутует. Вы хотите перезаписать его?',

        'PanelCompact' => 'Компактно',
        'PanelReadOnly' => 'Только для чтения',
        'PanelForm' => 'Вкладки',

        'PanelSearchButton' => 'Получить информацию',
        'PanelSearchTip' => 'Искать в Инетрнет информацию по этому заголовку',
        'PanelImageTipOpen' => 'Щёлкните на картинке для выбора другой.',
        'PanelImageTipView' => 'Click on the picture to view it in real size.',
        'PanelImageTipMenu' => ' Правый щелчок - еще опции',
        'PanelImageTitle' => 'Выберите картинку',
        'PanelSelectFileTitle' => 'Выберите файл',

        'PanelFrom' =>'From',
        'PanelTo' =>'To',

        'PanelWeb' => 'Смотреть информацию',
        'PanelWebTip' => 'Посмотреть информацию в Интернет об этом фильме',
        'PanelRemoveTip' => 'Удалить текущий фильм',

        'PanelDateSelect' => 'Выберите дату',
        'PanelNobody' => 'Никто',
        'PanelUnknown' => 'Неизвестно',

        'PanelLending' => 'На руках',
        'PanelBorrower' => 'Должник',
        'PanelLendDate' => 'С ',
        'PanelHistory' => 'История',
        'PanelReturned' => 'Фильм возвращён',
        'PanelReturnDate' => 'Дата возврата',
        'PanelLendedYes' => 'Взято напрокат',
        'PanelLendedNo' => 'Доступно',

        'CheckUndef' => 'Или',
        'CheckYes' => 'Да',
        'CheckNo' => 'Нет',

        'ToolbarAll' => 'Показать все',
        'ToolbarAllTooltip' => 'Показать все фильмы',
        'ToolbarGroupBy' => 'Group by',
        'ToolbarGroupByTooltip' => 'Select the field to use to group items in list',
        
        'PluginsTitle' => 'Искать фильм',
        'PluginsQuery' => 'Query',
        'PluginsFrame' => 'Искать сайт',
        'PluginsLogo' => 'Лого',
        'PluginsName' => 'Имя',
        'PluginsAuthor' => 'Автор',
        'PluginsLang' => 'Язык',
        'PluginsUseSite' => 'Использовать выбранный сайт для последующего поиска',

        'BorrowersTitle' => 'Конфигурация должника',
        'BorrowersList' => 'Должники',
        'BorrowersName' => 'Имя',
        'BorrowersEmail' => 'E-mail',
        'BorrowersAdd' => 'Добавить',
        'BorrowersRemove' => 'Удалить',
        'BorrowersEdit' => 'Редактировать',
        'BorrowersTemplate' => 'Шаблон для почты',
        'BorrowersSubject' => 'Тема письма',
        'BorrowersNotice1' => '%1 будет заменено именем должника',
        'BorrowersNotice2' => '%2 будет заменено названием фильма',
        'BorrowersNotice3' => '%3 будет заменено датой',

        'BorrowersImportTitle' => 'Import borrowers information',
        'BorrowersImportType' => 'File format:',
        'BorrowersImportFile' => 'File:',

        'BorrowedTitle' => 'На руках',
        'BorrowedDate' => 'С ',

        'MailTitle' => 'Послать e-mail',
        'MailFrom' => 'От: ',
        'MailTo' => 'Кому: ',
        'MailSubject' => 'Тема: ',
        'MailSmtpError' => 'Проблемы в процессе присоединения к SMTP серверу',
        'MailSendmailError' => 'Проблемы при запуске sendmail',

        'SearchTooltip' => 'Искать все фильмы',
        'SearchTitle' => 'Поиск фильмов',

        'QueryReplaceField' => 'Field to replace',
        'QueryReplaceOld' => 'Текущее имя',
        'QueryReplaceNew' => 'Новое имя',
        'QueryReplaceLaunch' => 'Replace',
        
        'ImportWindowTitle' => 'Выберите поля для импортирования',
        'ImportViewPicture' => 'Посмотреть каринку',
        'ImportSelectAll' => 'Выбрать все',
        'ImportSelectNone' => 'Сбросить выбор',

        'MultiSiteTitle' => 'Использовать для поиска сайты',
        'MultiSiteUnused' => 'Неиспользуемые плагины',
        'MultiSiteUsed' => 'Использовать плагины',
        'MultiSiteLang' => 'Заполнить список Английскими плагинами',
        'MultiSiteEmptyError' => 'У вас пустой список сайтов',
        'MultiSiteClear' => 'Очистить список',
        
        'DisplayOptionsTitle' => 'Отображать',
        'DisplayOptionsAll' => 'Выбрать все',
        'DisplayOptionsSearch' => 'Кнопки поиска',

        'GenresTitle' => 'Конвертация жанров',
        'GenresCategoryName' => 'Использовать жанр',
        'GenresCategoryMembers' => 'Заменить на',
        'GenresLoad' => 'Загрузить список',
        'GenresExport' => 'Сохранить список жанров в файл',
        'GenresModify' => 'Редактировать конвертацию',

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
