#! /usr/bin/bash

make_cmd="mingw32-make"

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

	echo "perl Makefile.PL"
	cd ".$dirname"
	$hack_function

	echo "Building $module"
	$make_cmd 
		
	echo "Installing $module"
	$make_cmd install

	cd ..
}

no_hack () {
    perl ./Makefile.PL
}

install_prereq_module () {

	module=$1

	echo "*----------------------------------------"
	echo "* INSTALLING $module "
	echo "*----------------------------------------"

	info=`cpanm --info $module`

	link=$(get_link $info)

	echo "Download $module"
	cd $build_dir
	wget -q $link 
	
	echo "Extract $module"
	filename=${info/.*\///}
	dirname=$filename
	echo $filename
	dirname=${filename/\.tar\.gz//}
    tar xzf $filename
	echo "Hacking Makefile.PL"
	cd "$build_dir/$dirname"
	$hack_function
	echo "Hack completed    [OK]"
	
	echo "Building $module"
	$make_cmd

	echo "Building static $module"
    $make_cmd static 
		
	echo "Installing $module"
	$make_cmd install
}

hack_makefile () {
	
	perl Makefile.PL verbose > resu.log
	cat resu.log
	grep " LIBS =>" resu.log | sed 's/ *LIBS => q\[//' | sed 's/\]//' |\
	   sed 's/-lGlib/-l:Glib.dll/' | sed 's/-lCairo/-l:Cairo.dll/' > libs.log
	echo "=============== libs.log"
	cat libs.log

	libs=`sed 's/^/:nosearch /' libs.log`
	echo "======= LIBS $libs"
	perl ./Makefile.PL LIBS="$libs"
	cp Makefile Makefile_$RANDOM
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

exit_cleanly () {
	cd $script_dir
	echo "End of script"
}

print_welcome_page


echo "*----------------------------------------"
echo "* INSTALLING THE BUILD TOOLCHAIN "
echo "*----------------------------------------"
pacman -S --needed --noconfirm mingw-w64-x86_64-pkgconf

ls -l /mingw64/bin/
export PATH=$PATH:/mingw64/bin
which pkg-config


pacman -S --needed --noconfirm mingw-w64-x86_64-binutils mingw-w64-x86_64-toolchain mingw-w64-x86_64-make make patch

which pkg-config
which mingw32-make

echo "*----------------------------------------"
echo "* INSTALLING NATIVE DEPENDENCIES "
echo "*----------------------------------------"

pacman -S --needed --noconfirm mingw-w64-x86_64-gobject-introspection mingw-w64-x86_64-cairo
pacman -S --needed --noconfirm mingw-w64-x86_64-gtk3

echo "*----------------------------------------"
echo "* INSTALLING PERL DEPENDENCIES "
echo "*----------------------------------------"

echo "Installing App::cpanminus"

curl -s -L https://cpanmin.us | perl - App::cpanminus 

install_perl_module 'ExtUtils::Depends' no_hack
#pacman -S --needed --noconfirm perl-ExtUtils-Depends
install_perl_module 'ExtUtils::PkgConfig' no_hack
#pacman -S --needed --noconfirm perl-ExtUtils-PkgConfig

which pkg-config
install_perl_module 'Glib' hack_makefile
install_perl_module 'Cairo' hack_makefile
install_perl_module 'Glib::Object::Introspection' hack_makefile
install_perl_module 'Cairo::GObject' hack_makefile

install_perl_module 'Gtk3' no_hack

exit_cleanly


