package GCUtils;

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
use utf8;
use Exporter;
use Cwd 'abs_path';
use Gtk3;
use Encode;
use Encode::Locale;

use base 'Exporter';
our @EXPORT_OK = qw(glob localName);

our $margin = 12;
our $halfMargin = $margin / 2;
our $quarterMargin = $margin / 4;

sub updateUI
{
    my $loopCount = 0;
    my $nbEvent = Gtk3::events_pending;
    while ($nbEvent && ($loopCount < 30))
    {
        Gtk3::main_iteration;
        $loopCount++;
        $nbEvent = Gtk3::events_pending;
    }
}

sub printStack
{
    my $number = shift;
    $number ||= 1;
    my ($package, $filename, $line, $subroutine) = caller(1);
    my $output = "$package::$subroutine";
    my $frame = 2;
    while (($number + 1) >= $frame)
    {
        ($package, $filename, $line, $subroutine) = caller($frame);
        $output .= " from $package::$subroutine";
        $frame++;
    }
    print "$output\n";
}

sub dumpList
{
    my ($list, @fields) = @_;
    my $i = 0;
    foreach my $item(@$list)
    {
        print $i, ': ';
        print $item->{$_}, ", " foreach (@fields);
        print "\n";
        $i++;
    }
}

sub formatOpenSaveError
{
    my ($lang, $filename, $error) = @_;

    my $errorText = (exists $lang->{$error->[0]})
                     ? $lang->{$error->[0]}
                     : $error->[0];
    return "$filename\n\n$errorText".($error->[1] ? "\n\n".$error->[1] : '');
}

sub glob
{
    my ($pattern) = @_;
    $pattern = '"'.$pattern.'"' if $pattern =~ /[^\\] /;
    return glob localName("$pattern");
}

sub pathToUnix
{
    my ($path, $canonical) = @_;
    $path =~ s|\\|/|g if ($^O =~ /win32/i);
    $path = abs_path($path) if $canonical;
    return $path;
}


sub sizeToHuman
{
    my ($size, $sizesSymbols) = @_;

    my $i = 0;
    while ((($size / 1024) > 1) && ($i < scalar @$sizesSymbols))
    {
        $size /= 1024;
        $i++;
    }
    return sprintf("%.1f %s%s", $size, $sizesSymbols->[$i]);
}

sub getSafeFileName
{
    my $file = shift;

    $file =~ s/[^-a-zA-Z0-9_.]/_/g;
    return $file;
}

sub boolToText
{
    my $value = shift;

    return $value ? 'true' : 'false';
}

sub listNameToNumber
{
    my $value = shift;

    return 1 if $value =~ /single/;
    return 2 if $value =~ /double/;
    return 3 if $value =~ /triple/;
    return 4 if $value =~ /quadruple/;
    return 0;
}

sub encodeEntities
{
    my $value = shift;
    return undef if ! defined $value;
    $value =~ s/&/&amp;/g;
    $value =~ s/</&lt;/g;
    $value =~ s/>/&gt;/g;
    $value =~ s/"/&quot;/g;
    #"
    return $value;
}

sub compactHistories
{
    my $histories;
    foreach (keys %$histories)
    {
        my %allKeys;
        @allKeys{@{$histories->{$_}}} = ();
        my @unique = keys %allKeys;
        $histories->{$_} = \@unique;
    }
}

use HTML::Entities;
# Strips readable text from RTF formatted strings
sub RtfToString
{
    my ($rtfString) = @_;

    my $str = $rtfString;

    # First, decode any symbols present
    $str = decode_entities($str);
    # Strip leading {
    $str =~ s/^\{//;
    # Strip out all the formatting within {}'s
    $str =~ s/\{(.)*;\}//gs;
    # Strip trailing }
    $str =~ s/\}$//;
    # Get the text from "\'d5" type tags
    $str =~ s/\\(.)d\d/$1/g;
    # Strip out all the remaining formatting
    $str =~ s/\\(\H)*[\s]//g;
    # And any newlines, since they'll be randomly placed now
    $str =~ s/\n//g;

    return $str;
}

# Stock : complement to Gtk::Gdk::Stock (deprecated) to allow modifications

our %Stock =  ();

sub Stock_add
{
        my $stockItem = shift;
        $GCUtils::Stock->{$stockItem->{stock_id}} = {};
        for (keys %$stockItem)
        {
            $GCUtils::Stock->{$stockItem->{stock_id}}->{$_} = $stockItem->{$_} ;
        };
        return;
};

sub Stock_lookup
{
    my $stock_id = shift;
    my $result = undef;
    eval
    {
        $result = $GCUtils::Stock->{$stock_id};
    };
    return $result;
}

my $contentRatingsMovies = {
    # if a code contains the minimum age, it can be omitted from the list
    'AU' => { 'PG' => 0, 'G' => 0, 'M' => 15, },
    'CA' => { 'PG' => 0, 'G' => 0, 'A' => 18, 'R' => 18, },
    'CZ' => { '*' => 18, },
    'FR' => { 'TP' => 0, },
    'GR' => { 'Unrestricted' => 0, },
    'HU' => { 'KN' => 0, 'X' => 18, },
    'ID' => { 'SU' => 0, },
    'IN' => { 'U' => 0, 'UA' => 12, 'A' => 18, },
    'IT' => { 'T' => 0, },
    'MX' => { 'A' => 0, 'AA' => 0, 'B' => 12, 'C' => 18, 'D' => 18, },
    'NL' => { 'AL' => 0,},
    'PT' => { 'A' => 0, '10AP' => 10, '12AP' => 12, },
    'RO' => { 'AG' => 0, },
    'US' => { 'PG' => 0, 'G' => 0, 'R' => 17, },
};

my $contentRatingsTV = {
    # if a code contains the minimum age, it can be omitted from the list
    'AU' => { 'PG' => 1, 'P' => 0, 'C' => 5 },
    'CA' => { 'C' => 1, 'PG' => 8, },
    'CZ' => { '*' => 18, },
    'FR' => { 'NR' => 1, },
    'GR' => { 'K' => 1, },
    'HU' => { 'GY' => 1, },
    'ID' => { 'P' => 1, 'A' => 7, 'R' => 13, 'D' => 18, },
    'IN' => { 'U' => 1, 'UA' => 12, 'A' => 18, },
    'IT' => { 'T' => 1, 'BA' => 2, },
    'MX' => { 'A' => 1, 'B' => 12, 'C' => 18, 'D' => 18, },
    'NL' => { 'AL' => 1,},
    'PT' => { 'T' => 1, '10AP' => 10, '12AP' => 12, },
    'RO' => { 'AP' => 1, },
    'US' => { 'TV-Y' => 1, 'PG' => 1, 'TV-Y7' => 7, 'TV-G' => 7, 'TV-PG' => 10, 'TV-14' => 14, 'R' => 16, 'TV-MA' => 17, },
};

sub ageContentRating
{
    my ($rating, $country, $type) = @_;

    my $contentRatings = ($type eq 'films') ? $contentRatingsMovies : $contentRatingsTV;
    return $rating if ($rating =~ /^\d+$/ || $rating eq '');
    return $1 if ($rating =~ /(\d+)/);
    return $contentRatings->{$country}->{$rating} if $contentRatings->{$country};
    print "\nDBG !!!!!!!!! GCUtils::ageContentRating rating ".$rating." not supported for country ".$country;
    return $rating;
}

sub round
{
    my $number = shift;
    return int($number + .5);
}

sub urlDecode
{
    my $text = shift;
    $text =~ tr/+/ /;
    $text =~ s/%([a-fA-F0-9][a-fA-F0-9])/pack("C", hex($1))/eg;
    return $text;
}

sub findPosition
{
    use locale;
    my ($label, $menu) = @_;

    my @children = $menu->get_children;
    my $i = 0;
    my $child;
    foreach $child(@children)
    {
        return $i if (($i !=0) && (($child->get_children)[0]->get_label() gt $label));
        $i++;
    }
    return $i;
}

sub inArray
{
    my $val = shift;

    my $i = 0;
    my $elem;
    foreach $elem(@_)
    {
        if($val eq $elem)
        {
            return $i;
        }
        $i++;
    }
    return undef;
}

sub inArrayTest
{
    my $val = shift;
    my $elem;
    foreach $elem(@_)
    {
        return 1 if($val eq $elem);
    }
    return 0;
}

sub compareGtkVersion
{
    my ($major, $minor) = @_;

    return -1 if (Gtk3::get_major_version lt $major);
    if (Gtk3::get_major_version eq $major)
    {
        return -1 if (Gtk3::get_minor_version lt $minor);
        return 0 if  (Gtk3::get_minor_version eq $minor);
    }
    return 1;
}

sub popupGtkMenu
{
    my ($self, $event) = @_;

    if (GCUtils::compareGtkVersion(3,22) eq -1)
    {
        $self->popup(undef, undef, undef, undef, $event->button, $event->time);
    }
    else
    {
        $self->popup_at_pointer(undef);
    }

}

sub setWidgetPixmap
{
    my ($widget, $imageFile) = @_;

    $imageFile = localName($imageFile);
    my $cssProvider = Gtk3::CssProvider->new();
    my $cssTheme = "#backgroundImage { background-image: url(\"$imageFile\"); }";
    $cssTheme =~ s/\\/\//g if ($^O =~ /win32/i);
    $cssTheme =~ s/url\("([A-Z]):/url\("file:\/\/\/$1:/ if ($^O =~ /win32/i);
    $cssProvider->load_from_data ($cssTheme);
    my $cssString = $cssProvider->to_string;
    $widget->set_name("backgroundImage");
    my $styleContext = $widget->get_style_context();
    $styleContext->add_provider($cssProvider, 700);
}

sub setWidgetColor
{
    my ($widget, $id, $color) = @_;

    my $cssProvider = Gtk3::CssProvider->new();
    my $cssTheme = "#$id { background-color: \"$color\"; }";
    $cssProvider->load_from_data ($cssTheme);
    $widget->set_name($id);
    my $styleContext = $widget->get_style_context();
    $styleContext->add_provider($cssProvider, 700);
}

sub getColor
{
    my ($c, $d) = @_;

    my @colors = split m/,/, $c;
    ($colors[0], $colors[1], $colors[2]) = (65535, 65535, 65535) if !@colors && $d eq 'white';
    ($colors[0], $colors[1], $colors[2]) = (0, 0, 0) if !@colors && $d eq 'black';
    my $color = new Gtk3::Gdk::RGBA($colors[0]/65535, $colors[1]/65535, $colors[2]/65535, 1);
    return $color;
}

sub color_to_string
{
    # Convert a gdk::color to an rrggbbaa hex
    my ($color) = @_;
    my $color_string;

    $color_string = sprintf("%.2X", int($color->red  *256))
                  . sprintf("%.2X", int($color->green*256))
                  . sprintf("%.2X", int($color->blue *256));
    return $color_string;
}

use File::Basename;
use File::Path;
use File::Copy;
use File::Spec;

sub localName
{
    # change file name encoding if necessary (Windows)
    my $file = shift;

    return Encode::encode(locale_fs => $file) if ($^O =~ /win32/i);
    return $file;
}

sub createTmpFileName
{
    my $file = shift;

    my $newFile = File::Spec->tmpdir()."/".basename($file);
    copy localName($file), localName($newFile) if (! -r localName($newFile));
    return $newFile;
}

sub getDisplayedImage
{
    my ($displayedImage, $default, $file, $fileDir) = @_;

    $displayedImage = $default if (! $displayedImage);
    if (!File::Spec->file_name_is_absolute($displayedImage))
    {
        my $dir;
        if ($file)
        {
            $dir = ($fileDir || dirname($file));
        }
        else
        {
            $dir = '.';
        }
        if (-f localName("$dir/$displayedImage"))
        {
            $displayedImage = $dir.'/'.$displayedImage;
        }
    }
    $displayedImage = $default if (! -f localName($displayedImage));

    return GCUtils::pathToUnix($displayedImage);
}

use LWP::Simple qw($ua);
use LWP::Protocol::https;

sub downloadFile
{
    my ($url, $dest, $settings, $post, $noSave) = @_;
        my $debugPhase = 0;
        $debugPhase = 3 if $settings->{cacheWeb};
        $debugPhase = $ENV{GCS_DEBUG_PLUGIN_PHASE} if ($debugPhase eq 0);
        my $debugFile;
        $debugFile = File::Spec->tmpdir.'/'.GCUtils::getSafeFileName($url)
            if ($debugPhase > 0);

        # short filename for long BibliotekaNarodowa queries
        $debugFile =~ s/NLOP_IZ_NZ.*/NLOP_IZ_NZ/;
        # short filename for long Amazon queries
        if ($debugFile =~ /amazon/)
        {
            $debugFile =~ s/dib.*keywords_/keywords_/;
            $debugFile =~ s/_ref_sr_.*//;
            $debugFile =~ s/_spc_.*_url_/_url/;
            $debugFile =~ s/OptOutParam.*//;
            $debugFile =~ s/_sspa_3F.*keyword/_keyword/;
        }
        if ($debugFile =~ /books.google.com/)
        {
            $debugFile =~ s/imgtk.*//;
        }

        my $response;
        my $result;
        print "\nLoading page ".$url." ";
        if ($post && $debugPhase > 0)
        {
            foreach my $postItem(@{$post})
            {
                $debugFile .= '_'.$postItem;
            }
            $debugFile =~ s/\+/_/g;
            $debugFile =~ s/\s/_/g;
        }
        if ($debugPhase < 2 || !(-f $debugFile) || $noSave)
        {
            use Net::HTTP::Methods; ## important
            my $original = \&Net::HTTP::Methods::format_request;
            my $outgoing_headers = '';
            local *Net::HTTP::Methods::format_request = sub {
                                                    $outgoing_headers = $original->(@_);
            };;
            if ($settings->{proxy} && !($settings->{proxy} =~ m/^#/))
            {
                $ua->proxy(['http','https'], $settings->{proxy});
            }
            print "\nDBG ===== cookiejar $settings->{cookieJar}\n";
            $ua->agent('Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:146.0) Gecko/20100101 Firefox/146.0');
            $ua->ssl_opts(verify_hostname => 0);
            $ua->default_headers->referer($url);
            $ua->default_header('Accept-Encoding' => 'gzip, deflate, br, zstd'); #gzip, deflate, br, zstd
            $ua->default_header('Accept' => 'text/html,application/xhtml+xml,application/xml,application/json;q=0.9,image/avif,image/webp,*/*;q=0.8');
            $ua->default_header('Accept-Language' => 'fr,fr-FR;q=0.8,en-US;q=0.5,en;q=0.3');
            $ua->default_header('Connection' => 'keep-alive');
            print "\n=================================\n";
            print $ua->cookie_jar->as_string;
            print "\n=================================\n";
            # $ua->get($url, ':content_file' => $dest);
            if ($post)
            {
                $response = $ua->post($url, $post);
            }
            else
            {
                $response = $ua->get($url);
            }
            print "[Headers Out Real]\n", $outgoing_headers, "\n\n";
            print "[Headers Out]\n", $response->request()->as_string(), "\n\n";
            print "[Headers In]:\n", $response->headers()->as_string, "\n\n";
            print "\n=================================\n";
            print $ua->cookie_jar->as_string;
            print "\n=================================\n";
            # UnclePetros 03/07/2011:
            # code to handle correctly 301 and 302 response messages
            if ($response->code == '301' || $response->code == '302' || $response->code == '308')
            {
                my $location = $response->header("location");
                $response = $ua->get($location);
            }
            if ($response->code ne '200')
            {
                print "DownloadFile response ".$response->code." url ".$url."\n";
                return "";
            }
            print $ua->cookie_jar->as_string;
            $ua->cookie_jar->extract_cookies( $response );
            eval {
                $result = $response->decoded_content;
            } if ! $dest;
            if ($debugPhase == 1 || $debugPhase == 3)
            {
                open DEBUG_FILE, ">:raw","$debugFile";
                binmode(DEBUG_FILE, ":utf8") if ! $dest;
                print DEBUG_FILE ($result || $response->content);
                close DEBUG_FILE;
            }
        }
        else
        {
            local $/;
            print "\nPage in cache ".pathToUnix($debugFile)." ";
            open DEBUG_FILE, "<:raw", "$debugFile";
            $result = <DEBUG_FILE>;
            close DEBUG_FILE;
            utf8::decode($result) if ! $dest;
        }
        if ($dest && ($result || $response))
        {
            open FILE, ">:raw", localName("$dest");
            print FILE $result || $response->content;
            close FILE;
        }

        return $result || ($response && $response->content);
}

# Our custom natural sort function
sub gccmp
{
    use locale;
    my ($string1, $string2) = @_;

    my $test1 = $string1;
    my $test2 = $string2;

    # Split strings into arrays by seperating strings from numbers
    my $nb1 = ($test1 =~ s/(-?\d+)/\|$+\|/g);
    my $nb2 = ($test2 =~ s/(-?\d+)/\|$+\|/g);
    # If there are no numbers in the test strings, just directly compare
    return $string1 cmp $string2
        if ($nb1 == 0) || ($nb2 == 0);

    my @test1 = split(/\|/,$test1);
    my @test2 = split(/\|/,$test2);

    # Compare each element in the strings
    my $result = 0;
    for (my $pass = 0; $pass < scalar @test1; $pass++)
    {
        # Elements are the same, so keep searching
        next if ($test1[$pass] eq $test2[$pass]);
        # If both elements are numbers, do a numerical compare
        if (($test1[$pass] =~ /-?\d+/)  && ($test2[$pass] =~ /-?\d+/))
        {
            # Number test
            $result = $test1[$pass] <=> $test2[$pass];
        }
        else
        {
            # Test elements as strings
            $result = lc($test1[$pass]) cmp lc($test2[$pass]);
        }
        last;
    }
    return $result;
}

#
# GCPixbuf
#
# encapsulation of some operations on Gdk::Pixbuf
#
# on files, workaround to avoid problems with accentuated filenames on Windows/Mingw64 with Gtk3.24
#
{
    package GCPixbuf;

    use File::Basename;
    use File::Copy;

    sub new_from_file
    {
        my ($displayedImage, $defaultImage) = @_;

        my $pixbuf;
        eval
        {
            $pixbuf = Gtk3::Gdk::Pixbuf->new_from_file(GCUtils::localName($displayedImage));
        };
        if ($@)
        {
            eval
            {
                my $fName = GCUtils::createTmpFileName($displayedImage);
                $fName =~ s/\\/\//g;
                $pixbuf = Gtk3::Gdk::Pixbuf->new_from_file(GCUtils::localName($fName));
            };
            if ($@)
            {
                $pixbuf = Gtk3::Gdk::Pixbuf->new_from_file(GCUtils::localName($defaultImage));
            }
        }
        return $pixbuf;
    }

    sub get_file_info
    {
        my ($fileName) = @_;

        my $picFormat; my $picWidth; my $picHeight;
        eval
        {
           ($picFormat, $picWidth, $picHeight) = Gtk3::Gdk::Pixbuf::get_file_info(GCUtils::localName($fileName));
        };
        if ($@ || $picWidth eq 0)
        {
            my $fName = GCUtils::createTmpFileName($fileName);
            ($picFormat, $picWidth, $picHeight) = Gtk3::Gdk::Pixbuf::get_file_info(GCUtils::localName($fName));
        };
        return($picFormat, $picWidth, $picHeight);
    }

    sub save
    {
        my ($pixbuf, $fileName, $format) = @_;

        my $f = GCUtils::localName($fileName);
        eval
        {
             $pixbuf->save ($f, $format);
        };
        if ($@)
        {
            my $fName = GCUtils::createTmpFileName($f.'_save');
            $fName =~ s/\\/\//g;
            $pixbuf->save($fName, $format);
            copy $fName, $f;
        }
    }

    sub scaleMaxPixbuf
    {
        my ($pixbuf, $maxWidth, $maxHeight, $forceScale, $quick) = @_;

        my $algorithm = $quick ? 'nearest' : 'bilinear';

        if ($forceScale)
        {
            $pixbuf = $pixbuf->scale_simple($maxWidth, $maxHeight, $algorithm);
        }
        else
        {
            my ($width, $height) = ($pixbuf->get_width, $pixbuf->get_height);
            if (($height > $maxHeight) || ($width > $maxWidth))
            {
                my ($newWidth, $newHeight);
                my $ratio = $height / $width;
                if (($width) * ($maxHeight / $height) < $maxWidth)
                {
                    $newHeight = $maxHeight;
                    $newWidth = $newHeight / $ratio;
                }
                else
                {
                    $newWidth = $maxWidth;
                    $newHeight = $newWidth * $ratio;
                }
                $pixbuf = $pixbuf->scale_simple($newWidth, $newHeight, $algorithm);
            }
        }
        return $pixbuf;
    }

    sub rotateImage
    {
        my $imageFile = shift;

        use Cairo::GObject;
        use Math::Trig 'pi';

        # use Pixbuf to open different types of images as Cairo::ImageSurface only uses PNG
        my $pixbuf = Gtk3::Gdk::Pixbuf->new_from_file($imageFile);
        my $tmpFile = File::Spec->tmpdir().'/_tmp_pixbuf_to_surface_.png';
        $pixbuf->save($tmpFile,'png');
        my $surface = Cairo::ImageSurface->create_from_png($tmpFile);
        unlink $tmpFile;

        # perform the rotation of 90 degrees clockwise
        my $w = $pixbuf->get_width;
        my $h = $pixbuf->get_height;
        my $surfaceResult = Cairo::ImageSurface->create ('argb32', $h, $w);
        my $context = Cairo::Context->create($surfaceResult);
        $context->translate($h,0);
        $context->rotate(pi/2);
        $context->set_source_surface($surface, 0, 0);
        $context->paint;

        # use Pixbuf to save with original type
        $pixbuf = Gtk3::Gdk::pixbuf_get_from_surface($surfaceResult,0,0,$surfaceResult->get_width,$surfaceResult->get_height);
        my ($name,$path,$suffix) = fileparse($imageFile, "\.gif", "\.jpg", "\.jpeg", "\.png", "\.webp");
        my $type = substr $suffix, 1;
        $type = 'jpeg' if $type eq 'jpg';
        $pixbuf->save($imageFile,$type);
    }
};

{
    package GCPreProcess;

    use Text::Wrap;

    sub singleList
    {
        my $value = shift;
        return undef if ! defined $value;
        if (ref($value) eq 'ARRAY')
        {
            my $string = '';
            foreach (@{$value})
            {
                $string .= $_->[0].', ';
            }
            $string =~ s/ \(\)//g;
            $string =~ s/, $//;
            return $string;
        }
        else
        {
            $value =~ s/,*$//;
            $value =~ s/,([^ ])/, $1/g;
            return $value;
        }
    }

    sub doubleList
    {
        my $value = shift;
        if (ref($value) eq 'ARRAY')
        {
            my $string = '';
            foreach (@{$value})
            {
                my $val0 = (exists $_->[0]) ? $_->[0] : '';
                my $val1 = '';
                $val1 = '('.$_->[1].')' if defined ($_->[1]);
                $string .= "$val0 $val1, ";
            }
            $string =~ s/ \(\)//g;
            $string =~ s/, $//;
            return $string;
        }
        else
        {
            $value =~ s/;/,/g if $value !~ /,/;
            $value =~ s/;(.*?)(,|$)/ ($1)$2/g;
            $value =~ s/,([^ ])/, $1/g;
            $value =~ s/ \(\)//g;
            $value =~ s/(, ?)*$//;
            return $value;
        }
    }

    sub otherList
    {
        my $value = shift;
        if (ref($value) eq 'ARRAY')
        {
            my $string = '';
            foreach my $line(@{$value})
            {
                $string .= $_.'|' foreach (@{$line});
                $string .= ', ';
            }
            $string =~ s/, $//;
            return $string;
        }
        else
        {
            $value =~ s/,([^ ])/, $1/g;
            $value =~ s/(, ?)*$//;
            return $value;
        }
    }

    sub multipleList
    {
        my ($value, $number) = @_;

        $number = GCUtils::listNameToNumber($number) if $number !~ /^[0-9]+$/;

        return singleList($value) if $number == 1;
        return doubleList($value) if $number == 2;
        #We only return the first column of each line in a string
        return otherList($value);
    }

    sub multipleListToArray
    {
        my $value = shift;
        my @result;
        if (ref($value) eq 'ARRAY')
        {
            foreach (@{$value})
            {
                push @result, $_->[0];
            }
        }
        else
        {
            @result = split /,\s*/, $value;
        }
        return \@result;
    }
};

{
    package GCDates;

    use POSIX qw/strftime setlocale locale_h/;
    use Encode::Locale;
    use locale;

    sub groupDate
    {
        my ($date, $group, $reverse) = @_;

        my ($year, $month, $day, $sign, $prefix, $suffix) = normalizeDate($date,$reverse);
        return "" if (!$year && !$month && !$day);
        $sign = ($sign eq -1) ? "-" : "";
        return $sign.$year if ($group eq "years");
        return $sign.$year."/".$month if ($group eq "months");
        return $sign.$year."/".$month."/".$day if ($group eq "days")
    }

    # Useful to compare date
    sub reverseDate
    {
        my $date = shift;

        if ($date =~ /([0-9]+)\/([0-9]+)\/([0-9]+)/)
        {
            $date =~ s|([0-9]+)/([0-9]+)/([0-9]+)|$3/$2/$1|;
        }
        elsif ($date =~ /([0-9]+)\/([0-9]+)/)
        {
            $date =~ s|([0-9]+)/([0-9]+)|$2/$1/01|;
        }
        elsif ($date =~ /([0-9]+)/)
        {
            $date = "000".$date;
            $date =~ s/000\-/-000/;
            $date =~ s|([0]*)([0-9]{4})|$2/01/01|;
        }
        return $date;
    }

    sub normalizeDate
    {
        my ($date, $reverse) = @_;

        my ($year, $month, $day, $sign, $prefix, $suffix) = splitDate($date,$reverse);

        return "" if ($year eq "" && $month eq "" && $day eq "");
        $month = 1 if ! $month;
        $day = 1 if ! $day;
        ($prefix, $suffix) = (-1, "") if ($sign eq -1 && $prefix eq "");
        return ($year, $month, $day, $sign, $prefix, $suffix);
    }

    sub splitDate
    {
        my ($date, $reverse) = @_;

        my ($prefix, $suffix) = ("", "");
        my $sign = ($date =~ /(^-).*/) ? -1 : 1;
        $date =~ s/^-//;
        $prefix = "-" if $sign eq -1;
        $prefix = '' if (! $prefix);
        $sign = ($date =~ /[0-9]( *(BC|B\.C\.|BCE|B\.C\.E\.))/) ? -1 : $sign;
        $suffix = $date;
        $suffix =~ s/.*[0-9]//;
        $date =~ s/(.*[0-9]).*/$1/;

        my ($year, $month, $day) = ("", "", "");
        if ($date =~ /^([0-9][0-9][0-9][0-9])-([0-9][0-9])-([0-9][0-9])/)
        {
            # ISO 8601 dates
            ($year, $month, $day) = ($1, $2, $3);
        }
        elsif ($date =~ /([0-9]+)\/([0-9]+)\/([0-9]+)/)
        {
            ($year, $month, $day) = $reverse ? ($1, $2, $3) : ($3, $2, $1);
        }
        elsif ($date =~ /([0-9]+)\/([0-9]+)/)
        {
            ($year, $month) = $reverse ? ($1, $2) : ($2, $1);
        }
        elsif ($date =~ /([0-9][0-9][0-9][0-9])/)
        {
            $year= $1;
        }
        elsif ($date =~ /([0-9]+)/)
        {
            $year= $1;
        }
        return ($year, $month, $day, $sign, $prefix, $suffix);
    }

    sub diffDate
    {
        my ($date1, $date2) = @_;

        my ($year1, $month1, $day1, $sign1, $prefix1, $suffix1) = normalizeDate($date1,1);
        my ($year2, $month2, $day2, $sign2, $prefix2, $suffix2) = normalizeDate($date2,1);

        $year1 = $year1 -1 if $sign1 eq -1 && $suffix1; # ISO 8601 : 1 BCE == 0000
        $year2 = $year2 -1 if $sign2 eq -1 && $suffix2; # ISO 8601 : 1 BCE == 0000

        my @cmpDate0 = (1, 1, 1);
        my @cmpDate1 = ($year1, $month1, $day1);
        my @cmpDate2 = ($year2, $month2, $day2);
        $sign1 = -1 if $year1 =~ /^0+$/;            # Calc::Delta_Days does not respect ISO 8601
        $sign2 = -1 if $year2 =~ /^0+$/;            # Calc::Delta_Days does not respect ISO 8601

        if ($sign1 eq -1)
        {
            if ($sign2 eq 1)
            {
                my $diff1 = Date::Calc::Delta_Days(@cmpDate2,@cmpDate0);
                my $diff2 = GCDates::numericDate($date1,1)-GCDates::numericDate("0001/01/01",1);
                return ($diff1 + $diff2);
            }
            else
            {
                return (GCDates::numericDate($date1,1)-GCDates::numericDate($date2,1));
            }
        }
        else
        {
            if ($sign2 eq 1)
            {
                my @cmpDate2 = ($year2, $month2, $day2);
                return Date::Calc::Delta_Days(@cmpDate2, @cmpDate1);
            }
            else
            {
                my $diff1 = Date::Calc::Delta_Days(@cmpDate0,@cmpDate1);
                my $diff2 = GCDates::numericDate("0001/01/01",1)-GCDates::numericDate($date2,1);
                return ($diff1 + $diff2);
            }
        }
    }

    sub previousDate
    {
        my ($date, $reverse) = @_;

        my ($year, $month, $day, $sign, $prefix, $suffix) = normalizeDate($date,$reverse);
        my ($oldyear, $oldmonth, $oldday) = ($year, $month, $day);
        if ($sign eq 1)
        {
            eval {
                ($year, $month, $day) = Date::Calc::Add_Delta_Days(($year, $month, $day), -1);
            };
            if ($@)
            {
                print "\nDBG PreviousDate problem ".$date." ".$oldyear." ".$oldmonth." ".$oldday." ".$year." ".$month." ".$day;
            }
        }
        else
        {
            --$day;
            if ($day eq 0)
            {
                $day = 31;
                --$month;
                if ($month eq 0)
                {
                    $month = 12;
                    ++$year;
                }
            }
        }
        return "".$prefix.$year."/".$month."/".$day.$suffix;
    }

    our $dateFormat;  # strftime format string choosen by the user, required to normalize dates
    our %numericDatesCache = (); # cache for the numerical value of formatted dates

    sub numericDate
    {
        my ($date, $reverse) = @_;

        # TODO : check that $reverse is used
        return $date if ($date eq ";");
        $date =~ s/ *\(.*\)//;
        my $originalDate = $date;
        if ( exists($numericDatesCache{"$date"}) )
        {
            return $numericDatesCache{"$date"};
        }
        if ($date =~ /;/)
        {
            # range of dates
            my ($date1, $date2) = split (/;/, $date);
            return "".numericDate($date1).";".numericDate($date2);
        }
        $date = GCDates::strToTime($date, $dateFormat)
            if $date;
        $date = -99999 if ! $date;
        my ($year, $month, $day, $sign, $prefix, $suffix) = splitDate($date,$reverse);
        $month = 1 if (! $month);
        $day = 1 if (! $day);
        $year = $year - 1 if ($sign eq -1 && ! $prefix && $suffix);
        my $nDate = $sign*$year*12*31 + ($month - 1)*31 + $day;
        $numericDatesCache{"$originalDate"} = $nDate;

        return $nDate;
    }

    sub extractYear
    {
        my $date = shift;

        return $date if $date eq ";";
        return 0 if $date !~ /[0-9]{4}/;
        (my $year = $date) =~ s/.*?(([0-9]{4})).*?/$1/;

        return $year;
    }

    sub noNullNumber
    {
        my $num = shift;
        return 0 if ($num eq '') || (! defined($num));
        return $num;
    }

    our $dtParse;

    sub formatDateTime
    {
        my ($date, $format) = @_;
        my $str;
        eval {
            my $dt = $dtParse->parse_datetime($date);
            my $dtFormat = new DateTime::Format::Strptime(
                                    pattern     => $format,
                                    locale      => $ENV{LANG});
            $str = $dtFormat->format_datetime($dt) if ($dt);
        };
        return $str;
    }

    sub formatTimePiece
    {
        my ($date, $format) = @_;
        my $str;

        my $lang = $ENV{LANG};
        setlocale(LC_TIME, $lang);
        Time::Piece->use_locale();
        eval {
            my $t = Time::Piece->strptime($date, "%Y-%m-%d");
            $str = $t->strftime($format);
        };
        return $str;
    }

    our %time2strCache = ();

    sub timeToStr
    {
        my ($date, $format) = @_;

        return "" if (! $date);

        if ( exists($time2strCache{"$date$format"}) )
        {
            return $time2strCache{"$date$format"};
        }

        my $originalDate = $date;
        my ($year, $month, $day, $sign, $prefix, $suffix) = GCDates::splitDate($date);
        $year = $year + 1 if $sign eq -1 && $suffix;
        $prefix = "" if $sign eq -1 && $suffix;

        return "".$prefix.$year.$suffix if (! $month);
        return "".$prefix.$month."/".$year.$suffix if (! $day);

        # workaround for a bug in Strptime that can't parse dates from first millenium
        my $date1 = "000$year-$month-$day";
        my $str;
        $str = formatDate(substr($date1, length($date1)-10), $format);
        $date = $str if $str;
        $str = "".$prefix.$date.$suffix;
        $time2strCache{"$originalDate$format"} = $str;
        return $str;
    }

    sub parseTimePiece
    {
        my ($date, $format, $lang) = @_;
        my $str;

        $lang = GCLang::getFullLang($lang) if $lang !~ /_/;
        # query and save the old locale
        my $old_locale = setlocale(LC_TIME);
        setlocale(LC_TIME, $lang);
        Time::Piece->use_locale();
        eval {
            # force partial match to die instead of printing the warning
            # "garbage at end of string in strptime"
            local $SIG{__WARN__} = sub { die @_ };

            my $t = Time::Piece->strptime($date, $format);
            $str = sprintf('%02d/%02d/%4d', $t->mday, $t->mon, $t->year);
        };
        if ($@)
        {
            return $date;
        }
        setlocale(LC_TIME, $old_locale);
        return $str;
    }

    sub parseDateTime
    {
        my ($date, $format, $lang) = @_;

        my $str;
        eval {
            my $dt = new DateTime::Format::Strptime(
                                    pattern     => $format,
                                    locale      => $lang);
            my $dt1 = $dt->parse_datetime($date);
            $str = "$3/$2/$1"
                if ($dt1 && "".$dt1 =~ m/([0-9][0-9][0-9][0-9])-([0-9][0-9])-([0-9][0-9])/);
        };
        if ($@)
        {
            warn $@;
        }
        return $str;
    }

    our %str2timeCache = ();

    sub strToTime
    {
        my ($date, $format, $lang) = @_;
        my $originalDate = $date;
        my $str;

        if (exists($str2timeCache{"$date$format"}) )
        {
            return $str2timeCache{"$date$format"};
        }

        # if optional parameter $lang is set, use it for the input format
        $lang = $lang // $ENV{LANG};
        $lang =~ s/^DE$/de-DE/; # prevent conversion to nds-DE
        $date =~ s/,//g;
        my $sign = ($date =~ /^-/) ? -1 : 1;
        my $suffix = "";
        my $signBC = ($date =~ /[0-9]( *(BCE?|B\.C\.E?\.?))/) ? -1 : 1;
        $suffix = $1 if ($signBC eq -1);
        $date =~ s/^- *//;
        $date =~ s/ *(BCE?|B\.C\.E?\.?)//;
        $date =~ s/Sept /Sep /; # bad Amazon dates
        $date =~ s/(\d)(st|nd|th) /$1 /; # MobyGame

        # workaround for a bug in Strptime that can't parse dates from first millenium
        if ($format =~ /^%Y/)
        {
            if ($date =~ /^([0-9]+)/)
            {
                my $year = $1;
                my $l = length($year);

                $date = "0$date" if (length($year) eq 3);
                $date = "00$date" if (length($year) eq 2);
                $date = "000$date" if (length($year) eq 1);
            }
        }
        elsif ($format =~ /%Y$/)
        {
            if ($date =~ /([0-9]+)$/)
            {
                my $year = $1;
                my $l = length($year);

                $date = substr($date, 0, length($date)-3)."0$year" if (length($year) eq 3);
                $date = substr($date, 0, length($date)-2)."00$year" if (length($year) eq 2);
                $date = substr($date, 0, length($date)-1)."000$year" if (length($year) eq 1);
            }
        }
        $str = parseDate($date, $format, $lang);
        $str = $originalDate if ! $str;
        my ($year, $month, $day, $signN, $prefixN, $suffixN) = GCDates::splitDate($str);
        $year = $year - 1 if $signBC eq -1 && $suffix;
        my $strSign = ($sign eq -1 || $signBC eq -1) ? "-" : "";
        $month .= "/" if $month;
        $day .= "/" if $day;
        $str = "".$strSign."$day$month$year".$suffix;
        $str2timeCache{"$originalDate$format"} = $str;
        return $str;
    }

    sub setDateFormat
    {
        my $newDateFormat = shift;

        $dateFormat = $newDateFormat;
        %numericDatesCache = ();
        %str2timeCache = ();
        %time2strCache = ();
    }
};

our $hasTimeConversion;
BEGIN {
    $hasTimeConversion = 1;
    eval 'use DateTime::Format::Strptime';
    undef &GCDates::parseDate;
    if (!$@)
    {
        *GCDates::formatDate = \&GCDates::formatDateTime;
        *GCDates::parseDate = \&GCDates::parseDateTime;
        $GCDates::dtParse = new DateTime::Format::Strptime(
                                    pattern     => "%Y-%m-%d",
                                    locale      => $ENV{LANG});
    }
    else
    {
        eval 'use Time::Piece';
        if (!$@)
        {
            *GCDates::formatDate = \&GCDates::formatTimePiece;
            *GCDates::parseDate = \&GCDates::parseTimePiece;
        }
        else
        {
            $hasTimeConversion = 0;
            *GCDates::strToTime = sub {return $_[0]};
            *GCDates::timeToStr = sub {return $_[0]};
        }
    }
}

1;
