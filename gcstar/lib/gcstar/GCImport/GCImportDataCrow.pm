package GCImport::GCImportDataCrow;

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
use utf8;
use GCImport::GCImportBase;

{
    package GCImport::GCImporterDataCrow;
    use base qw(GCImport::GCImportBaseClass);

    use XML::Simple;


    use GCUtils 'localName';
    
    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);
        return $self;
    }

    sub getName
    {
        return "DataCrow (.xml)";
    }
    
    sub getFilePatterns
    {
       return (['DataCrow (.xml)', '*.xml']);
    }
    
    sub getModelName
    {
        my $self = shift;
        return $self->{model}->getName;
    }

    sub getOptions
    {
        my $self = shift;
        return [
        {
            name => 'copyPics',
            type => 'yesno',
            label => 'CopyPictures',
            default => '1'
        }];
    }
    
    # Ignored for the moment
    sub wantsFieldsSelection
    {
        return 0;
    }
    sub getEndInfo
    {
        return "";
    }

    sub getItemsArray
    {
        my ($self, $file) = @_;

        my $parent = $self->{options}->{parent};
        $self->{modelsFactory} = $parent->{modelsFactory};
        $self->{modelAlreadySet} = 0;

        my $copyPics = 1;
        $copyPics = $self->{options}->{copyPics}
            if exists $self->{options}->{copyPics};

                my $xml;
        my $data;
        # creer un objet
        $xml = XML::Simple->new; # sans keyAttr les dvd seront dans une liste ou chaque dvd sera identifie par l'emplacement qu'il a dans cette liste
        $data = $xml->XMLin (
            localName($file),
            forceArray => ['book','authors', 'publishers'],
            KeyAttr    => ['']
        );

        my @result; 
        my $book;
        $file =~ s/.*\///;
        $file =~ s/.xml//;
        
        foreach $book(@{$data->{book}}){
                my $item;
                
                $item->{title} = $book->{title};
                $item->{date} = $book->{created};
                $item->{publication} = $book->{year};
                $item->{description} = $book->{description};
                $item->{webpage} = $book->{webpage};
                $item->{pages} = $book->{pages};
                $item->{isbn} = $book->{'isbn-13'};
                $item->{genre} = $book->{category};
                $item->{authors} = $book->{'authors-list'};
                $item->{publisher} = $book->{'publishers-list'};
                $item->{cover} = $book->{'picture-front'};
                my $pictureName = $book->{'picture-front'};
                $pictureName =~ s/.*$file/$file/;
                $pictureName =~ s/\\/\//;
                $item->{cover} = $pictureName;
                push @result, $item;
        }
        return \@result;
    }
}

1;
