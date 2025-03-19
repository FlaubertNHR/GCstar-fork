package GCPlugins::GCfilms::GCAmazonUK;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
#  Copyright 2024 Kerenoc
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

use GCPlugins::GCfilms::GCfilmsAmazonCommon;

{
    package GCPlugins::GCfilms::GCPluginAmazonUK;

    use base qw(GCPlugins::GCfilms::GCfilmsAmazonPluginsBase);

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        $self->{hasField} = {
            title => 1,
            date => 1,
            director => 0,
            actors => 1,
        };

        $self->{suffix} = 'co.uk';

        $self->initTranslations;

        return $self;
    }

    sub initTranslations
    {
        my $self = shift;

        $self->{translations} = {
            Audio         => "(Language|Dubbed)",
            Description   => "Product description",
            Site          => "Amazon.co.uk",
            Distribution  => "Starring",
            Minutes       => "minutes",
            In            => "in",
            Actors        => "Actors",
            Director      => "Directors?",
            Country       => "Country",
            Date          => "Release date",
            Time          => "(Running time|Run time)",
            Subtitles     => "Subtitles",
            Video         => "Format",
            Sponsored     => "Sponsored",
            Stars         => "out of 5 stars",
            Genre         => "Genre",
            Age           => "Rated",
            RatedG        => "(Universal|Suitable for all)",
            RatedPG       => "Parental Guidance",     # to be checked
            RatedPG13     => "Parental Guidance 13",
            RatedR        => "Restricted",
        };
    }

    sub getName
    {
        return "Amazon (UK)";
    }

    sub getLang
    {
        return 'EN';
    }
}

1;
