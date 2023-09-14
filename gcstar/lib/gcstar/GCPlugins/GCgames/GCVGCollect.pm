###################################################
#
#  Copyright 2023 Giacomo Montagner <https://www.fiverr.com/gimont>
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

package GCPlugins::GCgames::GCVGCollect;

use strict;
use utf8;

use GCPlugins::GCgames::GCgamesCommon;

{
    package GCPlugins::GCgames::GCPluginVGCollect;

    use base 'GCPlugins::GCgames::GCgamesPluginsBase';

    use GCUtils;

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        $self->{hasField} = {
            name     => 1,
            platform => 1,
            region   => 1,
        };

        $self->_initFieldsMapping();
        $self->_initPlatformMapping();

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;
        $self->{'searchingResults'} = 1;
        return $html;
    }

    sub getName
    {
        return 'VGCollect';
    }

    sub getAuthor
    {
        return '@gimont';
    }

    sub getLang
    {
        return 'EN';
    }

    sub isPreferred
    {
        return 1;
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;
        return 'https://vgcollect.com/search/%22'. $word .'%22';
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;
        return $url;
    }

    sub getCharset
    {
        my $self = shift;
        return "UTF-8";
    }

    sub _resolveFieldName
    {
        my ($self, $alias) = @_;
        my $fieldsMapping = $self->{'fieldsMapping'};
        return
            exists $fieldsMapping->{$alias} ?
            $fieldsMapping->{$alias}        :
            undef;
    }

    sub start
    {
        my ($self, $tag, $attr) = @_;

        return if ! $self->{'searchingResults'};
        if ($self->{parsingList})
        {
            if ($tag eq 'div')
            {
                # Parsing pagination
                if (exists $attr->{'class'} && $attr->{'class'} =~ 'paginate')
                {
                    $self->{'insidePagination'} = 1;
                    $self->{'grabNextPage'}     = 0;
                    $self->{'nextUrl'}          = '';
                }

                # Parsing items
                elsif (exists $attr->{'class'} && $attr->{'class'} eq 'item')
                {
                    $self->{'insideItem'}     = 1;
                    $self->{'currentItem'}    = {};
                    $self->{'currentElement'} = '';

                }
                elsif ($self->{'insideItem'})
                {
                    $self->{'insideItem'}++;
                    if (exists $attr->{'class'} && $attr->{'class'} =~ /item-(platform|name)/)
                    {
                        $self->{'currentElement'} = $1;
                    }
                }
            }
            elsif ($tag eq 'h2')
            {
                $self->{'searchingResults'} = 2;
            }
            elsif ($tag eq 'a')
            {
                # Parsing pagination
                if (exists $attr->{'class'} && $attr->{'class'} eq 'active')
                {
                    $self->{'grabNextPage'} = 1;
                }
                elsif ($self->{'grabNextPage'})
                {
                    $self->{'insidePagination'} = 0;
                    $self->{'grabNextPage'}     = 0;
                    $self->{'nextUrl'}          = $attr->{'href'}
                        unless $self->{'nextUrl'} or $attr->{'href'} !~ /http/;
                }

                # Parsing items
                elsif ($self->{'insideItem'})
                {
                    my $item = $self->{'currentItem'};
                    my $fieldName = $self->{'currentElement'};
                    if ($fieldName eq 'name')
                    {
                        $item->{'url'} = $attr->{'href'}
                            unless $item->{'url'};
                    }
                    elsif ($fieldName eq 'platform')
                    {
                        my $platformShortName = $1
                            if $attr->{'href'} =~ /([^\/]+)$/;
                        if ($platformShortName) {
                            my $platform = $self->_resolvePlatformName($platformShortName);
                            $self->_storePlatformAndRegion($item, $platform)
                                if $platform;
                        }
                    }
                }
            }
        }
        else
        {
            if ($tag eq 'h2' && exists $self->{'insideHeader'} && $self->{'insideHeader'})
            {
                $self->{'pickGameName'} = 1;
            }
            elsif ($tag eq 'div')
            {
                if (exists $attr->{'class'} && $attr->{'class'} =~ /item-header/)
                {
                    $self->{'insideHeader'} = 1;
                }
                elsif (exists $attr->{'class'} && $attr->{'class'} =~ /tab-pane/ && exists $attr->{'id'})
                {
                    $self->{'currentTab'} = $attr->{'id'};
                }
                elsif (exists $attr->{'class'} && $attr->{'class'} =~ /item-page-photos/)
                {
                    $self->{'insideImagesDiv'} = 1;
                }
                elsif (exists $self->{'insideImagesDiv'})
                {
                    $self->{'insideImagesDiv'}++;
                    if (exists $attr->{'id'} && $attr->{'id'} =~ /(item-image-(front|back|media))/)
                    {
                        $self->{'currentImage'} = $1;
                    }
                }
            }
            elsif ($tag eq 'td' && exists $self->{'currentTab'})
            {
                $self->{'currentFieldDepth'}++;
            }
            elsif ($tag eq 'img' && exists $self->{'currentImage'} && exists $attr->{'src'})
            {
                my $info  = $self->{'curInfo'};
                my $field = $self->_resolveFieldName($self->{'currentImage'});

                $info->{$field} = $attr->{'src'}
                    if $field;
            }
        }
    }

    sub _trim
    {
        my ($self, $text) = @_;
        chomp($text);
        $text =~ s/^\s+|\s+$//g;  # Remove leading and trailing whitespace
        return $text;
    }

    sub _normalizeDate
    {
        my ($self, $text) = @_;

        my (@dateElements) = split(/\s+/, lc($text));
        my $dateAsText = join(" ", @dateElements);
        my $date = GCUtils::strToTime($dateAsText, "%B %e %Y", $self->getLang());

        return $date;
    }

    sub _compareItems {
        my ($self, $itemA, $itemB) = @_;

        for my $field (qw(name platform region)) {
            my $valueA = exists $itemA->{$field} ? $itemA->{$field} : '';
            my $valueB = exists $itemB->{$field} ? $itemB->{$field} : '';
            my $result = $valueA cmp $valueB;
            return $result if $result;
        }

        return 0;
    }

    sub _resolvePlatformName
    {
        my ($self, $shortName) = @_;
        return $self->{'platformMapping'}->{$shortName};
    }

    sub _storePlatformAndRegion {
        my ($self, $item, $text) = @_;

        if ($text =~ /(.+) \[(\w+)\]/)
        {
            $item->{'platform'} = $1;
            $item->{'region'}   = $2;
        }
        else
        {
            $item->{'platform'} = $text;
        }
    }

    sub text
    {
        my ($self, $text) = @_;

        $text = $self->_trim($text);
        return if ! $text || ! $self->{'searchingResults'};

        if ($self->{parsingList})
        {
            if ($self->{'insideItem'})
            {
                if ($self->{'currentElement'})
                {
                    my $item = $self->{'currentItem'};
                    my $fieldName = $self->{'currentElement'};
                    if (!exists $item->{$fieldName})
                    {
                        if ($fieldName eq 'platform' && ! exists $item->{'platform'})
                        {
                            $self->_storePlatformAndRegion($item, $text);
                        }
                        else
                        {
                            $item->{$fieldName} = $text;
                        }
                    }
                }
            }
            elsif ($self->{'searchingResults'} eq 2)
            {
                $self->{'searchingResults'} = ($text =~ m/^0 result/) ? 0 : 3;
            }
        }
        else
        {
            if (exists $self->{'pickGameName'} && $self->{'pickGameName'})
            {
                my $info = $self->{'curInfo'};
                $info->{'name'} = $text
                    if $text ne 'NA';
                delete $self->{'pickGameName'};
                delete $self->{'insideHeader'};
            }
            elsif (exists $self->{'currentFieldDepth'})
            {
                if ($self->{'currentFieldDepth'} == 1 && !exists $self->{'currentField'})
                {
                    my $field = $self->_resolveFieldName($text);

                    $self->{'currentField'} = $field
                        if $field;
                }
                elsif ($self->{'currentFieldDepth'} == 2)
                {
                    if (exists $self->{'currentField'} && $self->{'currentField'} ne '')
                    {
                        if ($text ne 'NA')
                        {
                            my $field = $self->{'currentField'};
                            my $info  = $self->{'curInfo'};

                            if ($field eq 'released')
                            {
                                my $releaseDate = $self->_normalizeDate($text);
                                $info->{$field} = $releaseDate;
                            }
                            elsif ($field eq 'platform')
                            {
                                $self->_storePlatformAndRegion($info, $text);
                            }
                            elsif ($field eq 'description')
                            {
                                my $currentDescription = $info->{'description'};
                                if ($currentDescription) {
                                    $currentDescription .= "\n";
                                }
                                $currentDescription .= $text;
                                $info->{'description'} = $currentDescription;
                            }
                            else
                            {
                                $info->{$field} = $text
                                    if $field;
                            }

                            unless ($field eq 'description')
                            {
                                delete $self->{'currentField'};
                                delete $self->{'currentFieldDepth'};
                            }
                        }
                    }
                }
            }
        }
    }

    sub end {
        my ($self, $tag) = @_;

        if ($self->{parsingList})
        {
            if ($tag eq 'div')
            {
                if ($self->{'insidePagination'})
                {
                    $self->{'insidePagination'}--;
                }
                elsif ($self->{'insideItem'})
                {
                    $self->{'insideItem'}--;
                    if (!$self->{'insideItem'})
                    {
                        push @{$self->{'itemsList'}}, $self->{'currentItem'};
                        $self->{'itemIdx'}     = scalar @{$self->{'itemsList'}} - 1;
                        $self->{'currentItem'} = {};
                    }
                }
            }
            elsif ($tag eq 'html')
            {
                $self->{'itemsList'} = [ sort { $self->_compareItems($a, $b) } @{$self->{'itemsList'}} ];
            }
        }
        else
        {
            if ($tag eq 'html')
            {
                my $info = $self->{'curInfo'};
                delete $info->{''};
            }
            elsif ($tag eq 'div')
            {
                if ($self->{'currentTab'})
                {
                    delete $self->{'currentTab'}
                        if exists $self->{'currentTab'};
                    delete $self->{'currentImage'}
                        if exists $self->{'currentImage'};
                }

                if (exists $self->{'insideImagesDiv'})
                {
                    if ($self->{'currentImage'})
                    {
                        delete $self->{'currentImage'};
                    }

                    $self->{'insideImagesDiv'}--;
                    if (!$self->{'insideImagesDiv'})
                    {
                        delete $self->{'insideImagesDiv'};
                    }
                }
            }
            elsif ($tag eq 'tr' && $self->{'currentFieldDepth'}) {
                delete $self->{'currentField'};
                delete $self->{'currentFieldDepth'};
            }
        }
    }

    sub _initFieldsMapping
    {
        my $self = shift;
        $self->{'fieldsMapping'} = {
            'Barcode:'         => 'ean',
            'Box Text:'        => 'description',
            'Description:'     => 'description',
            'Developer(s):'    => 'developer',
            'Genre:'           => 'genre',
            'Item Number:'     => 'serialnumber',
            'Platform:'        => 'platform',
            'Publisher(s):'    => 'editor',
            'Release Date:'    => 'released',
            'item-image-front' => 'boxpic',
            'item-image-back'  => 'screenshot1',
            'item-image-media' => 'screenshot2',
        };
    }

    sub _initPlatformMapping
    {
        my $self = shift;
        $self->{'platformMapping'} = {
            "2600accessoryna"              =>  "Atari 2600 Accessory",
            "2600au"                       =>  "Atari 2600 [AU]",
            "2600eu"                       =>  "Atari 2600 [EU]",
            "2600hardware"                 =>  "Atari 2600 Consoles",
            "2800"                         =>  "Atari 2800",
            "360demo"                      =>  "Xbox 360 Demo",
            "3DO"                          =>  "3DO [NA]",
            "3doaccessory"                 =>  "3DO Accessory",
            "3dodemo"                      =>  "3DO Demo",
            "3doeu"                        =>  "3DO [EU]",
            "3dohardware"                  =>  "3DO Consoles",
            "3dojp"                        =>  "3DO [JP]",
            "3dsaccessory"                 =>  "Nintendo 3DS Accessory",
            "3dsau"                        =>  "Nintendo 3DS [AU]",
            "3dscn"                        =>  "Nintendo 3DS [CN]",
            "3dsdemo"                      =>  "Nintendo 3DS Demo",
            "3dseshopau"                   =>  "Nintendo eShop (3DS) [AU]",
            "3dseshopeu"                   =>  "Nintendo eShop (3DS) [EU]",
            "3dseshopjp"                   =>  "Nintendo eShop (3DS) [JP]",
            "3dseshop"                     =>  "Nintendo eShop (3DS) [NA]",
            "3dseu"                        =>  "Nintendo 3DS [EU]",
            "3dshardware"                  =>  "Nintendo 3DS Consoles",
            "3dsjp"                        =>  "Nintendo 3DS [JP]",
            "3dskr"                        =>  "Nintendo 3DS [KR]",
            "3ds"                          =>  "Nintendo 3DS [NA]",
            "5200accessory"                =>  "Atari 5200 Accessory",
            "5200hardware"                 =>  "Atari 5200 Consoles",
            "7800accessory"                =>  "Atari 7800 Accessory",
            "7800hardware"                 =>  "Atari 7800 Consoles",
            "accessory"                    =>  "Other Accessory",
            "acornelectron"                =>  "Acorn Electron",
            "actionmax"                    =>  "Action Max [NA]",
            "adventurevision"              =>  "Adventure Vision",
            "amico"                        =>  "Amico",
            "amigaaccessory"               =>  "Amiga Accessory",
            "amiga"                        =>  "Amiga [NA]",
            "amigaau"                      =>  "Amiga [AU]",
            "amigaeu"                      =>  "Amiga [EU]",
            "amigahardware"                =>  "Amiga Computers",
            "amiibocards"                  =>  "Amiibo Cards [NA]",
            "amiibocardseu"                =>  "Amiibo Cards [EU]",
            "amiibocardsjp"                =>  "Amiibo Cards [JP]",
            "amiibofigures"                =>  "Amiibo Figures [NA]",
            "amiibofigureseu"              =>  "Amiibo Figures [EU]",
            "amiibofiguresjp"              =>  "Amiibo Figures [JP]",
            "amstradcpceu"                 =>  "Amstrad CPC",
            "amstradcpchardware"           =>  "Amstrad Computers",
            "amstradpcwsw"                 =>  "Amstrad PCW",
            "androidgames"                 =>  "Android",
            "apfmp1000"                    =>  "APF MP1000",
            "apfmp1000hw"                  =>  "APF Consoles",
            "apple2"                       =>  "Apple II",
            "apple2hardwarena"             =>  "Apple II Computers",
            "appleiiaccessory"             =>  "Apple II Accessory",
            "appleiigs"                    =>  "Apple IIGS",
            "applemacau"                   =>  "Apple Macintosh [AU]",
            "applemaceu"                   =>  "Apple Macintosh [EU]",
            "applemacjp"                   =>  "Apple Macintosh [JP]",
            "applemacna"                   =>  "Apple Macintosh [NA]",
            "applepippin"                  =>  "Apple Pippin",
            "arcade"                       =>  "Arcade Cabinets",
            "arcadecon"                    =>  "Arcade Boards",
            "arcadehw"                     =>  "Arcade Hardware",
            "arcadia2001eu"                =>  "Arcadia 2001 [EU]",
            "arcadia2001hardware"          =>  "Arcadia 2001 Consoles",
            "arcadia2001na"                =>  "Arcadia 2001 [NA]",
            "archimedes"                   =>  "Acorn Archimedes",
            "astrocade"                    =>  "Bally Astrocade",
            "astrocadedemo"                =>  "Bally Astrocade Demo",
            "astrocadehardware"            =>  "Bally Astrocade Consoles",
            "atari2600"                    =>  "Atari 2600 [NA]",
            "atari2600br"                  =>  "Atari 2600 [BR]",
            "atari5200"                    =>  "Atari 5200",
            "atari7800"                    =>  "Atari 7800 [NA]",
            "atari7800eu"                  =>  "Atari 7800 [EU]",
            "atari8bitcart"                =>  "Atari 8-Bit (cartridges)",
            "atari8bitcompaccessory"       =>  "Atari 8-Bit Accessory",
            "atari8bitdisk"                =>  "Atari 8-Bit (disks)",
            "atari8bittapes"               =>  "Atari 8-Bit (cassettes)",
            "ataricomputerhardware"        =>  "Atari 8-Bit Computers",
            "atarijaghardware"             =>  "Atari Jaguar Consoles",
            "atarilynxaccessory            "   => "Atari Lynx Accessory",
            "atarilynxhardware"            =>  "Atari Lynx Consoles",
            "ataristaccessory"             =>  "Atari ST Accessory",
            "atarist"                      =>  "Atari ST [NA]",
            "ataristeu"                    =>  "Atari ST [EU]",
            "ataristhardware"              =>  "Atari ST Computers",
            "atarivcsacc"                  =>  "Atari VCS Accessory",
            "atarivcshw"                   =>  "Atari VCS Consoles",
            "atarivcsstore"                =>  "Atari VCS Store",
            "atmosga"                      =>  "Atmos",
            "atomiswave"                   =>  "Sammy Atomiswave cartridges",
            "ballyacc"                     =>  "Bally Accessory",
            "bandaihw"                     =>  "Bandai Consoles",
            "bandaitvjack5000"             =>  "Bandai TV Jack 5000",
            "bbcmicroeu"                   =>  "BBC Micro",
            "bbcmicrohardware"             =>  "BBC Micro Computers",
            "blackberry"                   =>  "BlackBerry",
            "blazehw"                      =>  "Blaze Consoles",
            "c16eu"                        =>  "Commodore 16",
            "c16hardware"                  =>  "Commodore 16 Computers",
            "c64accessory"                 =>  "Commodore 64 Accessory",
            "c64au"                        =>  "Commodore 64 Cassettes [AU]",
            "c64cartseu"                   =>  "Commodore 64 Cartridges [EU]",
            "c64cartsna"                   =>  "Commodore 64 Cartridges [NA]",
            "c64diskseu"                   =>  "Commodore 64 Disks [EU]",
            "c64disksna"                   =>  "Commodore 64 Disks [NA]",
            "c64eu"                        =>  "Commodore 64 Cassettes [EU]",
            "camputerslynx"                =>  "Camputers Lynx",
            "casiohardware"                =>  "Casio Computers",
            "casioloopy"                   =>  "Casio Loopy",
            "cd32"                         =>  "Amiga CD32 [EU]",
            "cd32ca"                       =>  "Amiga CD32 [CA]",
            "cd32hardware"                 =>  "Amiga CD32 Consoles",
            "cdi"                          =>  "CD-i [NA]",
            "cdidemo"                      =>  "CD-i Demo",
            "cdieu"                        =>  "CD-i [EU]",
            "cdijp"                        =>  "CD-i [JP]",
            "cdimovieseu"                  =>  "CD-i Movies [EU]",
            "cdimoviesna"                  =>  "CD-i Movies [NA]",
            "cdtveu"                       =>  "Commodore CDTV [EU]",
            "cdtvna"                       =>  "Commodore CDTV [NA]",
            "colecoaccessory"              =>  "Coleco Accessory",
            "colecoadam"                   =>  "Coleco Adam",
            "colecohardware"               =>  "Coleco Consoles",
            "colecovisionau"               =>  "ColecoVision [AU]",
            "colecovision"                 =>  "ColecoVision [NA]",
            "colecovisioneu"               =>  "ColecoVision [EU]",
            "com64hardware"                =>  "Commodore 64 Computers",
            "comics"                       =>  "Comics",
            "commodore64cartridgesau"      =>  "Commodore 64 Cartridges [AU]",
            "commodore64na"                =>  "Commodore 64 Cassettes [NA]",
            "commodoremax"                 =>  "Commodore Max",
            "commodoremaxhw"               =>  "Commodore Max Computers",
            "commodorepet"                 =>  "Commodore PET",
            "compactvision"                =>  "Compact Vision",
            "cougarboybr"                  =>  "Cougar Boy",
            "cougarboyhardware"            =>  "Cougar Boy Consoles",
            "cps2"                         =>  "CP System II B Boards",
            "cps3"                         =>  "CP System III Carts and CDs",
            "creativision"                 =>  "CreatiVision",
            "cybervisionhw"                =>  "Cybervision Computers",
            "dcaccessory"                  =>  "Sega Dreamcast Accessory",
            "dcau"                         =>  "Sega Dreamcast [AU]",
            "dceu"                         =>  "Sega Dreamcast [EU]",
            "dchardware"                   =>  "Sega Dreamcast Consoles",
            "dcjp"                         =>  "Sega Dreamcast [JP]",
            "dc"                           =>  "Sega Dreamcast [NA]",
            "dedicatedconsoles"            =>  "Dedicated Consoles",
            "dedvraccessory"               =>  "Dedicated VR Accessory",
            "dedvrgames"                   =>  "Dedicated VR Games",
            "dedvrhw"                      =>  "Dedicated VR Consoles",
            "didj"                         =>  "Didj",
            "digiblasteu"                  =>  "digiBlast",
            "digiblasthardware"            =>  "digiBlast Consoles",
            "disneyinfinity"               =>  "Disney Infinity Figures/Power Discs/Play",
            "dragon32"                     =>  "Dragon 32",
            "dragonhw"                     =>  "Dragon Computers",
            "dreamcastbr"                  =>  "Sega Dreamcast [BR]",
            "dreamcastdemo"                =>  "Sega Dreamcast Demo",
            "dsdemo"                       =>  "Nintendo DS Demo",
            "dsi"                          =>  "Nintendo DSi [NA]",
            "dsishopeu"                    =>  "DSi Shop [EU]",
            "dsishopjp"                    =>  "DSi Shop [JP]",
            "dsishopna"                    =>  "DSi Shop [NA]",
            "dskr"                         =>  "Nintendo DS [KR]",
            "enterprisecomputers"          =>  "Enterprise Computers",
            "enterprisegames"              =>  "Enterprise 64",
            "entexhardware"                =>  "Entex Consoles",
            "epicgames"                    =>  "Epic Games",
            "epochcassettevision"          =>  "Cassette Vision",
            "epochw"                       =>  "Epoch Consoles",
            "ereadercards"                 =>  "e-Reader Cards",
            "eshopswitchau"                =>  "Nintendo eShop (Switch) [AU]",
            "eshopswitchbr"                =>  "Nintendo eShop (Switch) [BR]",
            "eshopswitcheu"                =>  "Nintendo eShop (Switch) [EU]",
            "eshopswitchjp"                =>  "Nintendo eShop (Switch) [JP]",
            "eshopswitchna"                =>  "Nintendo eShop (Switch) [NA]",
            "eshopwiiuau"                  =>  "Nintendo eShop (Wii U) [AU]",
            "eshopwiiueu"                  =>  "Nintendo eShop (Wii U) [EU]",
            "eshopwiiujp"                  =>  "Nintendo eShop (Wii U) [JP]",
            "eshopwiiu"                    =>  "Nintendo eShop (Wii U) [NA]",
            "evercade"                     =>  "Blaze Evercade",
            "fairchildcf"                  =>  "Fairchild Channel F",
            "fairchildcfhardware"          =>  "Fairchild Channel F Consoles",
            "famicomdisksystem"            =>  "Famicom Disk System",
            "famicom                       "   => "Famicom [JP]",
            "famicomhk"                    =>  "Famicom [HK]",
            "fmtowns"                      =>  "FM Towns",
            "fmtownsmarty"                 =>  "FM Towns Marty",
            "fujitsufm7"                   =>  "Fujitsu FM-7",
            "fujitsuhw"                    =>  "Fujitsu Computers",
            "gakkenhw"                     =>  "Gakken Consoles",
            "Gamate"                       =>  "Gamate",
            "gamatehw"                     =>  "Gamate Consoles",
            "gamboykr"                     =>  "Samsung Handy GamBoy",
            "gamboy"                       =>  "Samsung GamBoy / Aladdin Boy",
            "gamecomaccessory"             =>  "Game.com Accessory",
            "gamecomhardware"              =>  "Game.com Consoles",
            "gamecomna"                    =>  "Game.com",
            "gamecubeau"                   =>  "GameCube [AU]",
            "gamecubedemo"                 =>  "GameCube Demo",
            "gamegearaccessory"            =>  "Sega Game Gear Accessory",
            "gamegearbr"                   =>  "Sega Game Gear [BR]",
            "gamegeartw"                   =>  "Sega Game Gear [CN]",
            "gameking"                     =>  "GameKing",
            "gamekinghardware"             =>  "GameKing Consoles",
            "gamemaster"                   =>  "Game Master",
            "gamepark"                     =>  "Game Park",
            "gameparkhw"                   =>  "Game Park Consoles",
            "gameplus"                     =>  "Game Plus",
            "gamewatch"                    =>  "Game & Watch",
            "gamewave"                     =>  "Game Wave",
            "gbaaccessory"                 =>  "Game Boy Advance Accessory",
            "gbaau"                        =>  "Game Boy Advance [AU]",
            "gbaccessory"                  =>  "Game Boy Accessory",
            "gbaeu"                        =>  "Game Boy Advance [EU]",
            "gba"                          =>  "Game Boy Advance [NA]",
            "gbahardware"                  =>  "Game Boy Advance Consoles",
            "gbajp"                        =>  "Game Boy Advance [JP]",
            "gbau"                         =>  "Game Boy [AU]",
            "gbcaccessory"                 =>  "Game Boy Color Accessory",
            "gbcau"                        =>  "Game Boy Color [AU]",
            "gbceu"                        =>  "Game Boy Color [EU]",
            "gbc"                          =>  "Game Boy Color [NA]",
            "gbchardware"                  =>  "Game Boy Color Consoles",
            "gbcn"                         =>  "Game Boy [CN]",
            "gbeu"                         =>  "Game Boy [EU]",
            "gb"                           =>  "Game Boy [NA]",
            "gbhardware"                   =>  "Game Boy Consoles",
            "gbjp"                         =>  "Game Boy [JP]",
            "gcaccessory"                  =>  "GameCube Accessory",
            "gceu"                         =>  "GameCube [EU]",
            "gc"                           =>  "GameCube [NA]",
            "gchardware"                   =>  "GameCube Consoles",
            "gcjp"                         =>  "GameCube [JP]	",
            "gckr"                         =>  "GameCube [KR]",
            "genmegadriveaccessory"        =>  "Sega Genesis/Mega Drive Accessory",
            "genmegadrivehardware"         =>  "Sega Genesis/Mega Drive Consoles",
            "gen"                          =>  "Sega Genesis",
            "gizmondoeu"                   =>  "Gizmondo [EU]",
            "gizmondo"                     =>  "Gizmondo [NA]",
            "gizmondohardware"             =>  "Gizmondo Consoles",
            "gogcom"                       =>  "GOG.com",
            "gp2xwiz"                      =>  "GP2X Wiz",
            "gp32"                         =>  "GP32",
            "gpcjp"                        =>  "Game Boy Color [JP]	",
            "grandstandsega1000au"         =>  "Grandstand Sega",
            "grundigvc4000"                =>  "Grundig Super Play 4000",
            "gx4000"                       =>  "Amstrad GX4000",
            "gx4000hardware"               =>  "Amstrad GX4000 Consoles",
            "hardwareother"                =>  "Other Consoles",
            "hartunghw"                    =>  "Hartung Consoles",
            "hitachis1"                    =>  "Hitachi S1",
            "hyperscan"                    =>  "Hyperscan",
            "hyundaicomboy"                =>  "Hyundai Comboy",
            "intellivisionaccessories"     =>  "Intellivision Accessory",
            "intellivisiondemo"            =>  "Intellivision Demo",
            "intellivisioneu"              =>  "Intellivision [EU]",
            "intellivisionhardware"        =>  "Intellivision Consoles",
            "intellivision"                =>  "Intellivision [NA]",
            "interactivevideoconsoles"     =>  "Interactive Video Consoles",
            "interstateconsoles"           =>  "Interstate Consoles",
            "iosgames"                     =>  "iOS",
            "ique"                         =>  "Nintendo iQue",
            "j2me"                         =>  "J2ME",
            "jaguaraccesoryna"             =>  "Atari Jaguar Accessory",
            "jaguar"                       =>  "Atari Jaguar",
            "jaguarcd"                     =>  "Atari Jaguar CD",
            "jaguardemo"                   =>  "Atari Jaguar CD Demo",
            "johnsandssega"                =>  "John Sands Sega",
            "jupiterace"                   =>  "Jupiter Ace",
            "jupiterhw"                    =>  "Jupiter Computers",
            "kinectlabs"                   =>  "Kinect Fun Labs",
            "koeihw"                       =>  "Koei Consoles",
            "konamilcd"                    =>  "Konami LCD",
            "laser200"                     =>  "Laser 200",
            "laseractivehardware"          =>  "Pioneer LaserActive Consoles",
            "laseractive"                  =>  "Pioneer LaserActive [NA]",
            "lcdgames"                     =>  "LCD Games",
            "leapfroghw"                   =>  "LeapFrog Consoles",
            "leappad"                      =>  "LeapPad",
            "leapster"                     =>  "Leapster",
            "leaptv"                       =>  "LeapTV",
            "legodimensions"               =>  "Lego Dimensions Figures",
            "ljnhw"                        =>  "LJN Consoles",
            "loopyaccessory"               =>  "Casio Accessory",
            "loopyhardware"                =>  "Casio Consoles",
            "lynx"                         =>  "Atari Lynx [NA]",
            "lynxeu"                       =>  "Atari Lynx [EU]",
            "magazine"                     =>  "Magazines",
            "magnavoxodyssey"              =>  "Magnavox Odyssey",
            "mattelacc"                    =>  "Mattel Accessory",
            "mattelaquarius"               =>  "Mattel Aquarius",
            "mattelhandheld"               =>  "Mattel Handheld",
            "mattelhw"                     =>  "Mattel Consoles",
            "megacdau"                     =>  "Sega Mega CD [AU]",
            "megacdeu"                     =>  "Sega Mega CD [EU]",
            "megacdkr"                     =>  "Samsung CD Aladdin Boy",
            "megacd"                       =>  "Sega Mega-CD [JP]",
            "megadriveau"                  =>  "Sega Mega Drive [AU]",
            "megadrivebrazil"              =>  "Sega Mega Drive [BR]",
            "megadrivecn"                  =>  "Sega Mega Drive [CN]",
            "megadriveeu"                  =>  "Sega Mega Drive [EU]",
            "megadrivejp"                  =>  "Sega Mega Drive [JP]",
            "megadrivekr"                  =>  "Sega Mega Drive [KR]",
            "megaduckeu"                   =>  "Mega Duck",
            "megaduckhardware"             =>  "Mega Duck Consoles",
            "megaplay"                     =>  "Sega Mega Play",
            "megatech"                     =>  "Sega Mega-Tech System",
            "merchmisc"                    =>  "Miscellaneous",
            "microvisioneu"                =>  "Microvision [EU]",
            "microvisionhardware"          =>  "Microvision Consoles",
            "microvision"                  =>  "Microvision [NA]",
            "mobigo"                       =>  "VTech MobiGo",
            "msx2eu"                       =>  "MSX2 [EU]",
            "msx2"                         =>  "MSX2 [JP]",
            "msxbr"                        =>  "MSX [BR]",
            "msxeu"                        =>  "MSX [EU]",
            "msxhardware"                  =>  "MSX Computers",
            "msxkr"                        =>  "MSX [KR]",
            "msx"                          =>  "MSX [JP]",
            "msxturbor"                    =>  "MSX TurboR",
            "mxsx2plus"                    =>  "MSX2+",
            "mylifehw"                     =>  "My Life Consoles",
            "mylife"                       =>  "My Life",
            "n64accessory"                 =>  "Nintendo 64 Accessory",
            "n64au"                        =>  "Nintendo 64 [AU]",
            "n64cn"                        =>  "Nintendo 64 [CN]",
            "n64dd"                        =>  "Nintendo 64DD",
            "n64demo"                      =>  "Nintendo 64 Demo",
            "n64eu"                        =>  "Nintendo 64 [EU]",
            "n64hardware"                  =>  "Nintendo 64 Consoles",
            "n64jp"                        =>  "Nintendo 64 [JP]",
            "n64"                          =>  "Nintendo 64 [NA]",
            "naomi2"                       =>  "Sega NAOMI 2 cartridges",
            "naomigdrom"                   =>  "Sega NAOMI GD-ROM",
            "naomijp"                      =>  "Sega NAOMI cartridges",
            "ndsaccesory"                  =>  "Nintendo DS Accessory",
            "ndsau"                        =>  "Nintendo DS [AU]",
            "ndseu"                        =>  "Nintendo DS [EU]",
            "ndshardware"                  =>  "Nintendo DS Consoles",
            "ndsjp"                        =>  "Nintendo DS [JP]",
            "nds"                          =>  "Nintendo DS [NA]",
            "necpc6001"                    =>  "NEC PC-6001",
            "necpc80xhw"                   =>  "NEC PC-8000 Computers",
            "necpc80x"                     =>  "NEC PC-8000",
            "neocdhardware"                =>  "Neo Geo CD Consoles",
            "neogeo64"                     =>  "SNK Hyper Neo Geo 64",
            "neogeoaccessory"              =>  "Neo Geo Accessory",
            "neogeocdeu"                   =>  "Neo Geo CD [EU]",
            "neogeocdjp"                   =>  "Neo Geo CD [JP]",
            "neogeocdus"                   =>  "Neo Geo CD [US]",
            "neogeoeu"                     =>  "Neo Geo AES [EU]",
            "neogeohardware"               =>  "Neo Geo Consoles",
            "neogeojp"                     =>  "Neo Geo AES [JP]",
            "neogeomvseu"                  =>  "Neo Geo MVS [EU]",
            "neogeomvsjp"                  =>  "Neo Geo MVS [JP]",
            "neogeomvs"                    =>  "Neo Geo MVS [NA]",
            "neogeopocketacc"              =>  "Neo Geo Pocket Accessory",
            "neogeopocketcolorjp"          =>  "Neo Geo Pocket Color [JP]",
            "neogeopocketcoloteu"          =>  "Neo Geo Pocket Color [EU]",
            "neogeopocketeu"               =>  "Neo Geo Pocket [EU]",
            "neogeopocketjp"               =>  "Neo Geo Pocket [JP]",
            "neogeopocketna"               =>  "Neo Geo Pocket [NA]",
            "neogeopocket"                 =>  "Neo Geo Pocket Color [US]",
            "neogeous"                     =>  "Neo Geo AES [US]",
            "neogeoxaccessory"             =>  "Neo Geo X Accessory",
            "neogeoxhardware"              =>  "Neo Geo X Consoles",
            "neogeox"                      =>  "Neo Geo X",
            "neopockethardware"            =>  "Neo Geo Pocket Consoles",
            "nesaccessory"                 =>  "NES/Famicom Accessory",
            "nesau"                        =>  "Nintendo Entertainment System [AU]",
            "nesbrazil"                    =>  "Nintendo Entertainment System [BR]",
            "nesca"                        =>  "Nintendo Entertainment System [CA]",
            "neseu"                        =>  "Nintendo Entertainment System [EU]	",
            "neshardware"                  =>  "NES/Famicom Consoles",
            "neshk"                        =>  "Nintendo Entertainment System [HK]",
            "nes"                          =>  "Nintendo Entertainment System [US]",
            "ngageau"                      =>  "N-Gage [AU]",
            "ngageeu"                      =>  "N-Gage [EU]",
            "ngagehardware"                =>  "N-Gage Consoles",
            "ngage"                        =>  "N-Gage [NA]",
            "nichibutsuhw"                 =>  "Nichibutsu Consoles",
            "nintendominiclassics"         =>  "Nintendo Mini Classics",
            "nuonhw"                       =>  "NUON Consoles",
            "nuon"                         =>  "NUON",
            "odyssey2accessory"            =>  "Magnavox Odyssey2 Accessory",
            "odyssey2brazil"               =>  "Phillips Odyssey",
            "odyssey2europe"               =>  "Philips Videopac",
            "odyssey2hardware"             =>  "Magnavox Odyssey2 Consoles",
            "odyssey2jp"                   =>  "Magnavox Odyssey2 [JP]",
            "odyssey2na"                   =>  "Magnavox Odyssey2 [NA]",
            "odysseyhardware"              =>  "Magnavox Odyssey Consoles",
            "olivettim20"                  =>  "Olivetti M20",
            "oric"                         =>  "Oric",
            "os2warp"                      =>  "OS/2 Warp",
            "other"                        =>  "Other Games",
            "ouyaacc"                      =>  "OUYA Accessory",
            "ouyagames"                    =>  "OUYA",
            "ouyahw"                       =>  "OUYA Consoles",
            "palladiumtelecassetten"       =>  "Palladium Tele-Cassette",
            "palmos"                       =>  "Palm OS",
            "palmtexhw"                    =>  "Palmtex Consoles",
            "palmtexsupermicro"            =>  "Super Micro",
            "pasogo"                       =>  "PasoGo",
            "pc50xhw"                      =>  "PC-50x Consoles",
            "pc50x"                        =>  "PC-50x",
            "pc88hardware"                 =>  "NEC PC-88 Computers",
            "pc88"                         =>  "NEC PC-88",
            "pc98hardware"                 =>  "NEC PC-98 Computers",
            "pc98"                         =>  "NEC PC-98",
            "pcaccessory"                  =>  "PC Accessory",
            "pcau"                         =>  "PC [AU]",
            "pcbrazil"                     =>  "PC [BR]",
            "pcchina"                      =>  "PC [CN]",
            "pcdemo"                       =>  "PC Demo",
            "pcdigitalna"                  =>  "PC - Digital Download",
            "pcenginecdjp"                 =>  "PC Engine CD",
            "pcenginejp"                   =>  "PC Engine",
            "pceu"                         =>  "PC [EU]",
            "pcfx"                         =>  "PC-FX",
            "pcjp"                         =>  "PC [JP]",
            "pckorea"                      =>  "PC [KR]",
            "pc"                           =>  "PC [NA]",
            "philipsaccessory"             =>  "Philips Accessory",
            "philipshw"                    =>  "Philips Consoles",
            "phillipsin2it"                =>  "Philips in2it",
            "picobeenajp"                  =>  "Sega Advanced Pico Beena",
            "picoeu"                       =>  "Sega Pico [EU]",
            "picohardware"                 =>  "Sega Pico Consoles",
            "picojp"                       =>  "Sega Pico [JP]",
            "pinball"                      =>  "Pinball Machines",
            "pioneerlaseractivejp"         =>  "Pioneer LaserActive [JP]",
            "playchoice10"                 =>  "Nintendo PlayChoice 10",
            "playdate"                     =>  "Playdate",
            "playdia"                      =>  "Playdia",
            "playskoolion"                 =>  "Playskool Ion",
            "playstation2hardware"         =>  "PlayStation 2 Consoles",
            "playstation3hardware"         =>  "PlayStation 3 Consoles",
            "playstationhardware"          =>  "PlayStation Consoles",
            "pokeminihardware"             =>  "Pokemon Mini Consoles",
            "pokemonminieu"                =>  "Pokémon Mini [EU]",
            "pokemonminijp"                =>  "Pokémon Mini [JP]",
            "pokemonmini"                  =>  "Pokémon Mini [NA]",
            "prinztronictournament"        =>  "Prinztronic Tournament",
            "prinztronicvc6000"            =>  "Prinztronic VC6000",
            "profweissalles"               =>  "Prof. Weiss-Alles",
            "ps1accessory"                 =>  "PlayStation Accessory",
            "ps1au"                        =>  "PlayStation [AU]",
            "ps1classicseu"                =>  "PSone Classics [EU]",
            "ps1classicsjp"                =>  "PSone Classics [JP]",
            "ps1classics"                  =>  "PSone Classics [NA]",
            "ps1cn"                        =>  "PlayStation [CN]",
            "ps1demo"                      =>  "PlayStation Demo",
            "ps1eu"                        =>  "PlayStation [EU]",
            "ps1jp"                        =>  "PlayStation [JP]",
            "ps1kr"                        =>  "PlayStation [KR]",
            "ps1"                          =>  "PlayStation [NA]",
            "ps2accessory"                 =>  "PlayStation 2 Accessory",
            "ps2au"                        =>  "PlayStation 2 [AU]",
            "ps2classicseu"                =>  "PlayStation 2 Classics [EU]",
            "ps2classicsjp"                =>  "PlayStation 2 Classics [JP]",
            "ps2classics"                  =>  "PlayStation 2 Classics [NA]",
            "ps2cn"                        =>  "PlayStation 2 [CN]",
            "ps2demo"                      =>  "PlayStation 2 Demo",
            "ps2eu"                        =>  "PlayStation 2 [EU]",
            "ps2jp"                        =>  "PlayStation 2 [JP]",
            "ps2kr"                        =>  "PlayStation 2 [KR]",
            "ps2"                          =>  "PlayStation 2 [NA]",
            "ps3accessory"                 =>  "PlayStation 3 Accessory",
            "ps3au"                        =>  "PlayStation 3 [AU]",
            "ps3br"                        =>  "PlayStation 3 [BR]",
            "ps3cn"                        =>  "PlayStation 3 [CN]",
            "ps3demo"                      =>  "PlayStation 3 Demo",
            "ps3eu"                        =>  "PlayStation 3 [EU]",
            "ps3jp"                        =>  "PlayStation 3 [JP]",
            "ps3kr"                        =>  "PlayStation 3 [KR]",
            "ps3"                          =>  "PlayStation 3 [NA]",
            "ps4accessory"                 =>  "PlayStation 4 Accessory",
            "ps4au"                        =>  "PlayStation 4 [AU]",
            "ps4br"                        =>  "PlayStation 4 [BR]",
            "ps4cn"                        =>  "PlayStation 4 [CN]",
            "ps4demo"                      =>  "PlayStation 4 Demo",
            "ps4eu"                        =>  "PlayStation 4 [EU]",
            "ps4hardware"                  =>  "PlayStation 4 Consoles",
            "ps4jp"                        =>  "PlayStation 4 [JP]",
            "ps4kr"                        =>  "PlayStation 4 [KR]",
            "ps4"                          =>  "PlayStation 4 [NA]",
            "ps4tw"                        =>  "PlayStation 4 [TW]",
            "ps5acc"                       =>  "PlayStation 5 Accessory",
            "ps5au"                        =>  "PlayStation 5 [AU]",
            "ps5br"                        =>  "PlayStation 5 [BR]",
            "ps5cn"                        =>  "PlayStation 5 [CN]",
            "ps5demo"                      =>  "PlayStation 5 Demo",
            "ps5eu"                        =>  "PlayStation 5 [EU]",
            "ps5hardware"                  =>  "PlayStation 5 Consoles",
            "ps5jp"                        =>  "PlayStation 5 [JP]",
            "ps5kr"                        =>  "PlayStation 5 [KR]",
            "ps5na"                        =>  "PlayStation 5 [NA]",
            "ps5tw"                        =>  "PlayStation 5 [TW]",
            "psionseries3"                 =>  "Psion Series 3",
            "psminieu"                     =>  "PlayStation Mini [EU]",
            "psmini"                       =>  "PlayStation Mini [NA]",
            "psn"                          =>  "PlayStation Network (PS3) [NA]",
            "psnps3eu"                     =>  "PlayStation Network (PS3) [EU]",
            "psnps3jp"                     =>  "PlayStation Network (PS3) [JP]",
            "psnps4eu"                     =>  "PlayStation Network (PS4) [EU]",
            "psnps4jp"                     =>  "PlayStation Network (PS4) [JP]",
            "psnps4kr"                     =>  "PlayStation Network (PS4) [KR]",
            "psnps4"                       =>  "PlayStation Network (PS4) [NA]",
            "psnps5eu"                     =>  "PlayStation Network (PS5) [EU]",
            "psnps5jp"                     =>  "PlayStation Network (PS5) [JP]",
            "psnps5kr"                     =>  "PlayStation Network (PS5) [KR]",
            "psnps5na"                     =>  "PlayStation Network (PS5) [NA]",
            "psnpspeu"                     =>  "PlayStation Network (PSP) [EU]",
            "psnpspjp"                     =>  "PlayStation Network (PSP) [JP]",
            "psnpsp"                       =>  "PlayStation Network (PSP) [NA]",
            "psnvitaeu"                    =>  "PlayStation Network (Vita) [EU]",
            "psnvitajp"                    =>  "PlayStation Network (Vita) [JP]",
            "psnvita"                      =>  "PlayStation Network (Vita) [NA]",
            "pspaccessory"                 =>  "PlayStation Portable Accessory",
            "pspau"                        =>  "PlayStation Portable [AU]",
            "pspcn"                        =>  "PlayStation Portable [CN]",
            "pspdemo"                      =>  "PlayStation Portable Demo",
            "pspeu"                        =>  "PlayStation Portable [EU]",
            "psphardware"                  =>  "PlayStation Portable Consoles",
            "pspjp"                        =>  "PlayStation Portable [JP]",
            "pspkr"                        =>  "PlayStation Portable [KR]",
            "psp"                          =>  "PlayStation Portable [NA]",
            "pspumdau"                     =>  "PSP UMD Video [AU]",
            "psvitaau"                     =>  "PlayStation Vita [AU]",
            "pv1000jp"                     =>  "PV-1000",
            "rcastudioiihardware"          =>  "RCA Studio II Consoles",
            "rcastudioiina"                =>  "RCA Studio II",
            "reelhw"                       =>  "Reel Consoles",
            "reeltvgame"                   =>  "Reel TV Game",
            "rmnimbuspc186"                =>  "RM Nimbus PC-186",
            "romteccolorvision"            =>  "Romtec Colorvision",
            "rumbleufigures"               =>  "Pokemon Rumble U NFC Figures",
            "rzonehardware"                =>  "Tiger R-Zone Consoles",
            "rzone"                        =>  "Tiger R-Zone",
            "sabavideoplay"                =>  "SABA Videoplay",
            "samcoupe"                     =>  "SAM",
            "sanwa9015"                    =>  "Sanwa 9015",
            "saturnau"                     =>  "Sega Saturn [AU]",
            "saturnbr"                     =>  "Sega Saturn [BR]",
            "saturndemo"                   =>  "Sega Saturn Demo",
            "saturnhardware"               =>  "Sega Saturn Consoles",
            "saturnkr"                     =>  "Sega Saturn [KR]",
            "sc3000"                       =>  "Sega SC-3000",
            "sega32xau"                    =>  "Sega 32X [AU]",
            "sega32xbr"                    =>  "Sega 32X [BR]",
            "sega32xcn"                    =>  "Sega 32X [CN]",
            "sega32xeu"                    =>  "Sega 32X [EU]",
            "sega32xjp"                    =>  "Sega 32X [JP]",
            "sega32x"                      =>  "Sega 32X [NA]",
            "segacd32xna"                  =>  "Sega CD 32X",
            "segacddemo"                   =>  "Sega CD Demo",
            "segacdna"                     =>  "Sega CD [NA]",
            "segacomputeracc"              =>  "Sega Computer Accessory",
            "segacomputerhw"               =>  "Sega Computers",
            "segacrbr"                     =>  "Sega CD [BR]",
            "segagamegearhardware"         =>  "Sega Game Gear Consoles",
            "segagamegearjp"               =>  "Sega Game Gear [JP]",
            "segagamegearna"               =>  "Sega Game Gear [NA]",
            "segagamegearpal"              =>  "Sega Game Gear [EU]",
            "segamastersystemeu"           =>  "Sega Master System [EU]",
            "segamastersystemhardware"     =>  "Sega Master System Consoles",
            "segamastersystemjp"           =>  "Sega Mark III / Master System",
            "segamastersystem"             =>  "Sega Master System [NA]",
            "segapicona"                   =>  "Sega Pico [NA]",
            "segasaturnaccessory"          =>  "Sega Saturn Accessory",
            "segasaturneu"                 =>  "Sega Saturn [EU]",
            "segasaturnjp"                 =>  "Sega Saturn [JP]",
            "segasaturnna"                 =>  "Sega Saturn [NA]",
            "segasg1000tw"                 =>  "Sega SG-1000 [TW]",
            "segastv"                      =>  "Sega ST-V",
            "segavideodriver"              =>  "Video Driver",
            "selectagame"                  =>  "Select-a-Game",
            "sfamjp"                       =>  "Super Famicom",
            "sg1000eu"                     =>  "Sega SG-1000 [EU]",
            "sg1000"                       =>  "Sega SG-1000 [JP]",
            "sharpacc"                     =>  "Sharp Accessory",
            "sharpcomp"                    =>  "Sharp Computers",
            "sharpmzjp"                    =>  "Sharp MZ",
            "sharpx1"                      =>  "Sharp X1",
            "shgblackpoint"                =>  "SHG Black Point",
            "sinclairacc"                  =>  "Sinclair Accessory",
            "sinclairql"                   =>  "Sinclair QL",
            "skylanders"                   =>  "Skylanders Figures/Traps/Vehicles",
            "smsaccessory"                 =>  "Sega Master System Accessory",
            "smsau"                        =>  "Sega Master System [AU]",
            "smsbrazil"                    =>  "Sega Master System [BR]",
            "smsdemo"                      =>  "Sega Master System Demo",
            "smstw"                        =>  "Aaronix Mark III",
            "snesaccessory"                =>  "Super Nintendo/Super Famicom Accessory",
            "snesau"                       =>  "Super Nintendo [AU]",
            "sneseu"                       =>  "Super Nintendo [EU]",
            "sneshardware"                 =>  "Super Nintendo/Super Famicom Consoles",
            "snes"                         =>  "Super Nintendo [NA]",
            "sonysm70"                     =>  "SM-70",
            "sonysm777"                    =>  "SM-777",
            "sordm5"                       =>  "Sord M5",
            "stadia"                       =>  "Google Stadia",
            "starlink"                     =>  "Starlink",
            "steam"                        =>  "Steam",
            "strategyguide"                =>  "Strategy Guides",
            "superacanhardware"            =>  "Super A'Can Consoles",
            "superacan"                    =>  "Super A'Can",
            "supercassettevision"          =>  "Super Cassette Vision",
            "supergrafx"                   =>  "SuperGrafx",
            "supervision8000"              =>  "Super Vision 8000",
            "supervisioneu"                =>  "Supervision [EU]",
            "supervisionhardware"          =>  "Supervision Consoles",
            "supervision"                  =>  "Supervision [JP]",
            "swagart"                      =>  "Artwork",
            "swagbooks"                    =>  "Books",
            "swagclothes"                  =>  "Clothing",
            "swagcodecards"                =>  "Retail Code Cards",
            "swagfood"                     =>  "Food Items",
            "swagsoundtrack"               =>  "Soundtrack",
            "swagsteelbooks"               =>  "Steelbooks",
            "swagtoys"                     =>  "Toys",
            "swagvideos"                   =>  "Videos",
            "swancrystalhardware"          =>  "SwanCrystal Consoles",
            "swancrystal"                  =>  "SwanCrystal",
            "switchaccessories"            =>  "Nintendo Switch Accessory",
            "switchau"                     =>  "Nintendo Switch [AU]",
            "switchcn"                     =>  "Nintendo Switch [CN]",
            "switchdemo"                   =>  "Nintendo Switch Demo",
            "switcheu"                     =>  "Nintendo Switch [EU]",
            "switchhardware"               =>  "Nintendo Switch Consoles",
            "switchjp"                     =>  "Nintendo Switch [JP]",
            "switchkr"                     =>  "Nintendo Switch [KR]",
            "switch"                       =>  "Nintendo Switch [NA]",
            "switchtw"                     =>  "Nintendo Switch [TW]",
            "talkingcomputron"             =>  "Talking Computron",
            "tandyacc"                     =>  "Tandy Accessory",
            "tandyhardware"                =>  "Tandy Computers",
            "tandyvis"                     =>  "VIS",
            "tangerinehw"                  =>  "Tangerine Computers",
            "tatungeinstein"               =>  "Tatung Einstein",
            "telenghw"                     =>  "Teleng Consoles",
            "telstararcade"                =>  "Telstar Arcade",
            "tg16pceaccessory"             =>  "NEC Console Accessory",
            "tg16pcehardware"              =>  "NEC Consoles",
            "tgcddemo"                     =>  "TurboGrafx-CD Demo",
            "tgcdna"                       =>  "TurboGrafx-CD",
            "tgfx6na"                      =>  "TurboGrafx-16",
            "ti99"                         =>  "TI-99",
            "tiacc"                        =>  "Texas Instruments Accessory",
            "tigerlcd"                     =>  "Tiger LCD",
            "tihardware"                   =>  "Texas Instruments Computers",
            "timexsinclair1000"            =>  "Timex Sinclair 1000",
            "tomyhw"                       =>  "Tomy Consoles",
            "tomypyuuta"                   =>  "Pyuuta",
            "tomytutor"                    =>  "Tutor",
            "trs80colorcomputer"           =>  "TRS-80 Color Computer",
            "trs80"                        =>  "Tandy TRS-80",
            "tvbdgames"                    =>  "TV BluRay Games",
            "tvdvdgames"                   =>  "TV DVD Games",
            "tvvhsgames"                   =>  "TV VHS Games",
            "umdvideoeu"                   =>  "PSP UMD Video [EU]",
            "umdvideojp"                   =>  "PSP UMD Video [JP]",
            "umdvideo"                     =>  "PSP UMD Video [NA]",
            "umtechhw"                     =>  "Umtech Computers",
            "vbhardware"                   =>  "Virtual Boy Consoles",
            "vc4000hardware"               =>  "1282 Advanced Programmable Consoles",
            "vc4000"                       =>  "Interton VC 4000",
            "vectrexeu"                    =>  "Vectrex [EU]",
            "vectrexhardware"              =>  "Vectrex Consoles",
            "vectrex"                      =>  "Vectrex [US]",
            "vic20accessory"               =>  "Commodore VIC-20 Accessory",
            "vic20cartsna"                 =>  "Commodore VIC-20 [NA]",
            "vic20eu"                      =>  "Commodore VIC-20 [EU]",
            "vic20hardware"                =>  "Commodore VIC-20 Computers",
            "videoart"                     =>  "Video Art",
            "videobrain"                   =>  "Videobrain",
            "videogenie"                   =>  "Video Genie",
            "videopacacc"                  =>  "Philips Videopac Accessory",
            "viewmasterinteractivevision"  =>  "View-Master Interactive Vision",
            "virtualboyacc"                =>  "Virtual Boy Accessory",
            "virtualboyjp"                 =>  "Virtual Boy [JP]",
            "virtualboy"                   =>  "Virtual Boy [NA]",
            "vitaaccessory"                =>  "PlayStation Vita Accessory",
            "vitacn"                       =>  "PlayStation Vita [CN]",
            "vitaeu"                       =>  "PlayStation Vita [EU]",
            "vitahardware"                 =>  "PlayStation Vita Consoles",
            "vitajp"                       =>  "PlayStation Vita [JP]",
            "vitakr"                       =>  "PlayStation Vita [KR]",
            "vita"                         =>  "PlayStation Vita [NA]",
            "vitatw"                       =>  "PlayStation Vita [TW]",
            "vsmile"                       =>  "VTech V.Smile",
            "vtaccessories"                =>  "VTech Accessory",
            "vtbaby"                       =>  "VTech V.Smile Baby",
            "vtelhw"                       =>  "Vtel Consoles",
            "vthardware"                   =>  "VTech Consoles",
            "vtinnotab"                    =>  "VTech InnoTab",
            "vtsocrates"                   =>  "VTech Socrates",
            "vtvflash"                     =>  "VTech V.Flash",
            "vtvmotion"                    =>  "VTech V.Smile V-Motion",
            "vtvreader"                    =>  "VTech V.Reader",
            "vtvsmilepro"                  =>  "VTech V.Smile Pro",
            "wiiaccessory"                 =>  "Wii Accessory",
            "wiiau"                        =>  "Wii [AU]",
            "wiibr"                        =>  "Wii [BR]",
            "wiidemo"                      =>  "Wii Demo",
            "wiieu"                        =>  "Wii [EU]",
            "wiihardware"                  =>  "Wii Consoles",
            "wiijp"                        =>  "Wii [JP]",
            "wiikr"                        =>  "Wii [KR]",
            "wiishopau"                    =>  "Wii Shop [AU]",
            "wiishopeu"                    =>  "Wii Shop [EU]",
            "wiishopjp"                    =>  "Wii Shop [JP]",
            "wiishopna"                    =>  "Wii Shop [NA]",
            "wiiuaccessory"                =>  "Wii U Accessory",
            "wiiuau"                       =>  "Wii U [AU]",
            "wiiueu"                       =>  "Wii U [EU]",
            "wiiuhardware"                 =>  "Wii U Consoles",
            "wiiujp"                       =>  "Wii U [JP]",
            "wiiu"                         =>  "Wii U [NA]",
            "wii"                          =>  "Wii [NA]",
            "windowsappx"                  =>  "Windows Appx",
            "wonderswancolor"              =>  "WonderSwan Color",
            "wonderswanhardware"           =>  "WonderSwan Consoles",
            "wonderswan"                   =>  "WonderSwan",
            "wsaccessory"                  =>  "WonderSwan Accessory",
            "wscolorhardware"              =>  "WonderSwan Color Consoles",
            "x68000"                       =>  "Sharp X68000",
            "xavixhw"                      =>  "Xavix Consoles",
            "xavixport"                    =>  "XavixPort",
            "xblxboxoneeu"                 =>  "Xbox Live (XbOne) [EU]",
            "xblxboxonena"                 =>  "Xbox Live (XbOne) [NA]",
            "xbox1accessory"               =>  "Xbox One Accessory",
            "xbox1hardware"                =>  "Xbox One Consoles",
            "xbox360accessory"             =>  "Xbox 360 Accessory",
            "xbox360as"                    =>  "Xbox 360 [CN]",
            "xbox360au"                    =>  "Xbox 360 [AU]",
            "xbox360eu"                    =>  "Xbox 360 [EU]",
            "xbox360hardware"              =>  "Xbox 360 Consoles",
            "xbox360jp"                    =>  "Xbox 360 [JP]",
            "xbox360kr"                    =>  "Xbox 360 [KR]",
            "xbox360"                      =>  "Xbox 360 [NA]",
            "xboxaccessory"                =>  "Xbox Accessory",
            "xboxau"                       =>  "Xbox [AU]",
            "xboxcn"                       =>  "Xbox [CN]",
            "xboxdemo"                     =>  "Xbox Demo",
            "xboxeu"                       =>  "Xbox [EU]",
            "xboxgamesstoreeu"             =>  "Xbox Games Store (X360) [EU]",
            "xboxgamesstorejp"             =>  "Xbox Games Store (X360) [JP]",
            "xboxgamesstorena"             =>  "Xbox Games Store (X360) [NA]",
            "xboxhardware"                 =>  "Xbox Consoles",
            "xboxjp"                       =>  "Xbox [JP]",
            "xboxkr"                       =>  "Xbox [KR]",
            "xboxliveseriesxeu"            =>  "Xbox Live (Xbox Series X) [EU]",
            "xboxliveseriesxna"            =>  "Xbox Live (Xbox Series X) [NA]",
            "xboxoneau"                    =>  "Xbox One [AU]",
            "xboxonebr"                    =>  "Xbox One [BR]",
            "xboxoneeu"                    =>  "Xbox One [EU]",
            "xboxonejp"                    =>  "Xbox One [JP]",
            "xboxonekr"                    =>  "Xbox One [KR]",
            "xboxonetw"                    =>  "Xbox One [TW]",
            "xboxone"                      =>  "Xbox One [NA]",
            "xboxseriesxau"                =>  "Xbox Series X [AU]",
            "xboxseriesxbr"                =>  "Xbox Series X [BR]",
            "xboxseriesxeu"                =>  "Xbox Series X [EU]",
            "xboxseriesxjp"                =>  "Xbox Series X [JP]",
            "xboxseriesxkr"                =>  "Xbox Series X [KR]",
            "xboxseriesxna"                =>  "Xbox Series X [NA]",
            "xboxseriesxtw"                =>  "Xbox Series X [TW]",
            "xboxsxa"                      =>  "Xbox Series X Accessory",
            "xboxsxh"                      =>  "Xbox Series X Consoles",
            "xbox"                         =>  "Xbox [NA]",
            "Zemmix"                       =>  "Zemmix",
            "zodiaceu"                     =>  "Tapwave Zodiac [EU]",
            "zodiachardware"               =>  "Tapwave Zodiac Consoles",
            "zodiac"                       =>  "Tapwave Zodiac [NA]",
            "zx81"                         =>  "ZX81",
            "zxhardware"                   =>  "Sinclair Computers",
            "ZXspectrumeu"                 =>  "ZX Spectrum",
            "ZXspectrumnexteu"             =>  "ZX Spectrum Next",
        };
    }
}

1;
