Name:           gcstar
Version:        0.3
Release:        1%{?dist}
Summary:        Collection manager

Group:          Applications/Databases
License:        GPL
URL:            https://www.gcstar.org/
Source0:        http://download.gna.org/gcstar/gcstar-%{version}.tar.gz
BuildRoot:      %{_tmppath}/%{name}-%{version}-%{release}-root-%(%{__id_u} -n)
BuildArch:      noarch

BuildRequires:    desktop-file-utils
Requires:         perl-Gtk2
Requires(post):   desktop-file-utils, shared-mime-info
Requires(postun): desktop-file-utils, shared-mime-info

%define desktop_vendor gna

%description
GCstar is an application for managing your collections.
Detailed information on each item can be automatically retrieved from the internet
and you can store additional data, depending on the collection type. And also who you've lent
your them to.
You may also search and filter your collection by criteria.

%prep
%setup -n gcstar


%build

%install
rm -rf %{buildroot}
%{__mkdir_p} %{buildroot}%{_prefix}
%{__install} -d %{buildroot}%{_bindir}
%{__install} bin/gcstar %{buildroot}%{_bindir}
%{__install} -d %{buildroot}%{_libdir}
%{__cp} -a lib/gcstar %{buildroot}%{_libdir}
%{__install} -d %{buildroot}%{_datadir}
%{__cp} -a share/gcstar %{buildroot}%{_datadir}

# Install menu entry
%{__cat} > %{name}.desktop << EOF
[Desktop Entry]
Name=GCstar
Comment=Manage your collections
GenericName=Collection manager
Exec=gcstar
Icon=%{_datadir}/gcstar/icons/gcstar.png
Terminal=false
Type=Application
MimeType=application/x-gcstar
Categories=Application;Office;
Encoding=UTF-8
EOF

%{__mkdir_p} %{buildroot}%{_datadir}/applications
desktop-file-install \
    --vendor %{desktop_vendor} \
    --dir %{buildroot}%{_datadir}/applications  \
    %{name}.desktop

#Mime Type
%{__cat} > %{name}.xml <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
        <mime-type type="application/x-gcstar">
                <comment>GCstar collection</comment>
                <glob pattern="*.gcs"/>
        </mime-type>
</mime-info>
EOF

%{__mkdir_p} %{buildroot}%{_datadir}/mime/packages
cp %{name}.xml %{buildroot}%{_datadir}/mime/packages


%clean
rm -rf %{buildroot}

%post
update-desktop-database &> /dev/null ||:
update-mime-database %{_datadir}/mime &> /dev/null || :

%postun
update-desktop-database &> /dev/null ||:
update-mime-database %{_datadir}/mime &> /dev/null || :

%files
%defattr(-,root,root)
%doc CHANGELOG README LICENSE
%{_libdir}/gcstar
%{_datadir}/gcstar
%attr(0755,root,root) %{_bindir}/gcstar
%{_datadir}/applications/%{desktop_vendor}-%{name}.desktop
%{_datadir}/mime/packages/%{name}.xml

%changelog
* Sun Oct 2 2005 Tian <tian@c-sait.net> - 6.0-1
  - New upstream version.
  - Changed description to follow upstream conventions.
  - Use of new iconset.
* Fri Jul 1 2005 Tian <tian@c-sait.net> - 5.3-1
  - New upstream version.
  - Added dist tag
* Wed Jun 22 2005 Tian <tian@c-sait.net> - 5.2-1
  - New upstream version with important bug fixes.
* Sun Jun 19 2005 Tian <tian@c-sait.net> - 5.1-1
  - Fixed days of the week in changelog section.
  - New upstream version.
* Sat May 21 2005 Tian <tian@c-sait.net> - 5.0-5
  - Removed useless lines about doc into install section.
* Fri May 20 2005 Tian <tian@c-sait.net> - 5.0-4
  - Changed prep section to specify gcstar directory
  - Reduced other lines thanks to previous modification
* Mon May 16 2005 Tian <tian@c-sait.net> - 5.0-3
  - Replaced multiple __install with a few __cp -a
* Mon May 09 2005 Tian <tian@c-sait.net> - 5.0-2
  - Use install binary for install section
  - Removed _without_freedesktop use.
  - Full URL for Source0.
  - Small changes in files.
  - Requires(post) and Requires(postun) added.
* Mon Apr 25 2005 Tian <tian@c-sait.net> - 5.0-1
  - First Fedora version.
