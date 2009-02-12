{
    package GCLang::FR::GCImport::GCImportFolder;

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
        'Name' => 'Répertoire',
        'Recursive' => 'Parcourir les sous-répertoires',
        'Suffixes' => 'Suffixes ou extensions des fichiers',
        'SuffixesTooltip' => 'Une liste séparée par des virgules des suffixes ou extensions des fichiers à considérer',
        'Remove' => 'A supprimer des noms',
        'RemoveTooltip' => 'Une liste séparée par des virgules des mots à supprimer des noms de fichiers pour créer le nom à rechercher',
        'IgnoreMultipleResult'=> 'Ignorer si plusieurs résultats',
        'IgnoreMultipleResultTooltip'=> 'Le film sera ajouté sans récupération d\'information si plus d\'un résultat',
        'RemoveWholeWord' => 'Retirer seulement les mots entiers',
        'RemoveTooltipWholeWord' => 'Ne retire que des mots entiers du nom de fichier',
        'RemoveRegularExpr' => 'Expression regulière',
        'RemoveTooltipRegularExpr' => 'Considere \'A supprimer des noms\' comme une expression regulière perl',
        'SkipFileAlreadyInCollection' => 'Ajouter seulement les nouveaux (par chemin complet)',
        'SkipFileAlreadyInCollectionTooltip' => 'N\'ajoute pas les fichiers dont le chemin complet est déjà dans la collection',
        'SkipFileAlreadyInCollectionOnlyFileName' => 'Ajouter seulement les nouveaux (par nom de fichier)',
        'SkipFileAlreadyInCollectionOnlyFileNameTooltip' => 'N\'ajoute pas les fichiers dont le nom de fichier est déjà dans la collection, met à jour les films dont le fichier à été deplacés',
     );

    # As this plugin shares some values with ImportList, it adds them from it
    importTranslation('List');
}

1;
