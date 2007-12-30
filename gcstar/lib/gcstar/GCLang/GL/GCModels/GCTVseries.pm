{
    package GCLang::GL::GCModels::GCTVseries;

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
    
        CollectionDescription => 'Colección de Series de TV',
        Items => 'Serie',
        NewItem => 'Nova serie',
    
    
        Id => 'Id',
        Name => 'Nome',
        Series => 'Serie',
        Season => 'Época',
        Part => 'Parte',
        Title => 'Título',
        Seen => 'Vista',
        FirstAired => 'Primeira emisión',
        Time => 'Duración Ep.',
        Country => 'País',
        Director => 'Dirección',
	Producer => 'Producción',
	Music => 'Música',
        MinimumAge => 'Idade mínima',
	Music => 'Música',
        Image => 'Imaxe',
        Genre => 'Xénero',

        Actors => 'Reparto',
        Actor => 'Actor/Actriz',
	Role => 'Papel',
        Synopsis => 'Resumo',

        Episodes => 'Episodios',

        Audio => 'Audio',
        Subtitles => 'Subtítulos',
        Trailer => 'Ficheiro de Video',
	Format => 'Formato',
        Comment => 'Comentarios',
        Url => 'Páxina Web',

        SeenYes => 'Vista',
        SeenNo => 'Non vista',

        AgeUnrated => 'Sen puntuar',
        AgeAll => 'Para todas as idades',
        AgeParent => 'Guia adulta',

        Main => 'Elementos principais',
        General => 'Xeral',
        Details => 'Detalles',

        Information => 'Información',
        Languages => 'Linguas',
        Encoding => 'Codificación',

        FilterAudienceAge => 'Idade da audiencia',
        FilterSeenNo => '_Non foi vista polo momento',
        FilterSeenYes => 'X_a foi vista',
        FilterRatingSelect => 'Puntuada polo menos...',

        ExtractSize => 'Tamaño',
     );
}

1;
