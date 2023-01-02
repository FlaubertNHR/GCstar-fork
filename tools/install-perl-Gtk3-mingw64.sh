#! /usr/bin/bash

make_cmd="mingw32-make"
make_cmd="make"

make_options="-d SHELL=/usr/bin/sh"

mkdir Gtk3_Build || echo "Gtk3_Build exists"

script_dir=Gtk3_Build

#########################
# Functions
#########################
install_perl_module () {

	module=$1
	hack_function=$2

	echo "*--------------------------"
	echo "* INSTALLING $module "
	echo "*--------------------------"
	
	info=`cpanm --info $module`
	link=$(get_link $info)

	echo "Download $module"
	cd "$build_dir"
	wget -q $link 
	echo "================ $info"
	echo "Extract $module"
	filename=${info/*\///}
	echo "---------------- $filename"
	dirname=$filename
	dirname=${dirname/.tar.gz//}
	tar xzf ".$filename"

	cd ".$dirname"
	$hack_function
    cp Makefile* .. # debugging 
	ls -ltr
	echo "Building $module"
	$make_cmd $make_options
		
	echo "Installing $module"
	$make_cmd install $make_options

	cd ..
}

no_hack () {
    perl ./Makefile.PL
}

hack_makefile () {
	
	perl Makefile.PL verbose > resu.log
	cat resu.log
	grep " LIBS =>" resu.log | sed 's/ *LIBS => q\[//' | sed 's/\]//' |\
	   sed 's/-lGlib/-l:Glib.dll/' | sed 's/-lCairo/-l:Cairo.dll/' > libs.log

	libs=`sed 's/^/:nosearch /' libs.log`
	echo "======= LIBS $libs"
	cp Makefile Makefile_nolibs_$RANDOM
	perl ./Makefile.PL verbose LIBS="$libs"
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


echo "*----------------------------------------"
echo "* INSTALLING THE BUILD TOOLCHAIN "
echo "*----------------------------------------"
pacman -S --needed --noconfirm mingw-w64-x86_64-pkgconf
pacman -S --needed --noconfirm mingw-w64-x86_64-binutils mingw-w64-x86_64-gcc
pacman -S --needed --noconfirm make patch mingw-w64-x86_64-make
pacman -S --needed --noconfirm mingw-w64-x86_64-perl

pkg-config --version
mingw32-make --version
make --version
perl --version
gcc --version
ld --version

echo "*----------------------------------------"
echo "* INSTALLING NATIVE DEPENDENCIES "
echo "*----------------------------------------"

pacman -S --needed --noconfirm mingw-w64-x86_64-gobject-introspection
pacman -S --needed --noconfirm mingw-w64-x86_64-cairo
pacman -S --needed --noconfirm mingw-w64-x86_64-gtk3

echo "*----------------------------------------"
echo "* INSTALLING PERL DEPENDENCIES "
echo "*----------------------------------------"

echo "Installing App::cpanminus"

curl -s -L https://cpanmin.us | perl - App::cpanminus

ls -l /usr/lib/perl5/core_perl/Config.pm

install_perl_module 'ExtUtils::Depends' no_hack

#pacman -S --needed --noconfirm perl-ExtUtils-Depends
install_perl_module 'ExtUtils::PkgConfig' no_hack
#pacman -S --needed --noconfirm perl-ExtUtils-PkgConfig

which pkg-config
install_perl_module 'Glib' hack_makefile
exit
install_perl_module 'Cairo' hack_makefile
install_perl_module 'Glib::Object::Introspection' hack_makefile
install_perl_module 'Cairo::GObject' hack_makefile

install_perl_module 'Gtk3' no_hack


