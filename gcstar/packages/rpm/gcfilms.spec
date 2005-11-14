# Initial spec file created by autospec ver. 0.8 with rpm 3 compatibility
Summary: GCfilms, movies collection management
Name: gcfilms
Version: 6.0
Release: 1
Group: Applications/Databases
License: GPL
Source: gcfilms-%{version}-bin.tar.gz
Requires: perl-Gtk2 >= 1.054
BuildRoot: %{_tmppath}/%{name}-root
URL: https://gna.org/projects/gcfilms/
BuildArch: noarch

%description
GCfilms - Gtk2 Movie Catalog. Application that can be used to manage a movie collection.

#%description -l fr
GCfilms - Gtk2 Catalogue de Films. Application permettant de gérer une collection de films.

%prep
%setup -c RPM

%install
%__cp -a . "${RPM_BUILD_ROOT-/}"

%clean
[ "$RPM_BUILD_ROOT" != "/" ] && rm -rf "$RPM_BUILD_ROOT"

%files
%defattr(-,root,root)
%dir /usr/
%dir /usr/bin/
%dir /usr/lib/
%dir /usr/lib/gcfilms/
%dir /usr/lib/gcfilms/GCExport/
%dir /usr/lib/gcfilms/GCImport/
%dir /usr/lib/gcfilms/GCLang/
%dir /usr/lib/gcfilms/GCPlugins/
%dir /usr/share/
%dir /usr/share/gcfilms/
/usr/lib/gcfilms/*.pm
/usr/lib/gcfilms/GCExport/*.pm
/usr/lib/gcfilms/GCImport/*.pm
/usr/lib/gcfilms/GCLang/*.pm
/usr/lib/gcfilms/GCPlugins/*.pm
/usr/share/gcfilms/**
%attr(0755,root,root) /usr/bin/gcfilms

%changelog
* Tue Feb 08 2005 Tian <tian@c-sait.net>
- Initial spec file created by autospec ver. 0.8 with rpm 3 compatibility
