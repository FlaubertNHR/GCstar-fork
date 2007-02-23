package GCBackend::GCBackendXmlParser;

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
use utf8;

{
    package GCBackend::GCBeXmlParser;
    
    my $globalInstance;
    my $globalSplash;
    my $globalModelLoader;
    my @data;
    my %information;
    my %histories;
    my $maxId;

    sub new
    {
        my ($proto) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {};
        bless $self, $class;
        return $self;
    }

    sub load
    {
        my ($self, $modelLoader, $file, $splash) = @_;

        if (! -r $file)
        {
            return {error => 'OpenError'};
        }

        @data = ();
        %information = ();
        %histories = ();
        $maxId = 0;

        print "Loading $file\n";

        $globalInstance = $self;
        $globalSplash = $splash;
        $globalModelLoader = $modelLoader;
        
        my $parser = XML::Parser->new(Handlers => {
            Init  => \&StartDocument,
            Final => \&EndDocument,
            Start => \&StartTag,
            End   => \&EndTag,
            Char  => \&Text,
        });
        $parser->parsefile($file);

        # TODO : Compare performances with and without the compact belowe because the duplicates are checked
        # also when adding to the graphical components
        # Compact histories. We didn't filtered previously for performances issues
        GCUtils::compactHistories(\%histories);

        return {
            error => 0,
            data => \@data,
            information => \%information,
            histories => \%histories,
            gotHistory => 1,   # We always have an initalized history with this BE.
            maxId => $maxId,
            };
    }
    
    sub save
    {
        my ($self, $splash) = @_;
    }
    
        # Parser routines
    
    sub HashToXMLString
    {
        my %hash = @_;
        my $result = '';
        foreach (keys %hash)
        {
            $result .= " $_=\"".$hash{$_}.'"';
        }
        return $result;
    }
    
    # Some globals to speed up things
    my $inCol;
    my $inLine;
    my $currentTag;
    my $currentCol;
    my $currentCount;
    my $currentIsList;
    my $isItem;
    my $isInfo;
    my $newItem;
    my $modCap;
    my $prefCap;
    my $anyCap;
    my $inlineModel;
    my $inlinePreferences;
    
    sub StartDocument
    {
        $isItem = 0;
        $inLine = 0;
        $inCol = 0;
        $currentCol = '';
        $currentCount = 0;
        $modCap = 0;
        $prefCap = 0;
        $anyCap = 0;
        $inlineModel = '';
        $inlinePreferences = '';
    }
    
    sub EndDocument
    {
        $globalModelLoader->setCurrentModelFromInline({inlineModel => $inlineModel,
                                                       inlinePreferences => $inlinePreferences})
            if $inlineModel;
    }
    
    sub StartTag
    {
        #my ($expat, $tag, %attrs) = @_;
        if ($isItem)
        {
            if ($inLine)
            {
                #Only a col could start in a line
                $inCol = 1;
            }
            elsif ($_[1] eq 'line')
            {
                $inLine = 1;
                $currentIsList = 1;
                $newItem->{$currentTag} = [] if (ref($newItem->{$currentTag}) ne 'ARRAY');
                #push @{$newItem->{$currentTag}->{line}}, {col => []};
                push @{$newItem->{$currentTag}}, [];
            }
            else
            {
                $currentIsList = 0;
                $currentTag = $_[1];
            }
        }
        elsif ($isInfo)
        {
            $currentTag = $_[1];
        }
        else
        {
            my ($expat, $tag, %attrs) = @_;
            if ($modCap)
            {
                $inlineModel .= "<$tag".HashToXMLString(%attrs).'>';
            }
            elsif ($prefCap)
            {
                $inlinePreferences .= "<$tag".HashToXMLString(%attrs).'>';
            }
            elsif ($tag eq 'item')
            {
                $newItem = {};
                $isItem = 1;
            }
            elsif ($tag eq 'information')
            {
                $isInfo = 1;
            }
            elsif ($tag eq $GCData::inlineCollectionTag)
            {
                $modCap = 1;
                $anyCap = 1;
                $inlineModel = '<collection'.HashToXMLString(%attrs).">\n";
            }
            elsif ($tag eq $GCData::inlinePreferencesTag)
            {
                $prefCap = 1;
                $anyCap = 1;
                $inlinePreferences = '<preferences'.HashToXMLString(%attrs).">\n";
            }
            elsif ($tag eq $GCData::collectionTag)
            {
                $globalSplash->setItemsTotal($attrs{items})
                    if $globalSplash;
                if ($attrs{type} ne 'inline')
                {
                    $globalModelLoader->setCurrentModel($attrs{type});
                }
            }
        }
    }

    sub EndTag
    {
        if ($anyCap)
        {
            if ($modCap)
            {
                if ($_[1] eq $GCData::inlineCollectionTag)
                {
                    $anyCap = $prefCap;
                    $modCap = 0;
                    $inlineModel .= '</'.$GCData::collectionTag.'>';
                    if ($inlinePreferences)
                    {
                        $globalModelLoader->setCurrentModelFromInline({inlineModel => $inlineModel,
                                                                       inlinePreferences => $inlinePreferences});
                        $inlineModel = '';
                    }
                        
                }
                else
                {
                    $inlineModel .= '</'.$_[1].">\n";
                }
                return;
            }
            else
            {
                if ($_[1] eq $GCData::inlinePreferencesTag)
                {
                    $anyCap = $modCap;
                    $prefCap = 0;
                    $inlinePreferences .= '</'.$GCData::preferencesTag.'>';
                    if ($inlineModel)
                    {
                        $globalModelLoader->setCurrentModelFromInline({inlineModel => $inlineModel,
                                                                       inlinePreferences => $inlinePreferences});
                        $inlineModel = '';
                    }
                }
                else
                {
                    $inlinePreferences .= '</'.$_[1].">\n";
                }
                return;
            }
        }

        if ($_[1] eq 'item')
        {
            push @data, $newItem;
            $currentCount++;

            foreach (@{$globalModelLoader->{model}->{fieldsHistory}})
            {
                push @{$histories{$_}}, $newItem->{$_};
            }
            foreach (@{$globalModelLoader->{model}->{fieldsNotNull}})
            {
                $newItem->{$_} = $globalModelLoader->{model}->{fieldsInfo}->{$_}->{init} if ! $newItem->{$_};
            }
            
            my $id = $newItem->{$globalModelLoader->{model}->{commonFields}->{id}};
            $maxId = $id
                if $id > $maxId;

            $globalSplash->setProgressForItemsLoad($currentCount)
                if $globalSplash;

            $isItem = 0;
        }
        elsif ($_[1] eq 'information')
        {
            $isInfo = 0 if !$isItem;
        }
        elsif ($inCol)
        {
            # We are closing a col as it could not have tags inside
            #my $linesRef = $newItem->{$currentTag}->{line};
            #push @{$linesRef->[$#{$linesRef}]->{col}}, $currentCol;
            push @{$newItem->{$currentTag}->[-1]}, $currentCol;
            $currentCol = '';
            $inCol = 0;            
        }
        else
        {
            # The only tag that could prevent us from closing a line is col, but it has
            # already been managed
            if ($inLine)
            {
                $inLine = 0;
            }
            else
            {
                $currentTag = '';
            }
        }
    }

    sub Text
    {
        if ($isItem)
        {
            if ((! $currentTag)
             || $inLine
             || $currentIsList
             || ((!$newItem->{$currentTag}) && ($_[1] =~ /^\s*$/oms)))
            {
                if ($inCol)
                {
                    return if $_[1] =~ /^\s*$/oms;
                    $currentCol .= $_[1];
                }
            }
            else
            {
                $newItem->{$currentTag} .= $_[1];
            }
        }
        elsif ($isInfo)
        {
            return if $_[1] =~ /^\s*$/oms;
            $information{$currentTag} .= $_[1];
        }
        else
        {
            if ($modCap)
            {
                $inlineModel .= $_[1];
            }
            elsif ($prefCap)
            {
                $inlinePreferences .= $_[1];
            }
        }
    }

}


1;
