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

    sub new
    {
        my ($proto) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {};
        bless $self, $class;
        return $self;
    }

    my %inlineModel;
    my %inlinePreferences;

    sub load
    {
        my ($self, $file, $splash) = @_;
        my @data;
        
        
        
        return (\@data, \%inlineModel, \%inlinePreferences);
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
    }
    
    sub EndDocument
    {
        $globalInstance->{parent}->setCurrentModelFromInline($globalInstance)
            if $globalInstance->{inlineModel};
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
                $newItem->{$currentTag} =  {} if (ref($newItem->{$currentTag})  ne 'HASH');
                push @{$newItem->{$currentTag}->{line}}, {col => []};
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
                $globalInstance->{inlineModel} .= "<$tag".HashToXMLString(%attrs).'>';
            }
            elsif ($prefCap)
            {
                $globalInstance->{inlinePreferences} .= "<$tag".HashToXMLString(%attrs).'>';
            }
            elsif ($tag eq 'item')
            {
                $newItem = {};
                $isItem = 1;
            }
            elsif ($tag eq 'information')
            {
                $globalInstance->{information} = {};
                $isInfo = 1;
            }
            elsif ($tag eq $GCData::inlineCollectionTag)
            {
                $modCap = 1;
                $anyCap = 1;
                $globalInstance->{inlineModel} = '<collection'.HashToXMLString(%attrs).">\n";
            }
            elsif ($tag eq $GCData::inlinePreferencesTag)
            {
                $prefCap = 1;
                $anyCap = 1;
                $globalInstance->{inlinePreferences} = '<preferences'.HashToXMLString(%attrs).">\n";
            }
            elsif ($tag eq $GCData::collectionTag)
            {
                $globalInstance->{nbItems} = $attrs{items};
                $globalInstance->{splash}->setItemsTotal($globalInstance->{nbItems})
                    if $globalInstance->{splash};
                if ($attrs{type} ne 'inline')
                {
                    $globalInstance->{parent}->setCurrentModel($attrs{type});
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
                    $globalInstance->{inlineModel} .= '</'.$GCData::collectionTag.'>';
                    if ($globalInstance->{inlinePreferences})
                    {
                        $globalInstance->{parent}->setCurrentModelFromInline($globalInstance);
                        $globalInstance->{inlineModel} = '';
                    }
                        
                }
                else
                {
                    $globalInstance->{inlineModel} .= '</'.$_[1].">\n";
                }
                return;
            }
            else
            {
                if ($_[1] eq $GCData::inlinePreferencesTag)
                {
                    $anyCap = $modCap;
                    $prefCap = 0;
                    $globalInstance->{inlinePreferences} .= '</'.$GCData::preferencesTag.'>';
                    if ($globalInstance->{inlineModel})
                    {
                        $globalInstance->{parent}->setCurrentModelFromInline($globalInstance);
                        $globalInstance->{inlineModel} = '';
                    }
                }
                else
                {
                    $globalInstance->{inlinePreferences} .= '</'.$_[1].">\n";
                }
                return;
            }
        }

        if ($_[1] eq 'item')
        {
            push @{$globalInstance->{itemArray}}, $newItem;
            $currentCount++;

            $globalInstance->{panel}->{$_}->addHistory($newItem->{$_}, 1)
                foreach (@{$globalInstance->{model}->{fieldsHistory}});
            foreach (@{$globalInstance->{model}->{fieldsNotNull}})
            {
                $newItem->{$_} = $globalInstance->{model}->{fieldsInfo}->{$_}->{init} if ! $newItem->{$_};
            }
            
            my $id = $newItem->{$globalInstance->{model}->{commonFields}->{id}};
            $globalInstance->{maxId} = $id
                if $id > $globalInstance->{maxId};
            if ($globalInstance->{filterSearch}->test($newItem))
            {
                $globalInstance->{toBeDisplayed}->{$id} = 1;
            }
            else
            {
                $globalInstance->{toBeDisplayed}->{$id} = 0;
            }
    
            $globalInstance->{splash}->setProgressForItemsLoad($currentCount)
                if $globalInstance->{splash};

            my ($serie, $rank) = ($newItem->{$globalInstance->{serieField}},
                                  $newItem->{$globalInstance->{rankField}});
            if ($serie)
            {
                if ($globalInstance->isRankNumeric)
                {            
                    $globalInstance->{minRanks}->{$serie} = 1001 if ! exists $globalInstance->{minRanks}->{$serie};
                    $globalInstance->{maxRanks}->{$serie} = -1 if ! exists $globalInstance->{maxRanks}->{$serie};
                    $globalInstance->{minRanks}->{$serie} = $rank if ($rank < $globalInstance->{minRanks}->{$serie});
                    $globalInstance->{maxRanks}->{$serie} = $rank if ($rank > $globalInstance->{maxRanks}->{$serie});
                }
                else
                {            
                    $globalInstance->{minRanks}->{$serie} = 'ZZZZZ' if ! exists $globalInstance->{minRanks}->{$serie};
                    $globalInstance->{maxRanks}->{$serie} = ' ' if ! exists $globalInstance->{maxRanks}->{$serie};
                    $globalInstance->{minRanks}->{$serie} = $rank if ($rank lt $globalInstance->{minRanks}->{$serie});
                    $globalInstance->{maxRanks}->{$serie} = $rank if ($rank gt $globalInstance->{maxRanks}->{$serie});
                }            
            }
            $isItem = 0;
        }
        elsif ($_[1] eq 'information')
        {
            $isInfo = 0 if !$isItem;
        }
        elsif ($inCol)
        {
            # We are closing a col as it could not have tags inside
            my $linesRef = $newItem->{$currentTag}->{line};
            push @{$linesRef->[$#{$linesRef}]->{col}}, $currentCol;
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
            $globalInstance->{information}->{$currentTag} .= $_[1];
        }
        else
        {
            if ($modCap)
            {
                $globalInstance->{inlineModel} .= $_[1];
            }
            elsif ($prefCap)
            {
                $globalInstance->{inlinePreferences} .= $_[1];
            }
        }
    }

}


1;