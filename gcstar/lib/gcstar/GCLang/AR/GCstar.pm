{
    package GCLang::AR;

    use utf8;
###################################################	
#
#	This file translated by :
#		Muhammad Bashir Al-Noimi
#	Contact me:
#		webmaster@hali-sy.com
#		bashir.storm@gmail.com
#		hali83@cec.sy
#	MY Blog:
#		http://www.hali-sy.com/blog
#	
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

        'LangName' => 'Arabic عربي',
        
        'Separator' => ': ',
        
        'Warning' => '<b>تحذير</b>:
        
المعلومات التي يتم تحميلها من الإنترنت (عن طريق 
ملحقات البحث) تستعمل فقط من أجل <b>الإستعمال الشخصي</b>.

من أجل تحديد موقع الإنترنت المناسب لتحميل البيانات، بإمكانك
إستعمال <b>الزر الواقع تحت تفاصيل العنصر </b>.',

        
		'AllItemsFiltered' => 'لم يتم العثور على أي عنصر من خلال معيار البحث الذي قمت بتخصيصه',
     
#Installation
        'InstallDirInfo' => 'Installing in ',
        'InstallMandatory' => 'Mandatory components',
        'InstallOptional' => 'Optional Components',
        'InstallErrorMissing' => 'Error : Following Perl components have to be installed: ',
        'InstallPrompt' => 'Base directory for installation [/usr/local]: ',
        'InstallEnd' => 'End of the installation',
        'InstallNoError' => 'No error',
        'InstallLaunch' => 'To use this application, one can launch ',
        'InstallDirectory' => 'Base directory',
        'InstallTitle' => 'GCstar installation',
        'InstallDependencies' => 'Dependencies',
        'InstallPath' => 'Path',
        'InstallOptions' => 'Options',
        'InstallSelectDirectory' => 'Select base directory for the installation',
        'InstallWithClean' => 'Remove files found in installation directory',
        'InstallWithMenu' => 'Add GCstar to Applications menu',
        'InstallNoPermission' => 'Error: You don\'t have permission to write in the selected directory',
        'InstallMissingMandatory' => 'Mandatory dependencies are missing. You won\'t be able to install GCstar until they have been added to your system.',
        'InstallMissingOptional' => 'Some optional dependencies are missing. There are listed under. GCstar may be installed but some features won\'t be available.',
        'InstallMissingNone' => 'There are no missing dependency. You may continue and install GCstar.',
        'InstallOK' => 'OK',
        'InstallMissing' => 'Missing',
        'InstallMissingFor' => 'Missing for',
        'InstallCleanDirectory' => 'Removing GCstar\'s files in directory: ',
        'InstallCopyDirectory' => 'Copying files in directory: ',
        'InstallCopyDesktop' => 'Copying desktop file in: ',


#Update
		'UpdateUseProxy' => 'البروكسي الذي سيتم إستعماله (قم بالنقر على Enter في حال عدم وجود بروكسي): ',
		'UpdateNoPermission' => 'لا توجد سماحية للكتابة ضمن هذا المجلّد ',
        'UpdateNone' => 'لم يتم العثور على تحديث جديد',
        'UpdateFileNotFound' => 'لم يتم العثور على الملف',

#Splash
        'SplashInit' => 'تهيئة',
        'SplashLoad' => 'تحميل المجموعات',
        'SplashDisplay' => 'عرض المجموعات',
        'SplashSort' => 'Sorting Collection',
        'SplashDone' => 'جاهز',

#Import from GCfilms
        'GCfilmsImportQuestion' => 'It seems you were using GCfilms before. What do you want to import from GCfilms to GCstar (it won\'t impact GCfilms if you still want to use it)?',
        'GCfilmsImportOptions' => 'Settings',
        'GCfilmsImportData' => 'Movies list',

#Menus
        'MenuFile' => '_ملف',
            'MenuNewList' => '_مجموعة جديدة',
            'MenuHistory' => '_المجموعات السابقة',
            'MenuLend' => 'إظهار العناصر _المستعرضة سابقاً',
            'MenuImport' => '_إستيراد',	
            'MenuExport' => '_تصدير',
    
        'MenuEdit'  => '_تحرير',
            'MenuDuplicate' => 'مضاعفة العنصر',
            'MenuEditDeleteCurrent' => '_حذف العنصر',
            'MenuEditFields' => '_تغيير حقول المجموعة',
            'MenuEditLockItems' => '_إقفال المجموعة',
    
        'MenuDisplay' => 'ت_صفية',
            'MenuSavedSearches' => 'Saved searches',
                'MenuSavedSearchesSave' => 'Save current search',
                'MenuSavedSearchesEdit' => 'Modify saved searches',
            'MenuAdvancedSearch' => 'ب_حث متقدّم',
            'MenuViewAllItems' => 'عرض _كل العناصر',
            'MenuNoFilter' => '_أي شيء',
    
        'MenuConfiguration' => '_إعدادات',
            'MenuDisplayOptions' => '_المعلومات المعروضة',
            'MenuBorrowers' => '_إستعارة',
            'MenuToolbarConfiguration' => '_Toolbar controls',
            'MenuGenresConversion' => 'نم_ط التحويل',
        
        'MenuBookmarks' => '_مجموعاتي',
            'MenuBookmarksAdd' => '_أضف الجموعة الحالية',
            'MenuBookmarksEdit' => '_تحرير مجموعاتي',

        'MenuHelp' => '_مساعدة',
            'MenuHelpContent' => '_المحتوى',
            'MenuAllPlugins' => 'عرض الملحقات',
            'MenuBugReport' => 'الإبلاغ عن خطأ',
            'MenuAbout' => '_حول GCstar',
    
        'MenuNewWindow' => 'عرض العنصر بنافذة _جديدة',
        
        'ContextExpandAll' => 'توسيع الكل',
        'ContextCollapseAll' => 'طي الكل',
        'ContextChooseImage' => 'Choose _Image',
        'ContextOpenWith' => 'Open Wit_h',
        'ContextImageEditor' => 'Image Editor',
        'ContextImgFront' => 'Front',
        'ContextImgBack' => 'Back',
        
        'DialogEnterNumber' => 'قم بإدخال قيمة',

        'RemoveConfirm' => 'هل أنت متأكد من حذف هذا العنصر؟',
        'DefaultNewItem' => 'عنصر جديد',
        'NewItemTooltip' => 'إضافة عنصر جديد',
		'NoItemFound' => 'لم يتم العثور على أي شيء. هل تود البحث ضمن موقع آخر؟',
        'OpenList' => 'قم بتحديد مجموعة',
		'SaveList' => 'قم بتحديد مسار حفظ المجموعة',
        'SaveListTooltip' => 'حفظ المجموعة الحالية',
		'SaveCurrentList' => 'أتريد حفظ المجموعة الحالية؟',
        'SaveUnsavedChanges' => 'توجد بعض التعديلات على مجموعتك لم تُحفظ. هل تريد حفظ التعديلات؟',
        'SaveDontSave' => 'لا تحفظ',
        'PreferencesTooltip' => 'تفضيلات البرنامج',
        'ViewTooltip' => 'تغيير عرض المجموعة',
		'PlayTooltip' => 'قراءة ملف الفيديو المرتبط بالعنصر',
        'PlayFileNotFound' => 'File to launch was not found in this location:',
        'PlayRetry' => 'Retry',

        'StatusSave' => 'الحفظ جاري...',
        'StatusLoad' => 'التحميل جاري...',
        'StatusSearch' => 'البحث جاري...',
        'StatusGetInfo' => 'الحصول على المعلومات...',
        'StatusGetImage' => 'الحصول على الصورة...',
                
		'SaveError' => 'غير قادر على حفظ قائمة العناصر. من فضلك قم بفحص سماحيات الكتابة على القرص',
        'OpenError' => 'غير قادر على فتح قائمة العناصر. من فضلك قم بفحص سماحيات القرص',
		'OpenFormatError' => 'غير قادر على فتح قائمة العناصر. تأكد من صحة التنسيق',
        'OpenVersionWarning' => 'Collection was created with a more recent version of GCstar. If you save it, you may loose some data.',
        'OpenVersionQuestion' => 'Do you still want to continue?',
		'ImageError' => 'المسار المحدّد من أجل حفظ الصوّر غير صالح. من فضلك قم بتحديد مسار آخر',
        'OptionsCreationError'=> 'غير قادر على إنشاء ملف الخيارات: ',
        'OptionsOpenError'=> 'غير قادر على فتح ملف الخيارات: ',
        'OptionsSaveError'=> 'غير قادر على حفظ ملف الخيارات: ',
        'ErrorModelNotFound' => 'Model not found: ',
        'ErrorModelUserDir' => 'User defined models are in: ',
        
        'RandomTooltip' => 'ما الذي ترغب برؤيته هذا المساء؟',
        'RandomError'=> 'لم يتم تحديد أي عنصر',
        'RandomEnd'=> 'لا توجد عناصر أكثر من ذلك',
        'RandomNextTip'=> 'الإقتراح التالي',
        'RandomOkTip'=> 'قبول هذا العنصر',
        
        'AboutTitle' => 'حول GCstar',
        'AboutDesc' => 'لإدارة المجموعات',
        'AboutVersion' => 'إصدار',
        'AboutTeam' => 'فريق',
        'AboutWho' => 'مدير المشروع، مبرمج: Christian Jodar (Tian)
مبرمج: Nyall Dawson (Zombiepig)
مبرمج: TPF
مبرمج: Adolfo González
',
        'AboutLicense' => 'المشروع تم تطويره و توزيعه وفق رخصة البرامج مفتوحة المصدر GPL
Logos Copyright le Spektre
http://le-spektre.org',
        'AboutTranslation' => 'دعم اللغة العربية: محمد بشير النعيمي 
http://www.hali-sy.com/blog
webmaster@hali-sy.com
bashir.storm@gmail.com
hali83@cec.sy',
        'AboutDesign' => 'تم أنجاز الشعار و تصميم الويب من قبل le Spektre',

        'ToolbarRandom' => 'هذه اللّيلة',

        'UnsavedCollection' => 'Unsaved Collection',
        'ModelsSelect' => 'حدّد نوع المجموعة',
        'ModelsPersonal' => 'نماذج شخصية',
        'ModelsDefault' => 'نماذج إفتراضية',
        'ModelsList' => 'تعريف المجموعة',
        'ModelSettings' => 'إعدادات المجموعة',
        'ModelNewType' => 'نوع مجموعة جديد',
        'ModelName' => 'إسم نوع المجموعة: ',
		'ModelFields' => 'Fields',
		'ModelOptions'	=> 'Options',
		'ModelFilters'	=> 'Filters',
        'ModelNewField' => 'حقل جديد',
        'ModelFieldInformation' => 'معلومات',
        'ModelFieldName' => 'تسمية:',
        'ModelFieldType' => 'نوع:',
        'ModelFieldGroup' => 'مجموعة:',
        'ModelFieldValues' => 'القيم',
        'ModelFieldInit' => 'إفتراضي:',
        'ModelFieldMin' => 'الحد الأدنى:',
        'ModelFieldMax' => 'الحد الأعلى:',
        'ModelFieldList' => 'قائمة القيم:',
        'ModelFieldListLegend' => '<i>كل قيمة تفصل عن الأخرى بفاصلة</i>',
        'ModelFieldDisplayAs' => 'Display as:',
        'ModelFieldDisplayAsText' => 'Text',
        'ModelFieldDisplayAsGraphical' => 'Rating Control',
        'ModelFieldTypeShortText' => 'نص قصير',
        'ModelFieldTypeLongText' => 'نص طويل',
        'ModelFieldTypeYesNo' => 'نعم/لا',
        'ModelFieldTypeNumber' => 'عدد',
        'ModelFieldTypeDate' => 'تاريخ',
        'ModelFieldTypeOptions' => 'قائمة قيم ذات تعريف مسبق',
        'ModelFieldTypeImage' => 'صورة',
        'ModelFieldTypeSingleList' => 'قائمة بسيطة',
        'ModelFieldTypeFile' => 'ملف',
        'ModelFieldTypeFormatted' => 'يعتمد على الحقول الأخرى',
        'ModelFieldParameters' => 'وسائط',
        'ModelFieldHasHistory' => 'إستعمل المحفوظات',
        'ModelFieldFlat' => 'عرض ضمن صفّ واحد',
        'ModelFieldStep' => 'خطوة الزيادة:',
        'ModelFieldFileFormat' => 'تنسيق الملف:',
        'ModelFieldFileFile' => 'ملف بسيط',
        'ModelFieldFileImage' => 'صورة',
        'ModelFieldFileVideo' => 'فيديو',
        'ModelFieldFileAudio' => 'صوت',
        'ModelFieldFileProgram' => 'برنامج',
        'ModelFieldFileUrl' => 'رابط',
        'ModelOptionsFields' => 'حقول للأستعمال',
        'ModelOptionsFieldsAuto' => 'تلقائي',
        'ModelOptionsFieldsNone' => 'لا شيء',
        'ModelOptionsFieldsTitle' => 'حسب العنوان',
        'ModelOptionsFieldsId' => 'حسب المعرّف',
        'ModelOptionsFieldsCover' => 'حسب الغلاف',
        'ModelOptionsFieldsPlay' => 'من أجل زر القراءة',
        'ModelCollectionSettings' => 'إعدادات المجموعة',
        'ModelCollectionSettingsLending' => 'لا يمكن إعارة العناصر',
        'ModelCollectionSettingsTagging' => 'Items can be tagged',
        'ModelFilterActivated' => 'ضمن أن يكون ضمن صندوق البحث',
        'ModelFilterComparison' => 'مقارنة',
        'ModelFilterContain' => 'يحتوي',
        'ModelFilterDoesNotContain' => 'Does not contain',
        'ModelFilterRegexp' => 'Regular expression',
        'ModelFilterRange' => 'مجال',
        'ModelFilterNumeric' => 'المقارنة عددية',
        'ModelFilterQuick' => 'إنشاء تصفية سريعة',
        'ModelTooltipName' => 'إستعمل إسماً من أجل إعادة إستعمال هذا النموذج لمجموعات أخرى. في حال كان فارغاً، الإعدادات سيتم تخزينها مباشرة
ضمن ملف المجموعة نفسه',
        'ModelTooltipLabel' => 'إسم الحقل كما سيتم إظهاره',
        'ModelTooltipGroup' => 'يستعمل من أجل تجميع الحقول. جميع العناصر التي لا تحتوي على قيم سيتم تجميعها ضمن مجموعة إفتراضية',
        'ModelTooltipHistory' => 'القيم المدخلة سابقاً سيتم تخزينها ضمن قائمة مرتبطة بالحقل',
        'ModelTooltipFormat' => 'تستعمل هذه الصيغة لتخصيص طريقة فتح الملف بإستعمال زر القراءة',
        'ModelTooltipLending' => 'سيتم إضافة بعض الحقول من أجل إدارة الإستعارة',
        'ModelTooltipTagging' => 'This will add some fields to manage tags',
        'ModelTooltipNumeric' => 'سيتم معاملة جميع المقارنات على أنها أعداد',
        'ModelTooltipQuick' => 'سيتم إضافة قائمة فرعية ضمن قائمة التصفية',
        
        'ResultsTitle' => 'حدد عنصر',
        'ResultsNextTip' => 'البحث ضمن الموقع',
        'ResultsPreview' => 'معاينة',
        'ResultsInfo' => 'You can add multiple items to the collection by holding down the Ctrl or the Shift key and selecting them',
        
        'OptionsTitle' => 'التفضيلات',
		'OptionsExpertMode' => 'Expert Mode',
        'OptionsPrograms' => 'Specify applications to use for different media, leave blank to use system defaults',
        'OptionsBrowser' => 'متصفّح الإنترنت',
        'OptionsPlayer' => 'قارئ الفيديو',
        'OptionsAudio' => 'قارئ الصوت',
        'OptionsImageEditor' => 'Image Editor',
        'OptionsCdDevice' => 'CD device',
        'OptionsImages' => 'مجلد الصوّر',
        'OptionsUseRelativePaths' => 'إستعمل المسارات المحليّة من أجل الصوّر',
        'OptionsLayout' => 'تخطيط العرض',
        'OptionsStatus' => 'عرض شريط الحالة',
        'OptionsUseStars' => 'Use stars to display ratings',
        'OptionsWarning' => 'تحذير: جميع التعديلات ستظهر عند إعادة تشغيل البرنامج، و لن تظهر مباشرة الآن',
        'OptionsRemoveConfirm' => 'أظهر رسالة تأكيد حذف العنصر',
        'OptionsAutoSave' => 'حفظ المجموعة بشكل تلقائي',
        'OptionsAutoLoad' => 'فتح المجموعة السابقة عند بدء تشغيل البرنامج',
        'OptionsSplash' => 'عرض الشاشة الترحيبية',
        'OptionsTearoffMenus' => 'Enable tear-off menus',
        'OptionsSpellCheck' => 'Use spelling checker for long text fields',
        'OptionsProgramTitle' => 'حدد البرنامج الذي سيتم إستعماله',
		'OptionsPlugins' => 'الموقع الذي سيتم جلب البيانات منه',
		'OptionsAskPlugins' => 'Ask (جميع المواقع)',
		'OptionsPluginsMulti' => 'عدد معيّن من المواقع',
		'OptionsPluginsMultiAsk' => 'Ask (عدد معين من المواقع)',
		'OptionsPluginsList' => 'تخصيص قائمة المواقع',
        'OptionsAskImport' => 'حدد الحقول التي سيتم إستيرادها',
		'OptionsProxy' => 'إستعمل البروكسي',
		'OptionsCookieJar' => 'Use this cookie jar file',
        'OptionsLang' => 'لغة',
        'OptionsMain' => 'عام',
        'OptionsPaths' => 'مسارات',
        'OptionsInternet' => 'إنترنت',
        'OptionsConveniences' => 'ميّزات',
        'OptionsDisplay' => 'عرض',
        'OptionsToolbar' => 'شريط الأدوات',
        'OptionsToolbars' => {0 => 'بلا', 1 => 'صغير', 2 => 'كبير'},
        'OptionsToolbarPosition' => 'توضّع',
        'OptionsToolbarPositions' => {0 => 'في الأعلى', 1 => 'في الأسفل', 2 => 'في اليسار', 3 => 'في اليمين'},
        'OptionsExpandersMode' => 'Expanders too long',
        'OptionsExpandersModes' => {'asis' => 'Do nothing', 'cut' => 'Cut', 'wrap' => 'Line wrap'},
        'OptionsDateFormat' => 'Date Format',
        'OptionsDateFormatTooltip' => 'Format is the one used by strftime(3). Default is %d/%m/%Y',
        'OptionsView' => 'قائمة العناصر',
        'OptionsViews' => {0 => 'نص', 1 => 'صورة', 2 => 'تفاصيل'},
        'OptionsColumns' => 'أعمدة',
        'OptionsMailer' => 'إرسال البريد الإلكتروني بواسطة',
        'OptionsSMTP' => 'الملقم',
        'OptionsFrom' => 'عنوان بريدك الإلكتروني',

        'OptionsTransform' => 'وضع الشرح التوصيفي بنهاية العناوين',
        'OptionsArticles' => 'الشرح التوصيفي (كل توصيف مفصول عن الآخر بفاصلة)',
        'OptionsSearchStop' => 'السماح بإحباط عملية البحث',
        'OptionsBigPics' => 'Use big pictures when available',

        'OptionsAlwaysOriginal' => 'استعمل العنوان الرئيسي كعنوان أصلي إن لم يتم تخصيصه',
        'OptionsRestoreAccelerators' => 'Restore accelerators',
        'OptionsHistory' => 'حجم المحفوظات',
        'OptionsClearHistory' => 'مسح المحفوظات',
		'OptionsStyle' => 'مظهرية العرض',
        'OptionsDontAsk' => 'لا تسألني مرة أخرى',
        'OptionsPathProgramsGroup' => 'تطبيقات',
        'OptionsProgramsSystem' => 'Use programs defined by system',
        'OptionsProgramsUser' => 'Use specified programs',
        'OptionsProgramsSet' => 'Set programs',
        'OptionsPathImagesGroup' => 'صور',
        'OptionsInternetDataGroup' => 'استيراد البيانات',
        'OptionsInternetSettingsGroup' => 'إعدادات',
        'OptionsDisplayInformationGroup' => 'عرض المعلومات',

        'OptionsDisplayArticlesGroup' => 'شرح توصيفي',
        'OptionsImagesDisplayGroup' => 'عرض',
        'OptionsImagesStyleGroup' => 'نمط',
        'OptionsDetailedPreferencesGroup' => 'تفضيلات',
#0
        'OptionsFeaturesConveniencesGroup' => 'وسائل الراحة',
        'OptionsPicturesFormat' => 'البادئة التي ستستعمل للصوّر',
        'OptionsPicturesFormatInternal' => 'gcstar__',
        'OptionsPicturesFormatTitle' => 'عنوان أو اسم العنصر المرتبط',
        'OptionsPicturesWorkingDir' => '%WORKING_DIR% or . will be replaced with collection directory (use only on beginning of path)',
        'OptionsPicturesFileBase' => '%FILE_BASE% will be replaced by collection file name without suffix (.gcs)',
        'OptionsPicturesWorkingDirError' => '%WORKING_DIR% could only be used on the beginning of the path for pictures',
        'OptionsConfigureMailers' => 'تهيئة برامج البريد الإلكتروني',

        'ImagesOptionsButton' => 'إعدادات',
        'ImagesOptionsTitle' => 'إعدادات قائمة الصوّر',
        'ImagesOptionsSelectColor' => 'حدد لون',
        'ImagesOptionsUseOverlays' => 'Use image overlays',
        'ImagesOptionsBg' => 'خلفية',
        'ImagesOptionsBgPicture' => 'إستعمل صورة الخلفية',
        'ImagesOptionsFg'=> 'تحديد',
        'ImagesOptionsBgTooltip' => 'تغيير لون الخلفية',
        'ImagesOptionsFgTooltip'=> 'تغيير لون التحديد',
        'ImagesOptionsResizeImgList' => 'Automatically change number of columns',
        'ImagesOptionsSizeLabel' => 'حجم',
        'ImagesOptionsSizeList' => {0 => 'صغير جداً', 1 => 'صغير', 2 => 'متوسط', 3 => 'كبير', 4 => 'كبير جداً'},
        'ImagesOptionsSizeTooltip' => 'حدد حجم الصورة',
		        
        'DetailedOptionsTitle' => 'إعدادات قائمة تفاصيل',
        'DetailedOptionsImageSize' => 'قياس الصوّر',
        'DetailedOptionsGroupItems' => 'تجميع العناصر عن طريق',
        'DetailedOptionsSecondarySort' => 'Sort field for children',
		'DetailedOptionsFields' => 'حدد التي الحقول التي سيتم عرضها',
        'DetailedOptionsGroupedFirst' => 'Keep together orphaned items',
        'DetailedOptionsAddCount' => 'Add number of elements on categories',

        'ExtractButton' => 'معلومات',
        'ExtractTitle' => 'معلومات الملف',
        'ExtractImport' => 'إستعمل القيم',

        'FieldsListOpen' => 'فتح قائمة الحقول من ملف',
        'FieldsListSave' => 'حفظ قائمة الحقول لملف',
        'FieldsListError' => 'لا يمكن إستعمال قائمة الحقول مع هذا النوع من المجموعات',
        'FieldsListIgnore' => '--- Ignore',

        'ExportTitle' => 'تصدير قائمة العناصر',
        'ExportFilter' => 'تصدير العناصر المعروضة فقط',
        'ExportFieldsTitle' => 'حقول سيتم تصديرها',
        'ExportFieldsTip' => 'حدد الحقول التي تود تصديرها',
        'ExportWithPictures' => 'نسخ الصّور لمجلّد فرعي',
        'ExportSortBy' => 'Sort by',
        'ExportOrder' => 'Order',

        'ImportListTitle' => 'إستيراد قائمة عناصر أخرى',
        'ImportExportData' => 'بيانات',
        'ImportExportFile' => 'ملف',
        'ImportExportFieldsUnused' => 'حقول عير مستعملة',
        'ImportExportFieldsUsed' => 'حقول مستعملة',
        'ImportExportFieldsFill' => 'إضافة الكل',
        'ImportExportFieldsClear' => 'إزالة الكل',
        'ImportExportFieldsEmpty' => 'يجب تحديد حقل واحد على الأقل',
        'ImportExportFileEmpty' => 'يجب تخصيص إسم الملف',
        'ImportFieldsTitle' => 'حقول سيتم إستيرادها',
        'ImportFieldsTip' => 'حدد الحقول التي تريد إستيرادها',
        'ImportNewList' => 'إنشاء مجموعة جديدة',
        'ImportCurrentList' => 'إضافة للمجموعة الحالية',
        'ImportDropError' => 'حدث خطأ أثناء فتح الملف. القائمة السابقة سيعاد تحميلها من جديد',
		'ImportGenerateId' => 'إنشاء رقم معرّف من أجل كل عنصر',

        'FileChooserOpenFile' => 'قم بتحديد ملف ليتم إستعاله',
        'FileChooserDirectory' => 'Directory',
        'FileChooserOpenDirectory' => 'حدد مجلد',
        'FileChooserOverwrite' => 'الملف موجود مسبقاً. هل تود إستبداله؟',

        #Some default panels
        'PanelCompact' => 'مدمج',
        'PanelReadOnly' => 'للقراءة فقط',
        'PanelForm' => 'صفحات',

        'PanelSearchButton' => 'جلب المعلومات',
        'PanelSearchTip' => 'البحث بالإنترنت عن المعلومات التي تحمل هذا الإسم',
        'PanelImageTipOpen' => 'إنقر على الصورة من أجل تحديد واحدة أخرى ',
        'PanelImageTipView' => ' إنقر على الصورة من أجل مشاهدة القياس الأصلي',
        'PanelImageTipMenu' => ' إنقر على الزر الأيمن للفأرة من أجل مزيد من الخيارات',
        'PanelImageTitle' => 'حدد صورة',
        'PanelImageNoImage' => 'لا توجد صورة',
        'PanelSelectFileTitle' => 'حدد ملف',
        'PanelRestoreDefault' => 'Restore default',

        'PanelFrom' =>'من',
        'PanelTo' =>'إلى',

        'PanelWeb' => 'عرض المعلومات',
        'PanelWebTip' => 'عرض المعلومات من الإنترنت حول هذا العنصر',
        'PanelRemoveTip' => 'حذف العنصر الحالي',

        'PanelDateSelect' => 'حدد التاريخ',
        'PanelNobody' => 'لا أحد',
        'PanelUnknown' => 'غير معروف',
        'PanelAdded' => 'إضافة التاريخ',
        'PanelRating' => 'تقييم',
        'PanelLocation' => 'المكان',

        'PanelLending' => 'إعارة',
        'PanelBorrower' => 'مستعير',

        'PanelLendDate' => 'تاريخ الإعارة',
        'PanelHistory' => 'تاريخ الإعارة',
        'PanelReturned' => 'عنصر مُعاد',
        'PanelReturnDate' => 'تاريخ الإعادة',
        'PanelLendedYes' => 'مُعار',
        'PanelLendedNo' => 'متاح',

        'PanelTags' => 'Tags',
        'PanelFavourite' => 'Favourite',
        'TagsAssigned' => 'Assigned Tags', 

        'PanelUser' => 'User fields',

        'CheckUndef' => 'اما',
        'CheckYes' => 'نعم',
        'CheckNo' => 'لا',

        'ToolbarAll' => 'عرض الكل',
        'ToolbarAllTooltip' => 'عرض كل العناصر',
        'ToolbarGroupBy' => 'تجميع حسب',
        'ToolbarGroupByTooltip' => 'حدد الحقل الذي سيستعمل من أجل تجميع عناصر القائمة',
        'ToolbarQuickSearch' => 'Quick search',
        'ToolbarQuickSearchLabel' => 'Search',
        'ToolbarQuickSearchTooltip' => 'Select the field to search in. Enter the search terms and press Enter',
        'ToolbarSeparator' => ' Separator',

        'PluginsTitle' => 'البحث عن عنصر',
        'PluginsQuery' => 'إستعلام',
        'PluginsFrame' => 'موقع البحث',
        'PluginsLogo' => 'الشعار',
        'PluginsName' => 'الإسم',
        'PluginsSearchFields' => 'حقول البحث',
        'PluginsAuthor' => 'المؤلف',
        'PluginsLang' => 'اللغة',
        'PluginsUseSite' => 'أستخدم الموقع المحدّد من أجل عمليات البحث المستقبلية',

        'BorrowersTitle' => 'إعدادات الإستعارة',
        'BorrowersList' => 'المستعيرون',
        'BorrowersName' => 'إسم',
        'BorrowersEmail' => 'بريد إلكتروني',
        'BorrowersAdd' => 'إضافة',
        'BorrowersRemove' => 'إزالة',
        'BorrowersEdit' => 'تحرير',
        'BorrowersTemplate' => 'قالب البريد',
        'BorrowersSubject' => 'عنوان الرسالة',
        'BorrowersNotice1' => '%1 سيتم إستبداله بإسم المستعير',
        'BorrowersNotice2' => '%2 سيتم إستبداله بعنوان العنصر',
        'BorrowersNotice3' => '%3 سيتم إستبداله بتاريخ الإستعارة',

        'BorrowersImportTitle' => 'إستيراد معلومات المستعيرين',
        'BorrowersImportType' => 'تنسيق الملف:',
        'BorrowersImportFile' => 'ملف:',

        'BorrowedTitle' => 'عناصر مُعارة',
        'BorrowedDate' => 'منذ',
        'BorrowedDisplayInPanel' => 'Show item in main window',

        'MailTitle' => 'إرسال رسالة إلكترونية',
        'MailFrom' => 'من: ',
        'MailTo' => 'إلى: ',
        'MailSubject' => 'عنوان الرسالة: ',
        'MailSmtpError' => 'حدث خطأ لدى محاولة الإتصال بملقم SMTP',
        'MailSendmailError' => 'حدث خطأ لدى محاولة الإتصال بواسطة Sendmail',

        'SearchTooltip' => 'البحث بعن عنصر',
        'SearchTitle' => 'البحث عن عنصر',

        'QueryReplaceField' => 'حقل سيتم إستبداله',
        'QueryReplaceOld' => 'القيمة الحالية',
        'QueryReplaceNew' => 'قيمة جديدة',
        'QueryReplaceLaunch' => 'إستبدال',
        
        'ImportWindowTitle' => 'حدد الحقول التي سيتم إستيرادها',
        'ImportViewPicture' => 'عرض الصورة',
        'ImportSelectAll' => 'تحديد الكل',
        'ImportSelectNone' => 'إلغاء التحديد',

        'MultiSiteTitle' => 'مواقع سيتم إستعمالها في عمليات البحث',
        'MultiSiteUnused' => 'ملحقات غير مستعملة',
        'MultiSiteUsed' => 'ملحقات مستعملة',
        'MultiSiteLang' => 'قم بتعبئة القائمة بالملحقات العربية',
        'MultiSiteEmptyError' => 'لديك قائمة مواقع فارغة',
        'MultiSiteClear' => 'مسح القائمة',
        
        'DisplayOptionsTitle' => 'عناصر سيتم عرضها',
        'DisplayOptionsAll' => 'تحديد الكل',
        'DisplayOptionsSearch' => 'زر البحث',

        'GenresTitle' => 'نوع التحويل',
        'GenresCategoryName' => 'نوع سيتمل استعماله',
        'GenresCategoryMembers' => 'نوع سيتم استبداله',
        'GenresLoad' => 'فتح قائمة',
        'GenresExport' => 'حفظ القائمة لملف',
        'GenresModify' => 'تحرير التحويل',

        'PropertiesName' => 'إسم المجموعة',
        'PropertiesLang' => 'Language code',
        'PropertiesOwner' => 'المالك',
        'PropertiesEmail' => 'بريد إلكتروني',
        'PropertiesDescription' => 'الوصف',
        'PropertiesFile' => 'معلومات الملف',
        'PropertiesFilePath' => 'مسار كامل',
        'PropertiesItemsNumber' => 'عدد المرات',
        'PropertiesFileSize' => 'حجم',
        'PropertiesFileSizeSymbols' => ['بايت', 'كيلوبايت', 'ميغابايت', 'جيجابايت', 'تيرابايت', 'PB', 'EB', 'ZB', 'YB'],
        'PropertiesCollection' => 'خصائص المجموعة',
        'PropertiesDefaultPicture' => 'Default picture',

        'MailProgramsTitle' => 'برامج من أجل إرسال البريد الإلكتروني',
        'MailProgramsName' => 'الإسم',
        'MailProgramsCommand' => 'سطر الأوامر',
        'MailProgramsRestore' => 'أستعادة الإفتراضيات',
        'MailProgramsAdd' => 'إضافة برنامج',
        'MailProgramsInstructions' => 'في سطر الأوامر، البدائل التالية تقوم بـ:
  %f يتم إستبدالها بعنوان البريد الإلكتروني للمستخدم.
 %t يتم إستبدالها بعنوان البريد الإلكتروني للمستقبل.
 %s يتم إستبدالها بعنوان الرسالة.
 %b يتم إستبدالها بنص الرسالة.',

        'BookmarksBookmarks' => 'إشارات مرجعية',
        'BookmarksFolder' => 'مجلدات',
        'BookmarksLabel' => 'تسمية',
        'BookmarksPath' => 'مسار',
        'BookmarksNewFolder' => 'مجلد جديد',

        'AdvancedSearchType' => 'نوع البحث',
        'AdvancedSearchTypeAnd' => 'مطابقة كل المعايير',
        'AdvancedSearchTypeOr' => 'مطايقة معيار واحد على الأقل',
        'AdvancedSearchCriteria' => 'المعيار',
        'AdvancedSearchAnyField' => 'Any field',
        'AdvancedSearchSaveTitle' => 'Save search',
        'AdvancedSearchSaveName' => 'Name',
        'AdvancedSearchSaveOverwrite' => 'A saved search already exists with that name. Please use a different one.',
        'AdvancedSearchUseCase' => 'Case sensitive',
        'AdvancedSearchIgnoreDiacritics' => 'Ignore accents and other diacritics',
 
        'BugReportSubject' => 'Bug report generated from GCstar',
        'BugReportVersion' => 'Version',
        'BugReportPlatform' => 'Operating system',
        'BugReportMessage' => 'Error message',
        'BugReportInformation' => 'Additional information',
    );
}
1;
