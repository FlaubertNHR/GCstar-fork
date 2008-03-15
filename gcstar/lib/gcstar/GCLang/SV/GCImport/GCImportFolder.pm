{
    package GCLang::SV::GCImport::GCImportFolder;

    use utf8;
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
        'Name' => 'Folder',
        'Recursive' => 'Browse sub-folders',
        'Suffixes' => 'Suffixes or extensions of the files',
        'SuffixesTooltip' => 'A comma-separated list of suffixes or extensions of files to consider',
        'Remove' => 'To be removed from names',
        'RemoveTooltip' => 'A comma-seperated list of words that should be removed from file names to create the fetched names',
     );

    # As this plugin shares some values with ImportList, it adds them from it
    (my $listPackage = __PACKAGE__) =~ s/Folder/List/;
    (my $listModule = $listPackage) =~ s|::|/|g;
    require "$listModule.pm";
    my %tmpLang;
    eval "%tmpLang = %".$listPackage."::lang";
    foreach (keys %tmpLang)
    {
        # Add it only if it was not defined previously
        $lang{$_} = $tmpLang{$_} if ! exists $lang{$_};
    }


}

1;
