package GCPlugins::GCcomics::GCAmazonQC;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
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

use GCPlugins::GCbooks::GCAmazon;

{
    package GCPlugins::GCcomics::GCPluginAmazonQC;

    use base qw(GCPlugins::GCbooks::GCPluginAmazon);
    use base qw(GCPlugins::GCcomics::GCcomicsPluginsBase);

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        GCPlugins::GCcomics::GCcomicsPluginsBase::initFieldNames($self);

        bless ($self, $class);

        return $self;
    }

    sub baseWWWamazonUrl
    {
        return "www.amazon.ca";
    }

    sub baseAmazonUrl
    {
        return "ecs.amazonaws.ca";
    }

    sub getName
    {
        return "Amazon (QC)";
    }

    sub getLang
    {
        return 'FR';
    }

    sub isPreferred
    {
        return 0;
    }

    sub getSearchFieldsArray
    {
        my $self = shift;

        return ['series', 'title', 'isbn'];
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;
        return 'http://' . $self->baseWWWamazonUrl . '/s/ref=nb_sb_noss_1?__mk_fr_CA=ÅMÅŽÕÑ&field-keywords=' . "$word";
    }

    sub initTranslations
    {
        my $self = shift;

        $self->{translations} = {
            publisher     => "Editeur",
            publication   => "Audible.com Release Date",
            language      => "Langue",
            isbn          => "ISBN-13",
            dimensions    => "Dimensions du produit:",
            series        => "Collection",
            pages         => "pages",
            by            => "de",
            product       => "Informations sur le produit",
            brand         => "Marque",
            details       => "Descriptif technique",
            additional    => "Informations compl",
            end           => "Votre avis",
            sponsored     => "Sponsorisé",
            description   => "Description",
            author        => "Auteur",
            translator    => "Traduction",
            artist        => "Illustration"
        };
    }
}

1;
