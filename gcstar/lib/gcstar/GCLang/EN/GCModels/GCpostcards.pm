{
    package GCLang::EN::GCModels::GCpostcards;

    use utf8;
###################################################
#
#  Copyright 2005-2021 Lao-collectibles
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

        CollectionDescription => 'Postcards collection',
        Items => {0 => 'Postcard',
                  1 => 'Postcard',
                  X => 'Postcards',
                  I1 => 'one postcard',
                  D1 => ' the postcard',
                  DX => 'the postcards',
                  DD1 => 'from the postcard ',
                  M1 => 'this postcard',
                  #C1 => '',
                  #DA1 => '',
                  #DAX => '',
                  #T => '',
                  #GEN => ''
        },
        NewItem => 'New postcard',
        
        Generality => 'General',
                    Flag => 'Country flag',
                    Legend => 'Legend',
                    Country => 'Country',
                    "Front postcard" => 'Front postcard',
                    "Back postcard" => 'Back postcard',
                    Type => 'Type',
                            "Black & white" => 'Black & white',
                            "Black & white colorized" => 'Black & white colorized',
                            "Black & white multiviews" => 'Black & white multiviews',
                            "Black & white multiviews colorized" => 'Black & white multiviews colorized',
                            Color => 'Color',
                            "Color multiviews" => 'Color multiviews',
                            "Black & white photo card" => 'Black & white photo card',
                            "Black & white colorized photo card" => 'Black & white colorized photo card',
                            "Black & white multiviews photo card" => 'Black & white multiviews photo card',
                            "Black & white colorized multiviews photo card" => 'Black & white colorized multiviews photo card',
                            "Color photo card" => 'Color photo card',
                            "Multiviews color photo card" => 'Multiviews color photo card',
                            "MailArt postcard" => 'MailArt postcard',
                            "Collage postcard" => 'Collage postcard',
                            "Not defined" => 'Not defined',
                            
                    "Period" => 'Period',
                            Precursor => 'Precursor',
                            Old => 'Old',
                            "Semi-modern" => 'Semi-modern',
                            Modern => 'Modern',
                            Contemporary => 'Contemporary',
                            "To define" => 'To define',
                            
                    "Format" => 'Format',
                            Horizontal => 'Horizontal',
                            Vertical => 'Vertical',
                            Triangular => 'Triangular',
                            Circular => 'Circular',
                            Oval=> 'Oval',
                            Other => 'Other',
                            
         "Specifications" => 'Specifications',
                    "Condition" => 'Condition',
                        New => 'New',
                        "Excellent condition" => 'Excellent condition',
                        "Very good condition" => 'Very good condition',
                        "Good condition" => 'Good condition',
                        "Average condition" => 'Average condition',
                        "Mediocre condition" => 'Mediocre condition',
                        "Bad condition" => 'Bad condition',
                        "To replace as soon as possible" => 'To replace as soon as possible',
                        
                    Dimensions => 'Dimensions',
                    Numbering => 'Numbering',
                    Editor => 'Editor',
                    "Number of printed card" => 'Number of printed card',
                    "Has traveled" => 'Has traveled',
                    "Interesting cancellation" => 'Interesting cancellation',
                    Photographer => 'Photographer',
                    Observations => 'Observations',
                    
         "Collection Management" => 'Collection Management',
                    Owned => 'Owned',
                    "Search for it" => 'Search for it',
                    "Origin" => 'Origin',
                        Shop => 'Shop',
                        Bid => 'Bid',
                        "Cartophilic event" => 'Cartophilic event',
                        Delcampe => 'Delcampe',
                        Ebay => 'Ebay',
                        Internet => 'Internet',
                        Exchange => 'Exchange',
                        Donation => 'Donation',
                        "I don't remember" => 'I don\'t remember',
                    "Order date" => 'Order date',
                    "Receipt date" => 'Receipt date',
                    "Purchase price (£) (excluding delivery charges)" => 'Purchase price (£) (excluding delivery charges)',
                    "Estimated value (£) (average of Internet sales)" => 'Estimated value (£) (average of Internet sales)',
                    Remarks => 'Remarks',
         Metadata => 'Metadata',
                    "City - Place" => 'City - Place',
                    Region => 'Region',
                    "Operative word 01" => 'Operative word 01',
                    "Operative word 02" => 'Operative word 02',
                    "Operative word 03" => 'Operative word 03',
                    "Operative word 04" => 'Operative word 04',

     );
}

1;
