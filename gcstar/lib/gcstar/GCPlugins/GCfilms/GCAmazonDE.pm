package GCPlugins::GCfilms::GCAmazonDE;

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
    package GCPlugins::GCfilms::GCPluginAmazonDE;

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

        $self->{suffix} = 'de';

        $self->initTranslations;

        return $self;
    }

    sub initTranslations
    {
        my $self = shift;

        $self->{translations} = {
            Audio         => "Sprache",
            Description   => "Produktbeschreibungen",
            Site          => "Amazon.de",
            Distribution  => "In der Hauptrolle",
            Minutes       => "Minuten",
            In            => "in",
            Actors        => "Darsteller",
            Director      => "Regisseur",
            Country       => 'Pays',
            Date          => "(Erscheinungstermin|Produktionsjahr)",
            Time          => "(Spieldauer|Laufzeit)",
            Subtitles     => "Untertitel",
            Video         => "Format",
            Sponsored     => "Gesponsert",
            Stars         => "von 5 Sternen",
            Genre         => "Genre",
            Age           => "Alterseinstufung",
            RatedG        => "Freigegeben ohne Altersbesch",
            RatedPG       => "(FSK 6|Freigegeben ab 6 Jahren)",   # to be checked
            RatedPG13     => "(FSK 12|Freigegeben ab 6 Jahren)",  # to be checked
            RatedR        => "(FSK 18|Freigegeben ab 6 Jahren)",  # to be checked
        };
    }

    sub getName
    {
        return "Amazon (DE)";
    }

    sub getLang
    {
        return 'DE';
    }
}

1;
