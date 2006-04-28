{
    package GCLang::EN::GCModels::GCfilms;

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
    
        Description => 'Movies collection',
        Items => 'Movies',
        NewItem => 'New movie',
    
    
        Id => 'Id',
        Title => 'Title',
        Date => 'Date',
        Time => 'Length',
        Director => 'Director',
        Country => 'Country',
        MinimumAge => 'Minimum age',
        Genre => 'Genre',
        Image => 'Picture',
        Original => 'Original title',
        Actors => 'Cast',
        Comment => 'Comments',
        Synopsis => 'Synopsis',
        Seen => 'Viewed',
        Number => '# of Media',
        Rating => 'Rating',
        Format => 'Media',
        Url => 'Web page',
        Place => 'Location',
        Audio => 'Audio',
        Video => 'Video format',
        Trailer => 'Video file',
        Serie => 'Serie',
        Rank => 'Rank',
        Subtitles => 'Subtitles',
        Borrower => 'Borrower',
        LendDate => 'Out Since',
        History => 'Lending History',

        SeenYes => 'Viewed',
        SeenNo => 'Not viewed',

        AgeUnrated => 'Unrated',
        AgeAll => 'All Ages',
        AgeParent => 'Parental Guidance',

        GroupMain => 'Main items',
        GroupInfo => 'General',
        GroupDetails => 'Details',
        GroupLending => 'Lending',

        PanelCompact => 'Compact',
        PanelReadOnly => 'Read Only',
        PanelForm => 'Tabs',

        Information => 'Information',
        Languages => 'Languages',
        Encoding => 'Encoding',

        FilterAudienceAge => 'Audience age',
        FilterSeenNo => '_Not Yet Viewed',
        FilterRatingSelect => 'Rating At _Least...',
     );
}

1;
