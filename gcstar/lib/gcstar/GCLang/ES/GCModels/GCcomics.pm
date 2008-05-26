{
    package GCLang::ES::GCModels::GCcomics;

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
    
        CollectionDescription => 'Colección de cóomics',
        Items => {0 => 'Cómics',
                  1 => 'Cómic',
                  X => 'Cómics'},
        NewItem => 'Cómic nuevo',
    
    
        Id => 'Id',
        Name => 'Nombre',
        Series => 'Serie',
        Volume => 'Volumen',
        Title => 'Título',
        Writer => 'Escritor',
        Illustrator => 'Ilustrador',
        Colourist => 'Colorista',
        Publisher => 'Publicado por',
        Synopsis => 'Sinopsis',
        Collection => 'Colección',
        PublishDate => 'Fecha de publicación',
        PrintingDate => 'Fecha de impresión',
        ISBN => 'ISBN',
        Type => 'Tipo',
		Category => 'Categoría',
        Format => 'Formato',
        NumberBoards => 'Número de páginas',
		Signing => 'Dedicado',
        Cost => 'Coste',
        Rating => 'Puntuación',
        Comment => 'Comentarios',
        Url => 'Página web',

        FilterRatingSelect => 'Puntuación al _menos...',

        Main => 'Elementos principales',
        General => 'General',
        Details => 'Detalles',
     );
}

1;
