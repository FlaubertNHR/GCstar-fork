{
    package GCLang::CA::GCImport::GCImportFolder;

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
        'Name' => 'Carpeta',
        'Recursive' => 'Navega per sub-carpetes',
        'Suffixes' => 'Sufixes o extensions dels fitxers',
        'SuffixesTooltip' => 'Una llista separada per comes de sufixes o extensions de fitxters a considerar',
        'Remove' => 'Per ser borrats dels noms',
        'RemoveTooltip' => 'Una llista separada per comes de paraules que haurien de ser borrades dels noms de fitxers per a crear els noms que es desen',
        'IgnoreMultipleResult'=> 'Ignore when more than 1 result',
        'IgnoreMultipleResultTooltip'=> 'File will be added without fetching information if more than 1 result',
        'RemoveWholeWord' => 'Remove only whole words',
        'RemoveTooltipWholeWord' => 'Words will be removed only if they appear as an entire word',
        'RemoveRegularExpr' => 'Regular expression',
        'RemoveTooltipRegularExpr' => 'Consider that \'To be removed from names\' is a perl regular expression',
        'SkipFileAlreadyInCollection' => 'Skip files',
        'SkipFileAlreadyInCollectionTooltip' => 'Skip files already in the collection on certain condition',
        'SkipFileNo' => 'None',
        'SkipFileFullPath' => 'Known full path',
        'SkipFileFileName' => 'Known file name',
        'SkipFileFileNameAndUpdate' => 'Known file name (but update path)',
        'InfoFromFileNameRegExp' => 'Parse file name with this regular expression',
        'InfoFromFileNameRegExpTooltip' => 'Use this to retrieve infos from filename (applied after removing extension).\nLeave empty if not needed.\nKnown fields : \n$T:Title, $A:Alphabetised title, $Y:Release date, $S:Season, $E:Episode, $N:Alphabetised serie name, $x:Part number, $y: Total part number',

     );

    # As this plugin shares some values with ImportList, it adds them from it
    importTranslation('List');
}

1;
