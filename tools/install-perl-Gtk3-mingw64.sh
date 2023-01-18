#! /usr/bin/bash
#
# script to build GCstar on Windows/MSYS2/Mingw64 environment
# 
# steps: 
#    msys2_packages : all binary packages
#    perl_dependencies : generic Perl modules to build and run GCstar
#    optional_dependencies : for a more functional GCstar
#    optional_GD_dependencies : to add statistics
#

install_step=$1

script_dir=Gtk3_Build
make_cmd="mingw32-make"
make_options="SHELL=/usr/bin/sh"

mkdir $script_dir || echo "$script_dir exists"

cd $script_dir

#########################
# Build functions
#########################
install_perl_module () {

	module=$1
	hack_function=$2
	shift
	shift

	echo "*--------------------------"
	echo "* INSTALLING $module "
	echo "*--------------------------"
	
	info=`cpanm --info $module`
	link=$(get_link $info)
	filename=${info/*\///}
	dirname=$filename
	dirname=${dirname/.tar.gz//}

	echo "Download $module from $link"
	test -f ".$filename" || wget -q $link 

	echo "Extract $module"
 	tar xzf ".$filename"

	cd ".$dirname"
	$hack_function $*

	echo "Building $module"
	$make_cmd $make_options

	echo "Building static $module"
	$make_cmd static $make_options
		
	echo "Installing $module"
	$make_cmd install $make_options

	cd ..
}

no_hack () {
    perl ./Makefile.PL
}

hack_makefile () {
  #
	# function to adapt the Perl/Gtk3 installation process to MSYS2
	#
	# goal :
	#      patch the libraries refernces to prevent linking errors
	#
	# sources :
	#      https://github.com/MaxPerl/perl-Gtk3-windows-installer
	#      https://github.com/orbital-transfer-example/perl-gtk3-starter-basic
	#      https://project-renard.github.io/doc/development/meeting-log/posts/2016/05/03/windows-build-with-msys2/
    
	perl Makefile.PL verbose $* > hack.log

	grep " LIBS =>" hack.log | sed 's/ *LIBS => \[*q\[*//' | sed 's/\]//g' | \
	    sed 's/-lGlib/-l:Glib.dll/' | sed 's/-lCairo/-l:Cairo.dll/' |\
	    #sed 's/libgd.a/libgd.dll.a/' | \
        sed 's/-lgd/-lgd/' > libs.log

	libs=`sed 's/^/:nosearch /' libs.log`
	echo "======= LIBS $libs"
	cp Makefile Makefile_nolibs_$RANDOM
	perl ./Makefile.PL $* LIBS="$libs"
	cp Makefile Makefile_libs_$RANDOM
}

get_link () {
	info=$1
	firstletter=${info:0:1}
	firsttwoletters=${info:0:2}
    #result="get_link $info $firstletter $firsttwoletters"
	echo "https://cpan.metacpan.org/authors/id/$firstletter/$firsttwoletters/$info"
}

print_welcome_page () {
	echo "Perl/Gtk3/GCstar Installer for Mingw64/MSys2 on Windows"
	echo "--------------------------------------------------------------"
}

print_welcome_page

install_msys2_packages() {
  echo "-----------------------------------------"
  echo "- INSTALLING THE BUILD TOOLCHAIN "
  echo "-----------------------------------------"
  for p in pkgconf binutils gcc make perl
  do
    pacman -S --needed --noconfirm --noprogressbar mingw-w64-x86_64-$p
  done

  echo "-----------------------------------------"
  echo "- INSTALLING NATIVE DEPENDENCIES "
  echo "-----------------------------------------"
  for p in gobject-introspection cairo gtk3 libgd
  do
    pacman -S --needed --noconfirm --noprogressbar mingw-w64-x86_64-$p
  done
}

install_perl_dependencies() {
  echo "-----------------------------------------"
  echo "- INSTALLING PERL DEPENDENCIES "
  echo "-----------------------------------------"

  echo "Installing App::cpanminus"

  curl -s -L https://cpanmin.us > cpan.tar.gz
  perl - App::cpanminus < cpan.tar.gz

  cpanm -n 'ExtUtils::Depends'
  cpanm -n 'ExtUtils::PkgConfig'

  for m in Date::Calc LWP::Simple
  do
    cpanm -n "$m"
  done

  # installation ask if external tests need to be performed
  yes n | cpanm -n "LWP::Protocol::https"

  for m in 'Glib' 'Cairo' 'Cairo' 'Glib::Object::Introspection' 'Cairo::GObject'
  do
    install_perl_module $m hack_makefile
  done

  install_perl_module 'Gtk3' no_hack
  install_perl_module 'Gtk3::SimpleList' no_hack
}

install_optional_dependencies() {

  for m in Archive::Zip Date::Calc \
           MP3::Info MP3::Tag \
	         Image::ExifTool XML::Simple JSON Locale::Codes
  do
    cpanm -n "$m"
  done
  
  # Todo : remove unused dependencies 
  for m in DateTime::Format::Strptime
  do
    cpanm -n "$m"
  done
}

install_optional_GD_dependencies() {

  install_perl_module 'GD' hack_makefile --lib_gd_path /mingw64/lib  --options "PNG"

  # prevent interactivity in JSON module installation
  export PERL_CANARY_STABILITY_NOPROMPT=1 # for JSON

  for m in GD::Text GD::Graph GD::Image GD::Simple
  do
    cpanm -n "$m"
  done
}

echo "Installation step: $install_step"
install_$install_step 
