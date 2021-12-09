{
    package GCLang::DE::GCModels::GCpostcards;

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
        Items => {0 => 'Postkarte',
                  1 => 'Postkarte',
                  X => 'Postkarten',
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
        
        General => 'General',
                    Flag => 'Country flag',
                    Legend => 'Legend',
                    Country => 'Country',
                    Front => 'Front postcard',
                    Back => 'Back postcard',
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
                            
                    Period => 'Period',
                            Precursor => 'Precursor',
                            Old => 'Old',
                            "Semi-modern" => 'Semi-modern',
                            Modern => 'Modern',
                            Contemporary => 'Contemporary',
                            "To define" => 'To define',
                            
                    Format => 'Format',
                            Horizontal => 'Horizontal',
                            Vertical => 'Vertical',
                            Triangular => 'Triangular',
                            Circular => 'Circular',
                            Oval=> 'Oval',
                            Other => 'Other',
                            
         "Specifications" => 'Specifications',
                    Condition => 'Condition',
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
                    PrintedNumber => 'Number of printed cards',
                    Traveled => 'Has traveled',
                    Cancellation => 'Interesting cancellation',
                    Photographer => 'Photographer',
                    Observations => 'Observations',
                    
         CollectionManagement => 'Collection Management',
                    Owned => 'Owned',
                    ToSearch => 'Search for it',
                    Origin => 'Origin',
                        Shop => 'Shop',
                        Bid => 'Bid',
                        "Cartophilic event" => 'Cartophilic event',
                        Delcampe => 'Delcampe',
                        Ebay => 'Ebay',
                        Internet => 'Internet',
                        Exchange => 'Exchange',
                        Donation => 'Donation',
                        "I don't remember" => 'I don\'t remember',
                    OrderDate => 'Order date',
                    ReceiptDate => 'Receipt date',
                    PurchasePrice => 'Purchase price (£/$) (excluding delivery charges)',
                    EstimatedPrice => 'Estimated value (£/$) (average of Internet sales)',
                    Remarks => 'Remarks',
         Metadata => 'Metadata',
                    Location => 'City - Place',
                    Region => 'Region',
                    Word01 => 'Keyword 01',
                    Word02 => 'Keyword 02',
                    Word03 => 'Keyword 03',
                    Word04 => 'Keyword 04',

     );
}

1;
