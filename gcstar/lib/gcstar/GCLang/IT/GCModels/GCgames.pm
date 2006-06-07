{
    package GCLang::EN::GCModels::GCgames;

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
    
        Description => 'Video games collection',
        Items => 'Games',
        NewItem => 'New game',
        PanelIsMaster => 'Is a platform',
    
        Id => 'Id',
        Name => 'Name',
        Platform => 'Platform',
        Players => 'Number of players',
        Released => 'Release Date',
        Editor => 'Editor',
        Genre => 'Genre',
        Box => 'Box picture',
        Rating => 'Rating',
        Completion => 'Completion (%)',
        GameDescription => 'Description',
        Codes => 'Codes',
        Code => 'Code',
        Effect => 'Effect',
        Secrets => 'Secrets',
        Location => 'Location',
        Screenshots => 'Screenshots',
        Screenshot1 => 'First screenshot',
        Screenshot2 => 'Second screenshot',
        Url => 'Web page',
        Unlockables => 'Unlockables',
        Unlockable => 'Unlockable',
        HowTo => 'How to unlock',

        General => 'General',
        Details => 'Details',
        Tips => 'Tips',
        Information => 'Information',

        FilterRatingSelect => 'Rating At _Least...',
     );
}

1;
