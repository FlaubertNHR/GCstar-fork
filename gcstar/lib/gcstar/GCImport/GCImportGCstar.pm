package GCImport::GCImportGCstar;

###################################################
#
#  Copyright 2005-2007 Tian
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
use GCImport::GCImportBase;

{
    package GCImport::GCImporterGCstar;
    use base qw(GCImport::GCImportBaseClass);

    use File::Copy;
    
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
        return "GCstar (.gcs)";
    }
    
    sub getFilePatterns
    {
       return (['GCstar (.gcs)', '*.gcs']);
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
    
    sub preloadModel
    {
        my ($self, $model) = @_;
        # Preload the model into the factory cache
        $self->{modelsFactory}->getModel($model);
    }

    sub setCurrentModel
    {
        my ($self, $model) = @_;
        $self->{model} = $self->{modelsFactory}->getModel($model)
    }

    sub setCurrentModelFromInline
    {
        my ($self, $container) = @_;
        $self->{model} = GCModelLoader->newFromInline($self, $container);
    }

    sub getItemsArray
    {
        my ($self, $file) = @_;
                
#        my $loader = new GCItems($self->{options}->{parent});
        
#        $loader->load($file, undef, undef, 1);
#        $loader->{model} = $self->{options}->{parent}->{model};
#        $self->{modelAlreadySet} = 1;
#        $self->{extractedModel} = $loader->{model}->getName;

#        if ($self->{options}->{copyPics})
#        {
#            #Copying pictures
#            foreach (@{$loader->{itemArray}})
#            {
#                my $title = $_->{$loader->{model}->{commonFields}->{title}};
#                foreach my $field(@{$loader->{model}->{fieldsImage}})
#                {
#                    (my $suffix = $_->{$field}) =~ s/.*?(\.[^.]*)$/$1/;
#                    my $imageFile = $self->{options}->{parent}->getUniqueImageFileName($suffix, $title);
#                    copy($_->{$field}, $imageFile)
#                        if $_->{$field};
#                    $_->{$field} = $imageFile;
#                }
#            }
#        }

#        return $loader->{itemArray};

        my $parent = $self->{options}->{parent};

        $self->{modelsFactory} = $parent->{modelsFactory};
        $self->{panel} = $parent->{panel};

        use GCBackend::GCBackendXmlParser;
        my $backend = new GCBackend::GCBeXmlParser($self);            
        $backend->setParameters($file);
        my $loaded = $backend->load(0);
        my $itemArray = $loaded->{data};

        if ($self->{options}->{copyPics})
        {
            #Copying pictures
            foreach (@$itemArray)
            {
                my $title = $_->{$self->{model}->{commonFields}->{title}};
                foreach my $field(@{$self->{model}->{fieldsImage}})
                {
                    (my $suffix = $_->{$field}) =~ s/.*?(\.[^.]*)$/$1/;
                    my $imageFile = $parent->getUniqueImageFileName($suffix, $title);
                    copy(GCUtils::getDisplayedImage($_->{$field}, '', $file),
                         $imageFile)
                        if $_->{$field};
                    $_->{$field} = $imageFile;
                }
            }
        }
        return $itemArray;

    }
}

1;
