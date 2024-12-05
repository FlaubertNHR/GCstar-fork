package GCPlugins::GCbooks::GCAmazonPL;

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
use utf8;

use GCPlugins::GCbooks::GCAmazon;

{
    package GCPlugins::GCbooks::GCPluginAmazonPL;
    
    use base qw(GCPlugins::GCbooks::GCPluginAmazon);

    sub baseWWWamazonUrl
    {
		return "www.amazon.pl";    
    }
    
    sub getName
    {
        return "Amazon (PL)";
    }
    
    sub getLang
    {
        return 'PL';
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;

        $word = $self->setSponsored($word);
        return 'http://' . $self->baseWWWamazonUrl . "/s?k=$word&i=stripbooks&__mk_pl_PL=%C3%85M%C3%85%C5%BD%C3%95%C3%91&sprefix=$word%2Cstripbooks%2C100&ref=nb_sb_noss_1";
    }

    sub initTranslations
    {
        my $self = shift;
        
        $self->{translations} = {
            publisher     => "(Wydawca)",
            publication   => "(Data publikacji)",
            language      => "Język",
            isbn          => "ISBN-13",
            dimensions    => "Wymiary",
            series        => "Coleção",
            pages         => "Długość wersji drukowanej",
            by            => "por",
            product       => "(Informacje o tym produkcie|Informacje o produkcie)",
            brand         => "Marka",
            details       => "(Szczegóły produktu|Szczegóły techniczne)",
            additional    => "Informações complementares",
            sponsored     => "Sponsorowane",
            description   => "Opis",
            author        => "Autor",
            translator    => "Tłumacz",
            artist        => "Ilustrator",
            platform      => "Platforma",
            skip          => "Leia mais",
            end           => "Opinie o produkcie",
        };
    }
}

1;
