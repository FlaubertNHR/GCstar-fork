Name:		gcstar
Version:        1.8.0
Release:	1%{?dist}
Summary:	Personal collections manager

Group:		Applications/Internet
License:	GPLv2+
URL:		https://gitlab.com/GCstar/GCstar
Source:         gcstar-%{version}.tar.gz 
BuildArch:	noarch

Patch0:		patch-install
Patch1:		patch-gcstar

AutoReqProv:	no
Requires:	perl-interpreter, perl-Gtk3, perl-HTML-Parser, perl-libwww-perl
Requires:	perl-LWP-Protocol-https, perl-Date-Calc, perl-GDGraph
Requires:	perl-DateTime-Format-Strptime, perl-XML-Parser
Requires:	perl-XML-Simple, perl-GDGraph, perl-Archive-Tar
Requires:	perl-Archive-Zip, perl-GDTextUtil
Requires:	perl-MP3-Info, perl-Time-Piece, perl-Image-ExifTool, perl-JSON
Requires:       perl-Gtk3-SimpleList, webp-pixbuf-loader

%define __os_install_post %{nil}            # don't strip files
%define _unpackaged_files_terminate_build 0 # allow unpackaged files 

%description
GCstar is an application for managing your personal collections.
Detailed information on each item can be automatically retrieved
from the internet and you can store additional data, depending on
the collection type. You can also lent items (date, persons, status). You
may also search and filter your collection by criteria.

%prep

%setup -q -n gcstar
%patch0 -p0
%patch1 -p0

%build

%install

./install --prefix=%{buildroot}%{_prefix} --verbose --text --noclean

%files
%exclude    /usr/share/applications/mimeinfo.cache
%exclude    /usr/share/mime/XMLnamespaces
%exclude    /usr/share/mime/aliases
%exclude    /usr/share/mime/generic-icons
%exclude    /usr/share/mime/globs
%exclude    /usr/share/mime/globs2
%exclude    /usr/share/mime/icons
%exclude    /usr/share/mime/magic
%exclude    /usr/share/mime/mime.cache
%exclude    /usr/share/mime/subclasses
%exclude    /usr/share/mime/treemagic
%exclude    /usr/share/mime/types
%exclude    /usr/share/mime/version

%doc

/usr/lib/gcstar/
/usr/share/gcstar/
/usr/share/applications/gcstar.desktop
/usr/share/icons/hicolor/*/apps/gcstar.png
/usr/share/icons/hicolor/*/mimetypes/application-x-gcstar.png
/usr/share/man/man1/gcstar.1.gz
/usr/share/mime/application/x-gcstar.xml
/usr/share/mime/packages/gcstar.xml
/usr/share/pixmaps/gcstar.png


%post
gtk-update-icon-cache %{_datadir}/icons/hicolor
update-desktop-database
update-mime-database %{_datadir}/mime

%postun
gtk-update-icon-cache %{_datadir}/icons/hicolor
update-desktop-database
update-mime-database %{_datadir}/mime

%changelog
* Mon Apr 3 2023 Kerenoc
- prepare 1.8.0

* Tue Mar 28 2023 Kerenoc
- remove Provides fields
- remove duplicatesv

* Mon Dec 9 2019 Kerenoc
- Adaptation for version 1.7.3 Gtk3

* Thu Nov 8 2018 Nuno Dias <Nuno.Dias@gmail.com> - 1.7.2-1.ndias
- Release Version 1.7.2 from gitlab

* Wed Jul 18 2018 Nuno Dias <Nuno.Dias@gmail.com> - 1.7.2-gitlab20180718.1.ndias
- Version 1.7.2 from git
