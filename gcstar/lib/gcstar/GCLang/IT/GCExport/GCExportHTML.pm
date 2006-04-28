{
    package GCLang::IT::GCExport::GCExportHTML;

    use utf8;
###################################################
#
#  Copyright 2005-2006 Tian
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
        'WithJS' => 'Usa Javascript',
       	'FileTemplate' => 'Mascherina :',
        'Preview' => 'Preview',
        'NoPreview' => 'No preview available',
        'Title' => 'Titolo pagina',
        'InfoFile' => 'La lista dei films è nel file : ',
        'InfoDir' => 'Immagini sono in : ',
        'HeightImg' => 'Altezza in pixel dell\'immagine da esportare :',
        'OpenFileInBrowser' => 'Open generated file in web browser',
        'Note' => 'Lista generata con <a href="http://home.gna.org/gcstar/">GCstar</a>',
        'InputTitle' => 'Immetti testo da cercare',
        'SearchType1' => 'Solo il titolo',
        'SearchType2' => 'Informazioni complete',
        'SearchButton' => 'Cerca',    
        'SearchTitle' => 'Visualizza solo i films trovati con il criterio precedente',
        'AllButton' => 'Tutto',
        'AllTitle' => 'Visualizza tutti i films',
        'Expand' => 'Estendi tuttol',
        'ExpandTitle' => 'Visulizza tutte le informazioni dei films',
        'Collapse' => 'Contrai tutto',
        'CollapseTitle' => 'Contrai tutte le informazioni dei films',
        'Borrowed' => 'Preso in prestito da: ',
        'NotBorrowed' => 'Disponibile',
        'Top' => 'Vertice',
     );
}

1;
