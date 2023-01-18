
set PATH=..\usr\bin;..\usr\lib
set PERL5LIB=..\usr\lib\perl5\site_perl\5.32.1\MSWin32-x64-multi-thread;..\usr\lib;..\usr\lib\perl5\core_perl;..\usr\lib\perl5\site_perl;..\usr\lib\perl5\site_perl\5.32.1
set GI_TYPELIB_PATH=..\usr\lib\typelib
set GDK_PIXBUF_MODULEDIR=..\usr\lib\gdk-pixbuf-2.0\2.10.0\loaders\
rem set XDG_DATA_DIRS=..\usr\share
set GSETTINGS_SCHEMA_DIR=..\usr\share\glib-2.0\schemas
set
.\perl -w %*
