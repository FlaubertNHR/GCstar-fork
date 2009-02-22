{
    package GCLang::EL::GCImport::GCImportFolder;

    use utf8;
###################################################
#
#  Copyright 2005-2009 Tian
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
    use GCLang::GCLangUtils;

    our @EXPORT = qw(%lang);

    our %lang = (
          'Name' => 'Φάκελος',
          'Recursive' => 'Εξερεύνηση υπό-καταλόγων',
          'Suffixes' => 'Suffixes ή η επέκταση των αρχείων',
          'SuffixesTooltip' => 'Να ληφθεί υπ\'όψη η λίστα με διαχωρισμό με κόμμα  των suffixes ή με τις επεκτάσεις των αρχείων',
          'Remove' => 'Να διαγραφεί από τα ονόματα',
          'RemoveTooltip' => 'Η λίστα των λέξεων διαχωρισμένες με κόμμα που θα πρέπει να διαγραφεί από τα ονόματα αρχείων για την δημιουργία ονόματος αναζήτησης',
        'IgnoreMultipleResult'=> 'Ignore when more than 1 result',
        'IgnoreMultipleResultTooltip'=> 'File will be added without fetching information if more than 1 result',
        'RemoveWholeWord' => 'Remove only whole words',
        'RemoveTooltipWholeWord' => 'Words will be removed only if they appear as an entire word',
        'RemoveRegularExpr' => 'Regular expression',
        'RemoveTooltipRegularExpr' => 'Consider that \'To be removed from names\' is a perl regular expression',
        'SkipFileAlreadyInCollection' => 'Add only new files (based on full path)',
        'SkipFileAlreadyInCollectionTooltip' => 'Add only files not already in the collection (based on their full path)',
        'SkipFileAlreadyInCollectionOnlyFileName' => 'Add only new files (based on file name)',
        'SkipFileAlreadyInCollectionOnlyFileNameTooltip' => 'Add only files not already in the collection (based on their file name), update path for moved files',
     );

    # As this plugin shares some values with ImportList, it adds them from it
    importTranslation('List');
}

1;
