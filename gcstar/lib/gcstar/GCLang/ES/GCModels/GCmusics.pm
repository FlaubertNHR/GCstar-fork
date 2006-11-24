{
    package GCLang::ES::GCModels::GCmusics;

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
    
        CollectionDescription => 'Colección de música',
        Items => 'Albums',
        NewItem => 'Album nuevo',
    
        Unique => 'ISRC/EAN',
        Title => 'Título',
        Cover => 'Portada',
        Artist => 'Artista',
        Format => 'Formato',
        Running => 'Duración',
        Release => 'Fecha de publicación',
        Genre => 'Género',

#For tracks list
        Tracks => 'Lista de canciones',
        Number => 'Número',
        Track => 'Título',
        Time => 'Duración',

        Composer => 'Compositor',
        Producer => 'Productor',
        Playlist => 'Lista de reproducción',
        Comments => 'Comentarios',
        Label => 'Discográfica',
        Location => 'Localización',
        Url => 'Página web',

        General => 'General',
        Details => 'Detalles',
     );
}

1;
