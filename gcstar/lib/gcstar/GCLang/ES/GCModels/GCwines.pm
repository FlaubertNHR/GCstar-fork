{
    package GCLang::ES::GCModels::GCwines;

    use utf8;

#  Copyright 2007 Yves Martin
    
    use strict;
    use base 'Exporter';

    our @EXPORT = qw(%lang);

    our %lang = (
    
        CollectionDescription => 'Colección de vinos',
        Items => 'Vinos',
        NewItem => 'Nuevo vino',
    
        Name => 'Nombre',
        Designation => 'Designación',
        Vintage => 'Cosecha',
        Vineyard => 'Viñedo',
        Type => 'Tipo',
        Grapes => 'Uvas',
        Soil => 'Suelo',
        Producer => 'Productor',
        Country => 'País',
        Volume => 'Volumen (ml)',
        Alcohol => 'Alcohol (%)',
        Medal => 'Medalla/Honores',

        Storage => 'Almacenamiento',
        Location => 'Localización',
        ShelfIndex => 'Índice',
        Quantity => 'Cantidad',
        Acquisition => 'Adquisición',
        PurchaseDate => 'Fecha de compra',
        PurchasePrice => 'Precio de compra',
        Gift => 'Regalo',
        BottleLabel => 'Etiqueta de la botella',
        Website => 'Referencias en la Web',

        Tasted => 'Catado',
        Rating => 'Puntuación',
        Comments => 'Comentarios',
        Serving => 'Servir',
        TastingField => 'Notas para cata',

        General => 'General',
        Details => 'Detalles',
        Tasting => 'Cata',

        TastedNo => 'No catado',
        TastedYes => 'Catado',

        FilterRange => 'Rango',
        FilterTastedNo => '_No catado',
        FilterTastedYes => 'Ya _catado',
        FilterRatingSelect => 'Puntuación al _menos...'

     );
}

1;
