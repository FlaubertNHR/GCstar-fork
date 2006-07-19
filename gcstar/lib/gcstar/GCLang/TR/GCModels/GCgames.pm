{
    package GCLang::TR::GCModels::GCgames;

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
    
        Description => 'Oyun Koleksiyonu',
        Items => 'Oyunlar',
        NewItem => 'Yeni Oyun',
    
        Id => 'No',
        Name => 'Adi',
        Platform => 'Platform',
        Players => 'Oyuncu Sayisi',
        Released => 'Yay�nlanma Tarihi',
        Editor => 'Edit�r',
        Genre => 'T�r',
        Box => 'Kapak Resmi',
        Rating => 'Puan',
        Completion => 'Tamamlanma (%)',
        Gamedescription => 'Bilgi',
        Codes => 'Kodlar',
        Code => 'Kod',
        Effect => 'Efekt',
        Secrets => 'S�rlar',
        Location => 'Yer',
        Screenshots => 'Ekran G�r�nt�leri',
        Screenshot1 => '1. Ekran G�r�nt�s�',
        Screenshot2 => '2. Ekran G�r�nt�s�',
        Url => 'Web Sayfas�',
        Unlockables => 'Kilitler',
        Unlockable => 'Kilit',
        Howto => 'Nas�l a��l�r?',

        General => 'Genel',
        Details => 'Detay',
        Tips => '�pucu',
        Information => 'Bilgi',

        FilterRatingSelect => 'En _Az Puan�...',
     );
}

1;
