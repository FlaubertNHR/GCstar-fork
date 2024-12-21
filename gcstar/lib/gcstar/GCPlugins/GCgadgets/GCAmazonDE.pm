package GCPlugins::GCgadgets::GCAmazonDE;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
#  Copyright 2016-2024 Kerenoc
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
#  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA
#
###################################################

use strict;

use GCPlugins::GCbooks::GCAmazonDE;
use GCPlugins::GCgadgets::GCgadgetsCommon;

{
    package GCPlugins::GCgadgets::GCPluginAmazonDE;
    
    use base qw(GCPlugins::GCbooks::GCPluginAmazonDE);
    use base qw(GCPlugins::GCgadgets::GCgadgetsPluginsBase);

    sub getEanField
    {
        return 'ean'
    }

    sub getSearchFieldsArray
    {
        my $self = shift;
        return GCPlugins::GCgadgets::GCgadgetsPluginsBase::getSearchFieldsArray($self)
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        $self->{suffix} = 'br';
        GCPlugins::GCgadgets::GCgadgetsPluginsBase::initFieldNames($self);
        $word = $self->setSponsored($word);
        return 'http://' . $self->baseWWWamazonUrl . "/s?k=$word&__mk_de_DE=ÅMÅŽÕÑ&sprefix=$word&ref=nb_sb_noss_1";
    }
}

1;
