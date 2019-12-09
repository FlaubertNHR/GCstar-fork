%global debug_package %{nil}

Name:		gcstar
Version:    1.7.3
Release:	1%{?dist}
Summary:	Personal collections manager

Group:          Applications/Databases
License:        GPLv2
URL:            http://www.gcstar.org/
Source0:        https://gitlab.com/Kerenoc/GCstar/-/archive/v%{version}/GCstar-v%{version}.tar
Source:         gcstar-%{version}.tar.gz 
BuildRoot:      %{_tmppath}/%{name}-%{version}-%{release}-root-%(%{__id_u} -n)
BuildArch:      noarch

Patch0:		patch-install
Patch1:		patch-gcstar

BuildRequires:	perl-interpreter, perl-Gtk3, perl-HTML-Parser, perl-libwww-perl
BuildRequires:	perl-LWP-Protocol-https, perl-Date-Calc, perl-GDGraph
BuildRequires:	perl-DateTime-Format-Strptime, perl-MP3-Info, perl-XML-Parser
BuildRequires:	perl-XML-Simple, perl-GDGraph, perl-Archive-Tar
BuildRequires:	perl-Archive-Zip, perl-Date-Calc, perl-GDTextUtil
BuildRequires:	perl-MP3-Info, perl-Time-Piece

Provides:	perl(GCGraphicComponents::GCBasicWidgets) = %{version}
Provides:	perl(GCGraphicComponents::GCCustomWidgets) = %{version}
Provides:	perl(GCGraphicComponents::GCPictureWidgets) = %{version}
Provides:	perl(GCGraphicComponents::GCWidgets) = %{version}
Provides:	perl(GCGraphicComponents::GCDoubleLists) = %{version}
Provides:	perl(GCItemsLists::GCImageListComponents) = %{version}
Provides:	perl(GCItemsLists::GCImageLists) = %{version}
Provides:	perl(GCItemsLists::GCListOptions) = %{version}
Provides:	perl(GCItemsLists::GCTextLists) = %{version}
Provides:	perl(GCPlugins::GCfilms::GCThemoviedb) = %{version}

Requires:	perl-interpreter, perl-Gtk3, perl-HTML-Parser, perl-libwww-perl
Requires:	perl-LWP-Protocol-https, perl-Date-Calc, perl-GDGraph
Requires:	perl-DateTime-Format-Strptime, perl-MP3-Info, perl-XML-Parser
Requires:	perl-XML-Simple, perl-GDGraph, perl-Archive-Tar
Requires:	perl-Archive-Zip, perl-Date-Calc, perl-GDTextUtil
Requires:	perl-MP3-Info, perl-Time-Piece, perl-Image-ExifTool, perl-JSON

%description
GCstar is an application for managing your personal collections.
Detailed information on each item can be automatically retrieved
from the internet and you can store additional data, depending on
the collection type. And also who you've lent your them to. You
may also search and filter your collection by criteria.

%prep

%setup -q -n gcstar
%patch0 -p0
%patch1 -p0

%build

%install
* Sat Oct 28 2006 Tian <tian@c-sait.net> - 0.5.0-4
  - Re-creation of the module because of a problem with previous import
* Sun Oct 22 2006 Tian <tian@c-sait.net> - 0.5.0-3
  - Restored BuildRequires
* Sat Oct 21 2006 Tian <tian@c-sait.net> - 0.5.0-2
  - Changed desktop vendor
  - Removed desktop-file-utils and shared-mime-info from required
  - Fixed icon path in desktop file
* Sat Oct 21 2006 Tian <tian@c-sait.net> - 0.5.0-1
  - First Fedora Extras version.

