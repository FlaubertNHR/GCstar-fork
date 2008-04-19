{
    package GCLang::EN::GCModels::GCTVepisodes;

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
    
        CollectionDescription => 'TV Shows (episodes) collection',
        Items => 'Episodes',
        NewItem => 'New episode',
        NewSeries => 'New series',
    
    
        Id => 'Id',
        Name => 'Name',
        Series => 'Series',
        Season => 'Season',
        Episode => 'Episode',
        Seen => 'Viewed',
        FirstAired => 'First aired',
        Time => 'Ep. length',
        Country => 'Country',
        Director => 'Director',
        Producer => 'Producer',
        Music => 'Music',
        MinimumAge => 'Minimum age',
        Music => 'Music',
        Image => 'Picture',
        Genre => 'Genre',

        Actors => 'Cast',
        Actor => 'Actor',
        Role => 'Role',
        Synopsis => 'Synopsis',

        Audio => 'Audio',
        Subtitles => 'Subtitles',
        VideoFile => 'Video file',
        Format => 'Format',
        Comment => 'Comments',
        Url => 'Web page',

        SeenYes => 'Viewed',
        SeenNo => 'Not viewed',

        AgeUnrated => 'Unrated',
        AgeAll => 'All Ages',
        AgeParent => 'Parental Guidance',

        Main => 'Main items',
        General => 'General',
        Details => 'Details',

        Information => 'Information',
        Languages => 'Languages',
        Encoding => 'Encoding',

        FilterAudienceAge => 'Audience age',
        FilterSeenNo => '_Not Yet Viewed',
        FilterSeenYes => '_Already Viewed',
        FilterRatingSelect => 'Rating At _Least...',

        ExtractSize => 'Size',
     );
}

1;
