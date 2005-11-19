package GCData;

###################################################
#
#  Copyright 2005 Tian
#
#  This file is part of GCfilms.
#
#  GCfilms is free software; you can redistribute it and/or modify
#  it under the terms of the GNU General Public License as published by
#  the Free Software Foundation; either version 2 of the License, or
#  (at your option) any later version.
#
#  GCfilms is distributed in the hope that it will be useful,
#  but WITHOUT ANY WARRANTY; without even the implied warranty of
#  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#  GNU General Public License for more details.
#
#  You should have received a copy of the GNU General Public License
#  along with GCfilms; if not, write to the Free Software
#  Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
#
###################################################

use strict;

#use GCDisplay;

{
    package GCItems;

    use GCModel;
    use XML::Simple;
    
    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {};

        $self->{parent} = $parent;

        $self->{imagesToBeRemoved} = ();
        $self->{imagesToBeAdded} = ();
        $self->{itemArray} = [];

        #$self->{currentSortOrder} = 1;
        #$self->{currentSortField} = 'title';
        
        $self->{currentItem} = -1;
        $self->{currentId} = -1;
        $self->{hasBeenDeleted} = 0;
        $self->{block} = 0;
        $self->{filterSearch} = new GCFilterSearch;

        bless ($self, $class);
        return $self;
    }

    sub initModel
    {
        my ($self, $model) = @_;
        $model = 'GCfilms' if ! $model;
        $self->{model} = $self->{parent}->setCurrentModel($model);

        my @fields;
        my %fieldsInfo;
        my @fieldsHistory;
        my $name;
        foreach (@{$self->{model}->{fields}})
        {
            $name = $_->{value};
            push @fields, $name;
            $fieldsInfo{$name} = $_;
            $fieldsInfo{$name}->{displayed} = $self->{model}->getDisplayedText($fieldsInfo{$name}->{label});
            if (($_->{type} =~ /history/)
             || ($_->{type} eq 'single list')
             || ($_->{type} eq 'double list'))
            {
                push @fieldsHistory, $name;
                $fieldsInfo{$name}->{hasHistory} = 1;
            }
        }
        $self->{fields} = \@fields;
        $self->{fieldsInfo} = \%fieldsInfo;
        $self->{fieldsHistory} = \@fieldsHistory;
        
        $self->{collectionField} = $self->{model}->{preferences}->groupBy;
        $self->{rankField} = $self->{model}->{preferences}->orderBy;
        $self->{idField} = $self->{model}->{commonFields}->{id};
        $self->{titleField} = $self->{model}->{commonFields}->{title};
        $self->{borrowerField} = $self->{model}->{commonFields}->{borrower}->{name};
        $self->{lendDateField} = $self->{model}->{commonFields}->{borrower}->{date};

        $self->{parent}->notifyModelChange;
        #$self->{parent}->setItemsList(1);
    }

    sub getFieldsCopy
    {
        my $self = shift;
        my @result;
        foreach (@{$self->{fields}})
        {
            push @result, $_;
        }
        return \@result;
    }
 
    sub getDisplayedInfo
    {
        my $self = shift;
        # It will return a reference to an array. Each item will
        # be like this :
        # title => 'title of the corresponding tab'
        # items => [ collection of items {id => '', label => ''} ]
        my $result = [];
        my %groups;
        
        my $i = 0;
        foreach (@{$self->{fields}})
        {
            my $info = $self->{fieldsInfo}->{$_};
            my $group = $info->{group};
            push @{$groups{$group}}, {
                id => $_,
                label => $self->{model}->getDisplayedText($info->{label})
            };
            
            $i++;
        }

        foreach (@{$self->{model}->{groups}})
        {
            push @$result, {
                title => $self->{model}->getDisplayedText($_->{label}),
                items => $groups{$_->{identifier}}
            };
        }
        
        return $result;
    }
 
    sub getEmptyInfo
    {
        my $self = shift;
        my $info = {};
        $info->{$_} = $self->{fieldsInfo}->{$_}->{initValue} foreach (@{$self->{fields}});
        return $info;
    }

    sub setPanel
    {
        my ($self, $panel) = @_;
        $self->{panel} = $panel;
    }

    sub updateCurrentFromPanel
    {
        my ($self, $panel) = @_;
        my $previousPanel = $self->{panel};
        $self->{panel} = $panel;
        $self->updateCurrent;
        $self->{panel} = $previousPanel;
    }

    sub updateCurrent
    {
        my $self = shift;

        #GCUtils::printStack;

        return if $self->{currentItem} == -1;
        my $oldTitle = $self->{itemArray}[$self->{currentItem}]->{title};

        my $idField = $self->{model}->{commonFields}->{id};

        my $panelId = $self->{panel}->$idField;
        my $previousId = $self->{itemArray}[$self->{currentItem}]->{$idField};
        
        if ($panelId &&
           ($panelId != $previousId))
        {
		  $self->{itemArray}[$self->{currentItem}]->{id} = $self->{panel}->$idField;
		  $self->{maxId} = $panelId if ($panelId > $self->{maxId});
		  $self->findMaxId if $previousId == $self->{maxId};
		  $self->{currentId} = $panelId;
		  $self->{toBeDisplayed}->{$panelId} = 1;
		  $self->{toBeDisplayed}->{$previousId} = 0;
        }
        $self->{panel}->$idField($self->{itemArray}[$self->{currentItem}]->{$idField}) if $self->{panel}->$idField;

        my $info = $self->{itemArray}[$self->{currentItem}];
        
        my $previous = {$idField => $previousId};
        for my $field (keys %{$info})
        {
            next if $field eq $idField;
            $previous->{$field} = $info->{$field};
            if ($self->{fieldsInfo}->{$field}->{hasHistory})
            {
                $self->{panel}->{$field}->addHistory;
#                my $tmp = $self->{panel}->$field;
#                if ($self->addHistory($field, $tmp))
#                {
#                    $self->{panel}->setHistory($field, $self->getHistory($field));
#                    if ($field eq 'type')
#                    {
#                        $self->{parent}->{menubar}->setTypes($self->getHistory('type'));
#                    }
#                    $self->{panel}->$field($tmp);
#                }
            }
            $info->{$field} = $self->{panel}->$field;
            $self->{parent}->{menubar}->checkFilter($field);
        }

        if (($previous->{$self->{collectionField}})
         && (($previous->{$self->{collectionField}} != $info->{$self->{collectionField}})
          || ($self->{minRanks}->{$previous->{$self->{collectionField}}} == $previous->{$self->{rankField}})
          || ($self->{maxRanks}->{$previous->{$self->{collectionField}}} == $previous->{$self->{rankField}})))
        {
            #Min or max rank has to be changed for previous collection
            $self->findMinMaxForCollection($previous->{$self->{collectionField}});
        }

        if (($info->{$self->{collectionField}})
         && (($self->{minRanks}->{$info->{$self->{collectionField}}} > $info->{$self->{rankField}})
          || ($self->{maxRanks}->{$info->{$self->{collectionField}}} < $info->{$self->{rankField}})))
        {
            #Min or max rank has to be changed for new collection
            $self->findMinMaxForCollection($info->{$self->{collectionField}});
        }
        
        $self->{minRanks}->{$info->{$self->{collectionField}}} = $info->{$self->{rankField}}
            if  $info->{$self->{collectionField}}
            && ($info->{$self->{rankField}} < $self->{minRanks}->{$info->{$self->{collectionField}}});
        $self->{maxRanks}->{$info->{$self->{collectionField}}} = $info->{$self->{rankField}}
            if  $info->{$self->{collectionField}}
            && ($info->{$self->{rankField}} > $self->{maxRanks}->{$info->{$self->{collectionField}}});
                
        if (($oldTitle ne $self->{itemArray}[$self->{currentItem}]->{title}) &&
            ($self->{currentSortField} eq 'title'))
        {
            use locale;
            my $current = $self->{itemArray}[$self->{currentItem}];
            my $next = 0;
            my $previous = 0;
            
            $next = $self->{itemArray}[$self->{currentItem} + 1]
                if $self->{currentItem} < ($self->{nbItems} - 1);
 
            $previous = $self->{itemArray}[$self->{currentItem} - 1]
                if $self->{currentItem} > 0;
 
            if (
                 (
                    $self->{nbItems} < 4
                 ) ||
                 (
                   $next && $previous &&
                   (
                     ($self->compareItems($current, $previous) < 0) ||
                     ($self->compareItems($current, $next) > 0)
                   )
                 ) ||
                 (
                    $next &&
                    ($self->compareItems($current, $next) > 0)
                 ) ||
                 (
                    $previous &&
                    ($self->compareItems($current, $previous) < 0)
                 )
               )
            {
    		    $self->reloadList;
    		    return 1;
            }
        }
        if ($self->{parent}->{itemsList}->changeCurrent($previous, $info))
        {
            $self->reloadList;
            return 1;
        }
        return 0;
    }
    
    sub currentTitle
    {
        my $self = shift;

        return $self->{itemArray}[$self->{currentItem}]->{title};
    }
    
    sub displayCurrent
    {
        my $self = shift;
        $self->displayInPanel($self->{panel});
    }
    
    sub displayInPanel
    {
        my ($self, $panel, $idx) = @_;
        
        $idx = $self->{currentItem} if $idx == undef;
        return if $self->{currentItem} < 0;
        
        for my $field (@{$self->{fields}})
        {
            $panel->$field($self->{itemArray}[$idx]->{$field});
        }
        
        $panel->dataChanged;
    }

    sub display
    {
        my $self = shift;

        return if ! $self->{nbItems};

        my $number = shift;

        $number = 0 if $number == -1;

        $number = $self->selectToId($number);
        $self->{currentId} = $self->{itemArray}[$number]->{id};

        my $hasBeenReloaded = 0;

        if (($self->{currentItem} > -1) && !($self->{hasBeenDeleted}))
        {
            $hasBeenReloaded = $self->updateCurrent;
        }
        else
        {
            $self->{currentItem} = $number;
        }

        $self->{hasBeenDeleted} = 0;

        $self->{currentItem} = $number if ! $hasBeenReloaded;
        $self->displayCurrent;
    }

    sub setFilter
    {
        my ($self, $filter, $parameter) = @_;

#        my $filtered = 1;
#        if ($filter eq 'seen')
#        {
#            if ($parameter eq 'notseen')
#            {
#                $self->{filterSearch}->setSeen(0);
#            }
#            else
#            {
#                $self->{filterSearch}->setSeen(-1);
#            }
#        }
#        elsif ($filter eq 'genre')
#        {
#            if ($parameter eq 'all')
#            {
#                $self->{filterSearch}->setType('');
#            }
#            else
#            {
#                $self->{filterSearch}->setType($parameter);
#            }
#        }
#        elsif ($filter eq 'rating')
#        {
#            if ($parameter eq 'all')
#            {
#                $self->{filterSearch}->setRating(0);
#            }
#            else
#            {
#                $self->{filterSearch}->setRating($parameter);
#            }
#        }
#        elsif ($filter eq 'age')
#        {
#            if ($parameter eq 'all')
#            {
#                $self->{filterSearch}->setAge(-1);
#            }
#            else
#            {
#                $self->{filterSearch}->setAge($parameter);
#            }
#        }
#        elsif ($filter eq 'borrowing')
#        {
#            if ($parameter eq 'all')
#            {
#                $self->{filterSearch}->setBorrowed(-1);
#            }
#            else
#            {
#                $self->{filterSearch}->setBorrowed(($parameter eq 'yes') ? 1 : 0);
#            }
#        }
#        elsif ($filter eq 'search')
#        {
#            if ($parameter eq 'all')
#            {
#                $filtered = 0;
#                $self->{filterSearch}->clear;
#            }
#            else
#            {
#                $self->{filterSearch}->setOptions($parameter);
#            }
#        }

        my $filtered = 1;

        $self->{filterSearch}->setFilter($filter, $parameter, $self->{model}->getFilterType($filter));

        $self->filter;
        $self->reloadList($self->{parent}, 1, $filtered);
        
        $self->displayCurrent;
    }

    sub setSearch
    {
        my ($self, $info) = @_;
        
        $self->{filterSearch}->clear;
        $self->{filterSearch}->setFilter($_, $info->{$_}, $self->{model}->getFilterType($_))
            foreach (keys %$info);

        $self->filter;
        $self->reloadList($self->{parent}, 1, 1);
        
        $self->displayCurrent;
    }

    sub filterTest
    {
        my ($self, $value) = @_;

		return $self->{filterSearch}->test($value);
    }

    sub filter
    {
        my $self = shift;

        my %tmpMap = {};        
        my $i;
        for ($i = 0; $i < $self->{nbItems}; $i++)
        {
            my $id = $self->{itemArray}[$i]->{id};
            if ($self->filterTest($self->{itemArray}[$i]))
            {
                $tmpMap{$id} = 1;
            }
            else
            {
                $tmpMap{$id} = 0;
            }
        }
       $self->{toBeDisplayed} = \%tmpMap;
    }

#    sub clearHistories
#    {
#        my $self = shift;
#        
#        foreach (@{$self->{fieldsHistory}})
#        {
#            $self->{$_.'History'} = {};
#        }
#    }

#    sub addHistory
#    {
#        my ($self, $field, $value) = @_;
#        my $added = 0;
#        if ($self->{fieldsInfo}->{$field}->{isList})
#        {
#            my @values = split m/,/, $value;
#            foreach (@values)
#            {
#                next if $_ eq '';
#                if (! exists $self->{$field.'History'}->{$_})
#                {
#                    $self->{$field.'History'}->{ucfirst $_} = 1;
#                    $added = 1;
#                }
#            }
#        }
#        else
#        {
#            if (($value ne '')
#             && (! exists $self->{$field.'History'}->{$value}))
#            {
#                $self->{$field.'History'}->{ucfirst $value} = 1;
#                $added = 1;
#            }
#        }
#        return $added;
#    }
#
#    sub getHistory
#    {
#        my ($self, $field) = @_;
#
#        return $self->getAudioHistory if $field eq 'audio';
#        use locale;
#        my @result = ('', sort keys %{$self->{$field.'History'}});
#        return \@result;
#    }
#
#    sub getAudioHistory
#    {
#        my $self = shift;
#        my (@audios, @encodings);
#        my (%audios, %encodings);
#
#        use locale;
#        
#        foreach (sort keys %{$self->{audioHistory}})
#        {
#            my @track = split ';';
#            $audios{$track[0]} = 1 if ($track[0]);
#            $encodings{$track[1]} = 1 if ($track[1]);
#        }
#
#        @audios = ('', sort keys %audios);
#        @encodings = ('', sort keys %encodings);
#        
#        return (\@audios, \@encodings);
#    }
    
    sub changeOrder
    {
        my ($self, $field) = @_;
        
        $field = 'title' if !$field;

        $self->{currentSortOrder} = 0 if ($field ne $self->{currentSortField});
        $self->{currentSortField} = $field;
        $self->{currentSortOrder} = 1 - $self->{currentSortOrder};
        
        $self->{options}->sortOrder($self->{currentSortOrder});
        $self->{options}->sortField($self->{currentSortField});
        
        $self->reloadList($self->{parent}, 1);
    }
    
    sub resetSortField
    {
        my $self = shift;
        $self->{currentSortField} = 'title';
    }
    
    sub restoreSort
    {
        my $self = shift;

        $self->{options}->sortOrder(1) if ! $self->{options}->exists('sortOrder');
        $self->{options}->sortField('title') if ! $self->{options}->exists('sortField');
        $self->{currentSortOrder} = $self->{options}->sortOrder;
        $self->{currentSortField} = $self->{options}->sortField;
    }
    
    sub getSortOrder
    {
        my $self = shift;
        
        return ($self->{currentSortOrder}, $self->{currentSortField});        
    }

    sub compareItems
    {
        my ($self, $a, $b) = @_;
    
        use locale;
        return ($self->{parent}->transformTitle($a->{title}) cmp $self->{parent}->transformTitle($b->{title}))
            if $self->{currentSortField} eq 'title';
        return ($a->{id} <=> $b->{id})
            if $self->{currentSortField} eq 'id';
        return ($a->{$self->{currentSortField}} cmp $b->{$self->{currentSortField}});
    }
    
    sub getValue
    {
        my ($self, $idx, $field) = @_;
        
        return $self->{itemArray}[$idx]->{$field};
    }
    
    sub setValue
    {
        my ($self, $idx, $field, $value) = @_;
        
        $self->{itemArray}[$idx]->{$field} = $value;
        $self->{maxRanks}->{$self->{itemArray}[$idx]->{$self->{collectionField}}} = $value
            if ($field eq $self->{rankField})
            && ($self->{itemArray}[$idx]->{$self->{collectionField}})
            && ($value > ($self->{maxRanks}->{$self->{itemArray}[$idx]->{$self->{collectionField}}}));
        $self->{minRanks}->{$self->{itemArray}[$idx]->{$self->{collectionField}}} = $value
            if ($field eq $self->{rankField})
            && ($self->{itemArray}[$idx]->{$self->{collectionField}})
            && (($value < ($self->{minRanks}->{$self->{itemArray}[$idx]->{$self->{collectionField}}}))
             || (!exists $self->{minRanks}->{$self->{itemArray}[$idx]->{$self->{collectionField}}}));
        $self->{panel}->$field($value) if $idx == $self->{currentItem};
    }
    
    sub getItemsList
    {
        my ($self, $filter) = @_;
        
        return $self->{itemArray} if ! $filter;
        my @results = ();
        my $j;
        for ($j = 0; $j < $self->{nbItems}; $j++)
        {
            if ($self->{toBeDisplayed}->{$self->{itemArray}[$j]->{id}})
            {
                push @results, $self->{itemArray}[$j];
            }
        }
        return \@results;
    }
    
    sub reloadList
    {
        my ($self, $splash, $fullProgress, $filtering) = @_;

        #GCUtils::printStack;

        return if $self->{block};
        
        if ($splash)
        {
            $splash->initProgress if $fullProgress;
            $splash->setItemsTotal($self->{informations}->{count});
        }
        
        $self->{parent}->{itemsList}->reset if $self->{parent}->{itemsList};
        
        sub compare
        {
            return $self->compareItems($a, $b);
        }

        if ($self->{currentSortOrder})
        {
            @{$self->{itemArray}} = sort compare @{$self->{itemArray}};
        }
        else
        {
            @{$self->{itemArray}} = reverse sort compare @{$self->{itemArray}};
        }

        my @displayedArray = ();
        my $lastDisplayed = -1;
        my $hasId = 0;
        my $currentDisplayed = 0;
        my $j;
        
        for ($j = 0; $j < $self->{nbItems}; $j++)
        {
            $hasId = 0;
            if ($self->{currentId} == $self->{itemArray}[$j]->{id})
            {
                $hasId = 1;
            }

            if ($self->{toBeDisplayed}->{$self->{itemArray}[$j]->{id}})
            {
                $self->{parent}->{itemsList}->addItem($self->{itemArray}[$j]);
                
                if ($hasId)
                {
				    $self->{currentItem} = $j;
				    $currentDisplayed = $#displayedArray + 1;
                }
                push @displayedArray, $j;
                $lastDisplayed = $j;
            }
            else
            {
                if ($hasId)
                {
                    $currentDisplayed = $#displayedArray;
                    $self->{currentItem} = $lastDisplayed;
                    $self->{currentId} = $self->{itemArray}[$lastDisplayed]->{id};
                }
            }

            $splash->setProgressForItemsDisplay($j) if $splash;
        }

        $self->{selectToIdArray} = \@displayedArray;

        if (! scalar(@displayedArray))
		{
		    $self->{panel}->hide($filtering);
		}
        else
        {
            $self->{panel}->show;
        }

        if ($splash && $fullProgress)
        {
            $splash->endProgress;
        }
        
        $self->{currentId}  = $self->selectToId(0)
            if ($self->{currentId} == -1);

        if (! $self->{parent}->{initializing})
        {
            $self->{parent}->{itemsList}->done;
            $self->select($currentDisplayed, $self->{currentId}, 0);
        }

        $self->setStatus;
    }

    sub setStatus
    {
        my $self = shift;
        
        my $number = 0;
        $number = scalar @{$self->{selectToIdArray}} if $self->{selectToIdArray};
        my $status = ' ';
        $status .= $number;
        $status .= ' '.$self->{model}->getDisplayedText('Items');
        $self->{parent}->setStatus($status);
    }

    sub select
    {
		my ($self, $value, $id, $init) = @_;

		$self->{parent}->{itemsList}->select($value, $id, $init) unless  $value < 0;
    }

    sub removeCurrentItem
    {
        my $self = shift;

        my $number = $self->{currentItem};
        my $prevId = $self->{itemArray}[$number]->{id};

        my $image = $self->{itemArray}[$number]->{image};
        my $imagePrefix = $self->{parent}->{imagePrefix};
        if ($image =~ /(\/|\\)$imagePrefix[0-9]*\./)
        {
            $self->markToBeRemoved($image);
        }

        my $oldInfo = splice @{$self->{itemArray}}, $number, 1;

        $self->{nbItems}--;

        if ($oldInfo->{$self->{collectionField}} &&
           (($self->{minRanks}->{$oldInfo->{$self->{collectionField}}} == $oldInfo->{$self->{rankField}}) ||
            ($self->{maxRanks}->{$oldInfo->{$self->{collectionField}}} == $oldInfo->{$self->{rankField}})))
        {
            #Min or max rank has to be changed
            $self->findMinMaxForCollection($oldInfo->{$self->{collectionField}});
        }

        $self->{panel}->hide if ! $self->{nbItems};

        $self->{currentItem}-- if $self->{currentItem};
        
        my $id = $self->{itemArray}[$self->{currentItem}]->{id};
        $self->{currentId} = $id;

        if ($self->{parent}->{itemsList}->removeItem($number, $prevId, $oldInfo))
        {
            $self->reloadList;
        }
        else
        {
            $self->{parent}->{itemsList}->select($self->{currentItem});
        }

        $self->{hasBeenDeleted} = 1;

        $self->displayCurrent if $self->{nbItems};
    }

    sub addItem
    {
        my ($self, $info) = @_;
        $self->{panel}->show if ! $self->{nbItems};

        $self->{maxId}++;
        
        my $currentId = $self->{maxId};

        $self->{itemArray}[$self->{nbItems}]->{id} = $currentId;
        
        for my $field (@{$self->{fields}})
        {
            next if $field eq 'id';
            if ($self->{fieldsInfo}->{$field}->{hasHistory})
            {
                #$self->addHistory($field, $info->{$field});
                $self->{panel}->{$field}->addHistory($info->{$field});
            }
            $self->{itemArray}[$self->{nbItems}]->{$field} = $info->{$field};
        }

        $self->{currentId} = $self->{maxId};
        $self->{toBeDisplayed}->{$self->{currentId}} = 1;

        $self->{toBeDisplayed}->{$self->{currentId}} = 1;
        $self->{parent}->{itemsList}->addItem($self->{itemArray}[$self->{nbItems}]);

        $self->{currentItem} = $self->{nbItems};
        push @{$self->{selectToIdArray}}, $self->{nbItems};

        $self->select($self->{nbItems}, $self->{currentId}, 0);
        $self->setStatus;
        
        $self->{nbItems}++;        

        $self->{parent}->{itemsList}->showCurrent;
        
        return $currentId;
    }
    
    sub insertItem
    {
        my ($self, $info) = @_;

        $self->{maxId}++;

        $self->{itemArray}[$self->{nbItems}]->{id} = $self->{maxId};
        for my $field (@{$self->{fields}})
        {
            next if $field eq 'id';
            $self->{itemArray}[$self->{nbItems}]->{$field} = $info->{$field};
            if ($self->{fieldsInfo}->{$field}->{hasHistory})
            {
                #$self->addHistory($field, $info->{$field});
                $self->{panel}->{$field}->addHistory($info->{$field});
            }

        }
        
        $self->{nbItems}++;

        #$self->{currentId} = $self->{maxId};
        $self->{toBeDisplayed}->{$self->{maxId}} = 1;
    }

    sub selectToId
    {
		my ($self, $i) = @_;
	
		return $self->{selectToIdArray}[$i];
    }

    sub setOptions
    {
        my ($self, $options, $splash) = @_;

        print "Options are : $options\n";
        print "File is ",$options->file,"\n";
        $self->{options} = $options;

        $self->restoreSort;

        $self->load($options->file, $splash, 0);
    }

    sub markToBeRemoved
    {
        my ($self, $image) = @_;

        push @{$self->{imagesToBeRemoved}}, $image;
    }

    sub markToBeAdded
    {
        my ($self, $image) = @_;
        push @{$self->{imagesToBeAdded}}, $image;        
    }
    
    sub removeMarkedPictures
    {
        my $self = shift;
        my $image;
        foreach $image(@{$self->{imagesToBeRemoved}})
        {
            unlink $image;
        }

        $self->{imagesToBeRemoved} = ();
    }

    sub addMarkedPictures
    {
        my $self = shift;

        $self->{imagesToBeAdded} = ();
    }
    
    sub clean
    {
        my $self = shift;
        my $image;
        foreach $image(@{$self->{imagesToBeAdded}})
        {
            unlink $image;
        }
    }

    sub rename
    {
        my ($self, $old, $new) = @_;
        
        foreach (@{$self->{itemArray}})
        {
            $_->{type} =~ s/$old,/$new,/gi;
        }
        $self->displayCurrent;
        $self->reloadList;
    }
    
    sub getMinRank
    {
        my ($self, $collection) = @_;
        
        return $self->{minRanks}->{$collection}
    }
    
    sub getMaxRank
    {
        my ($self, $collection) = @_;
        return $self->{maxRanks}->{$collection}
    }

    sub findMinMaxForCollection
    {
        my ($self, $collection) = @_;

        $self->{minRanks}->{$collection} = 1001;
        $self->{maxRanks}->{$collection} = -1;
        my $i;
        #We scan all the items to find the new master
        # (May be optimized)
        for ($i = 0; $i < $self->{nbItems}; $i++)
        {
            next if $self->{itemArray}[$i]->{$self->{collectionField}} ne $collection;
            my $rank = $self->{itemArray}[$i]->{$self->{rankField}};
            $self->{minRanks}->{$collection} = $rank
                if $rank < $self->{minRanks}->{$collection};
            $self->{maxRanks}->{$collection} = $rank
                if $rank > $self->{maxRanks}->{$collection};
        }
    }
    
    sub findMaxId
    {
        my $self = shift;

        $self->{maxId} = -1;
        my $i;
        for ($i = 0; $i < $self->{nbItems}; $i++)
        {
            $self->{maxId} = $self->{itemArray}[$i]->{id}
                if $self->{itemArray}[$i]->{id} > $self->{maxId};
        }
    }
    
    sub clearList
    {
        my $self = shift;
        $self->{currentItem} = -1;
#        $self->clearHistories;
        $self->{maxId} = 0;
		$self->{itemArray} = [];
		$self->{informations} = {};
		$self->{selectToIdArray} = [];
        my %tmpMap = {};
        $self->{minRanks} = {};
        $self->{maxRanks} = {};
		$self->{currentId} = -1;
		$self->{toBeDisplayed} = \%tmpMap;
        $self->{panel}->hide if $self->{panel};
        $self->{nbItems} = 0;
        $self->{parent}->{itemsList}->clearCache if $self->{parent}->{itemsList};
        $self->reloadList if ! $self->{parent}->{initializing};# || $self->{loading});
    }

    sub load
    {
        my ($self, $file, $splash, $fullProgress, $noReload) = @_;
        $self->clean;
        my $i = 0;
        $self->{block} = 1;
        $self->clearList;
        $self->{block} = 0;

        return if (!$file);

        if (! -e $file)
		{

		    $self->{nbItems} = 0;
		    $self->{panel}->hide;
	            open DATA, ">$file" or die "Cannot create $file\n";
                binmode(DATA, ':utf8' );
                my $model = ($self->{model}) ? $self->{model}->getName : 'GCfilms';
                printf DATA '<?xml version="1.0" encoding="UTF-8"?>
<collection type="'.$model.'" items="0">
</collection>
';
	            close DATA;
		}

        if (! open DATA, "<$file")
        {
            my  $dialog = Gtk2::MessageDialog->new($self->{parent},
                       [qw/modal destroy-with-parent/],
                       'error',
                       'ok',
                       $self->{parent}->{lang}->{OpenError});
            
            $dialog->set_position('center-on-parent');
            $dialog->run();
            $dialog->destroy ;
            return;
        }

        my %tmpMap = {};
        my $gotFirstLine = 0;
        open GCS, $file;
        binmode(GCS, ':utf8');
        my $gcs = do {local $/; <GCS>};
        close GCS;
        my $xs = XML::Simple->new;
        my $collection = $xs->XMLin($gcs, KeyAttr => [],
                                          SuppressEmpty => '');
        $self->{informations}->{count} = $collection->{items};
        $splash->setItemsTotal($self->{informations}->{count}) if $splash;
        $self->initModel($collection->{type});
        
        for my $item(@{$collection->{item}})
        {
            push @{$self->{itemArray}}, $item;
            for my $field(@{$self->{fieldsHistory}})
            {
                $self->{panel}->{$field}->addHistory($item->{$field});
            }
            
            my $id = $item->{$self->{idField}};
            if ($id > $self->{maxId})
            {
                $self->{maxId} = $id;
            }
            
            if ($self->filterTest($item))
            {
                $tmpMap{$id} = 1;
            }
            else
            {
                $tmpMap{$id} = 0;
            }

            $splash->setProgressForItemsLoad($i, $self->{informations}->{count}) if $splash;

            my ($collection, $rank) = ($item->{$self->{collectionField}},
                                       $item->{$self->{rankField}});

            $i++;
            
            next if ! $collection;
            
            $self->{minRanks}->{$collection} = 1001 if ! exists $self->{minRanks}->{$collection};
            $self->{minRanks}->{$collection} = $rank if ($rank < $self->{minRanks}->{$collection});
            $self->{maxRanks}->{$collection} = -1 if ! exists $self->{maxRanks}->{$collection};
            $self->{maxRanks}->{$collection} = $rank if ($rank > $self->{maxRanks}->{$collection});
        }

        close DATA;
        $self->{nbItems} = $i;
		$self->{toBeDisplayed} = \%tmpMap;
	
		if (! $i)
		{
		    $self->{panel}->hide;
		}
		
        $self->reloadList($splash, $fullProgress) unless $noReload;
    }

    sub save
    {
        my $self = shift;

        $self->updateCurrent if ($self->{currentItem} > -1);
        $self->addMarkedPictures;
        $self->removeMarkedPictures;

        if (!open DATA, ">".$self->{options}->file)
        {
            my  $dialog = Gtk2::MessageDialog->new($self->{parent},
                [qw/modal destroy-with-parent/],
                'error',
                'ok',
                $self->{parent}->{lang}->{SaveError});

            $dialog->set_position('center-on-parent');
            $dialog->run();
            $dialog->destroy ;
            return 0;
        }
        
        binmode(DATA, ':utf8' );

#        my $xs = XML::Simple->new;
#        my $collection = {
#            type => $self->{model}->getName,
#            items => $self->{nbItems},
#            item => $self->{itemArray}
#        };
#        my $xml = $xs->XMLout($collection,
#                              RootName => 'collection',
#                              XMLDecl => '<?xml version="1.0" encoding="UTF-8"?>',
#                              NoAttr => 1,
#                              ValueAttr => {collection => 'type'}
#                             );
#
#        printf DATA $xml;
#        
#        close DATA;
#
#        return $1;

        printf DATA '<?xml version="1.0" encoding="UTF-8"?>
<collection type="%s" items="%d">
',
                    $self->{model}->getName,
                    $self->{nbItems};

        my $line;
        my $i;
        for ($i = 0; $i < $self->{nbItems}; $i++)
        {
            $line = " <item>\n";
            # TODO : Perform the transformation for each image value
            $self->{itemArray}[$i]->{$self->{model}->{commonFields}->{cover}} 
              = $self->{parent}->transformPicturePath($self->{model}->{commonFields}->{cover});
            $line .= "  <$_>".$self->{itemArray}[$i]->{$_}."</$_>\n" foreach (@{$self->{fields}});
            $line .= " </item>\n";

            printf DATA "$line\n";
        }
        printf DATA "</collection>\n";
        close DATA;
        
        return 1;
    }
}

1;
