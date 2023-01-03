#! /usr/bin/bash

make_cmd="make"
make_cmd="mingw32-make"

install_step=$1

make_options="SHELL=/usr/bin/sh"

script_dir=Gtk3_Build

mkdir $script_dir || echo "$script_dir exists"

cd $script_dir

#########################
# Functions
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

	echo "================ $info"
	filename=${info/*\///}
	echo "---------------- $filename"
	dirname=$filename
	dirname=${dirname/.tar.gz//}

	echo "Download $module"
	test -f ".$filename" || wget -q $link 

	echo "Extract $module"
 	tar xzf ".$filename"

	cd ".$dirname"
	$hack_function $*
        cp Makefile* .. # debugging 
	ls -ltr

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
        echo ================ hack_makefile options $*
    
	perl Makefile.PL verbose $* > resu.log
	grep " LIBS =>" resu.log
	grep " LIBS =>" resu.log | sed 's/ *LIBS => \[*q\[*//' | sed 's/\]//g' | tee resul.log | \
	    sed 's/-lGlib/-l:Glib.dll/' | sed 's/-lCairo/-l:Cairo.dll/' |\
	    sed 's/libgd.a/libgd.dll.a/' > libs.log

	echo "==============================================================="
	cat libs.log
	echo "==============================================================="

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
	local link="https://cpan.metacpan.org/authors/id/$firstletter/$firsttwoletters/$info"
	echo "$link"
}

print_welcome_page () {
	echo "Welcome to the Perl/Gtk3 Installer for Mingw64/MSys2 on Windows"
	echo "*--------------------------------------------------------------*"
}

print_welcome_page

install_msys2_packages() {
echo "*----------------------------------------"
echo "* INSTALLING THE BUILD TOOLCHAIN "
echo "*----------------------------------------"
pacman -S --needed --noconfirm mingw-w64-x86_64-pkgconf
pacman -S --needed --noconfirm mingw-w64-x86_64-binutils mingw-w64-x86_64-gcc
pacman -S --needed --noconfirm make patch mingw-w64-x86_64-make
pacman -S --needed --noconfirm mingw-w64-x86_64-perl

echo "*----------------------------------------"
echo "* INSTALLING NATIVE DEPENDENCIES "
echo "*----------------------------------------"

pacman -S --needed --noconfirm mingw-w64-x86_64-gobject-introspection
pacman -S --needed --noconfirm mingw-w64-x86_64-cairo
pacman -S --needed --noconfirm mingw-w64-x86_64-gtk3
pacman -S --needed --noconfirm mingw-w64-x86_64-libgd
}

install_perl_dependencies() {
echo "*----------------------------------------"
echo "* INSTALLING PERL DEPENDENCIES "
echo "*----------------------------------------"

echo "Installing App::cpanminus"

which pl2bat

#curl -s -L https://cpanmin.us | perl - App::cpanminus
curl -s -L https://cpanmin.us > cpan.tar.gz

ls -l cpan.tar.gz

perl - App::cpanminus < cpan.tar.gz

which pl2bat

cpanm -n 'ExtUtils::Depends'
cpanm -n 'ExtUtils::PkgConfig'

which pl2bat

for m in 'Path::Class' 'HTML::Entities' 'Net::HTTP' 'Net::SSL' 'Net::SSLeay' \
	 'IO::Socket::SSL' 'HTTP::Cookies::Netscape' 'HTTP::Status' 'Clone' \
	 'URI' 'HTTP::Date' 'LWP::Protocol' 'LWP::Protocol::https'
do
    echo install_perl_module "$m" no_hack
done

for m in Date::Calc LWP::Simple
do
    cpanm -n "$m"
done

yes n | cpanm -n "LWP::Protocol::https"

#install_perl_module 'Encode::Locale' no_hack

install_perl_module 'Glib' hack_makefile
install_perl_module 'Cairo' hack_makefile
install_perl_module 'Glib::Object::Introspection' hack_makefile
install_perl_module 'Cairo::GObject' hack_makefile

install_perl_module 'Gtk3' no_hack
install_perl_module 'Gtk3::SimpleList' no_hack

}

install_optional_dependencies() {

install_perl_module 'GD' hack_makefile --lib_gd_path /mingw64/lib

export PERL_CANARY_STABILITY_NOPROMPT=1 # for JSON

for m in Archive::Zip Date::Calc \
       GD::Text GD::Graph MP3::Info MP3::Tag \
	 Image::ExifTool XML::Simple JSON Locale::Codes
do
    cpanm -n "$m"
done

for m in DateTime::Format::Strptime
do
    cpanm -n "$m"
done
}

echo "____________________________________ " $install_step 
install_$install_step 
