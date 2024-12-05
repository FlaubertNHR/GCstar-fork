package GCPlugins::GCcomics::GCAmazonQC;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
#  Copyright 2017-2024 Kerenoc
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

use GCPlugins::GCbooks::GCAmazonQC;
use GCPlugins::GCcomics::GCcomicsCommon;

{
    package GCPlugins::GCcomics::GCPluginAmazonQC;

    use base qw(GCPlugins::GCbooks::GCPluginAmazonQC);
    use base qw(GCPlugins::GCcomics::GCcomicsPluginsBase);

    sub getEanField
    {
        return 'isbn';
    }

    sub getSearchFieldsArray
    {
        my $self = shift;

        GCPlugins::GCcomics::GCcomicsPluginsBase::initFieldNames($self);
        $self->{suffix} = 'ca';

        return ['series', 'title', 'writer', 'isbn'];
    }

    sub baseWWWamazonUrl
    {
        return "www.amazon.ca";
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        $word = $self->setSponsored($word);
        return 'http://' . $self->baseWWWamazonUrl . '/s/ref=nb_sb_noss_1?__mk_fr_CA=ÅMÅŽÕÑ&field-keywords=' . "$word";
    }
}

1;
