package GCData;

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

        #$model = 'GCfilms' if ! $model;
        $self->{model} = $model;
        #$self->{parent}->setCurrentModel($model);

        my @fields;
        my %fieldsInfo;
        my @fieldsHistory;
        my @managedImages;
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
            elsif (($_->{type} eq 'image')
                && ($_->{imported} eq 'true'))
            {
                push @managedImages, $name;
            }
        }
        $self->{fields} = \@fields;
        $self->{fieldsInfo} = \%fieldsInfo;
        $self->{fieldsHistory} = \@fieldsHistory;
        $self->{managedImages} = \@managedImages;
        
        $self->{serieField} = $self->{model}->{preferences}->groupBy;
        $self->{rankField} = $self->{model}->{preferences}->orderBy;
        $self->{idField} = $self->{model}->{commonFields}->{id};
        $self->{titleField} = $self->{model}->{commonFields}->{title};
        $self->{borrowerField} = $self->{model}->{commonFields}->{borrower}->{name};
        $self->{lendDateField} = $self->{model}->{commonFields}->{borrower}->{date};
        $self->{coverField} = $self->{model}->{commonFields}->{cover};
        $self->{urlField} = $self->{model}->{commonFields}->{url};

        $self->restoreSort;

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

        foreach (keys %{$self->{model}->{groups}})
        {
            push @$result, {
                title => $self->{model}->getDisplayedText($self->{model}->{groups}->{$_}->{label}),
                items => $groups{$_}
            };
        }
        
        return $result;
    }
 
    sub getInitInfo
    {
        my $self = shift;
        my $info = {};
        $info->{$_} = $self->{model}->getDisplayedText($self->{fieldsInfo}->{$_}->{init})
            foreach (@{$self->{fields}});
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

        return if $self->{currentItem} == -1;
        my $oldSortValue = $self->{itemArray}[$self->{currentItem}]->{$self->{currentSortField}};

        my $idField = $self->{idField};

        my $panelId = $self->{panel}->$idField;
        my $previousId = $self->{itemArray}[$self->{currentItem}]->{$idField};
        
        if ($panelId &&
           ($panelId != $previousId))
        {
		  $self->{itemArray}[$self->{currentItem}]->{$idField} = $self->{panel}->$idField;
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
            }
            $info->{$field} = $self->{panel}->$field;
            $self->{parent}->{menubar}->checkFilter($field);
        }

        if (($previous->{$self->{serieField}})
         && (($previous->{$self->{serieField}} != $info->{$self->{serieField}})
          || ($self->{minRanks}->{$previous->{$self->{serieField}}} == $previous->{$self->{rankField}})
          || ($self->{maxRanks}->{$previous->{$self->{serieField}}} == $previous->{$self->{rankField}})))
        {
            #Min or max rank has to be changed for previous serie
            $self->findMinMaxForSerie($previous->{$self->{serieField}});
        }

        if (($info->{$self->{serieField}})
         && (($self->{minRanks}->{$info->{$self->{serieField}}} > $info->{$self->{rankField}})
          || ($self->{maxRanks}->{$info->{$self->{serieField}}} < $info->{$self->{rankField}})))
        {
            #Min or max rank has to be changed for new serie
            $self->findMinMaxForSerie($info->{$self->{serieField}});
        }
        
        $self->{minRanks}->{$info->{$self->{serieField}}} = $info->{$self->{rankField}}
            if  $info->{$self->{serieField}}
            && ($info->{$self->{rankField}} < $self->{minRanks}->{$info->{$self->{serieField}}});
        $self->{maxRanks}->{$info->{$self->{serieField}}} = $info->{$self->{rankField}}
            if  $info->{$self->{serieField}}
            && ($info->{$self->{rankField}} > $self->{maxRanks}->{$info->{$self->{serieField}}});

        # TODO Minimize the case where we reload (e.g. Not needed if it doesn't change the
        # item rank)
        if ($oldSortValue ne $self->{itemArray}[$self->{currentItem}]->{$self->{currentSortField}})
        {
            $self->reloadList;
            return 1;
        }

#        if (($oldTitle ne $self->{itemArray}[$self->{currentItem}]->{title}) &&
#            ($self->{currentSortField} eq $self->{titleField}))
#        {
#            use locale;
#            my $current = $self->{itemArray}[$self->{currentItem}];
#            my $next = 0;
#            my $previous = 0;
#            
#            $next = $self->{itemArray}[$self->{currentItem} + 1]
#                if $self->{currentItem} < ($self->{nbItems} - 1);
# 
#            $previous = $self->{itemArray}[$self->{currentItem} - 1]
#                if $self->{currentItem} > 0;
# 
#            if (
#                 (
#                    $self->{nbItems} < 4
#                 ) ||
#                 (
#                   $next && $previous &&
#                   (
#                     ($self->compareItems($current, $previous) < 0) ||
#                     ($self->compareItems($current, $next) > 0)
#                   )
#                 ) ||
#                 (
#                    $next &&
#                    ($self->compareItems($current, $next) > 0)
#                 ) ||
#                 (
#                    $previous &&
#                    ($self->compareItems($current, $previous) < 0)
#                 )
#               )
#            {
#    		    $self->reloadList;
#    		    return 1;
#            }
#        }
        if ($self->{parent}->{itemsList}->changeCurrent($previous, $info))
        {
            $self->reloadList;
            return 1;
        }
        return 0;
    }
    
    sub getTitle
    {
        my ($self, $idx) = shift;

        my $realIdx = $idx;
        $realIdx = $self->{currentItem} if $idx == undef;
        return $self->{itemArray}[$realIdx]->{$self->{titleField}};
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
        $self->{currentId} = $self->{itemArray}[$number]->{$self->{idField}};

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
        return $self->{currentItem};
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
            my $id = $self->{itemArray}[$i]->{$self->{idField}};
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
        
        $field = $self->{titleField} if !$field;

        $self->{currentSortOrder} = 0 if ($field ne $self->{currentSortField});
        $self->{currentSortField} = $field;
        $self->{currentSortOrder} = 1 - $self->{currentSortOrder};
        
        $self->{model}->{preferences}->sortOrder($self->{currentSortOrder});
        $self->{model}->{preferences}->sortField($self->{currentSortField});
        
        $self->reloadList($self->{parent}, 1);
    }
    
    sub resetSortField
    {
        my $self = shift;
        $self->{currentSortField} = $self->{titleField};
    }
    
    sub restoreSort
    {
        my $self = shift;

        my $preferences = $self->{model}->{preferences};

        $preferences->sortOrder(1) if ! $preferences->exists('sortOrder');
        $preferences->sortField($self->{titleField}) if ! $preferences->exists('sortField');
        $self->{currentSortOrder} = $preferences->sortOrder;
        $self->{currentSortField} = $preferences->sortField;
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
        
        return ($self->{parent}->transformTitle($a->{$self->{currentSortField}}) cmp $self->{parent}->transformTitle($b->{$self->{currentSortField}}))
            if $self->{currentSortField} eq $self->{titleField};
        return ($a->{$self->{currentSortField}} <=> $b->{$self->{currentSortField}})
            if ($self->{fieldsInfo}->{$self->{currentSortField}}->{type} eq 'number')
            || ($self->{currentSortField} eq $self->{idField});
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
        $self->{maxRanks}->{$self->{itemArray}[$idx]->{$self->{serieField}}} = $value
            if ($field eq $self->{rankField})
            && ($self->{itemArray}[$idx]->{$self->{serieField}})
            && ($value > ($self->{maxRanks}->{$self->{itemArray}[$idx]->{$self->{serieField}}}));
        $self->{minRanks}->{$self->{itemArray}[$idx]->{$self->{serieField}}} = $value
            if ($field eq $self->{rankField})
            && ($self->{itemArray}[$idx]->{$self->{serieField}})
            && (($value < ($self->{minRanks}->{$self->{itemArray}[$idx]->{$self->{serieField}}}))
             || (!exists $self->{minRanks}->{$self->{itemArray}[$idx]->{$self->{serieField}}}));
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
            if ($self->{toBeDisplayed}->{$self->{itemArray}[$j]->{$self->{idField}}})
            {
                push @results, $self->{itemArray}[$j];
            }
        }
        return \@results;
    }
    
    sub reloadList
    {
        my ($self, $splash, $fullProgress, $filtering) = @_;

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
            if ($self->{currentId} == $self->{itemArray}[$j]->{$self->{idField}})
            {
                $hasId = 1;
            }

            if ($self->{toBeDisplayed}->{$self->{itemArray}[$j]->{$self->{idField}}})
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
                    $self->{currentId} = $self->{itemArray}[$lastDisplayed]->{$self->{idField}};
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
            $self->{parent}->{itemsList}->setSortOrder;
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
        my $prevId = $self->{itemArray}[$number]->{$self->{idField}};

        foreach (@{$self->{managedImages}})
        {
            my $image = $self->{itemArray}[$number]->{$_};
            my $imagePrefix = $self->{parent}->{imagePrefix};
            if ($image =~ /(\/|\\)$imagePrefix[0-9]*\./)
            {
                $self->markToBeRemoved($image);
            }
        }

        my $oldInfo = splice @{$self->{itemArray}}, $number, 1;

        $self->{nbItems}--;

        if ($oldInfo->{$self->{serieField}} &&
           (($self->{minRanks}->{$oldInfo->{$self->{serieField}}} == $oldInfo->{$self->{rankField}}) ||
            ($self->{maxRanks}->{$oldInfo->{$self->{serieField}}} == $oldInfo->{$self->{rankField}})))
        {
            #Min or max rank has to be changed
            $self->findMinMaxForSerie($oldInfo->{$self->{serieField}});
        }

        $self->{panel}->hide if ! $self->{nbItems};

        $self->{currentItem}-- if $self->{currentItem};
        
        my $id = $self->{itemArray}[$self->{currentItem}]->{$self->{idField}};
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

        $self->{itemArray}[$self->{nbItems}]->{$self->{idField}} = $currentId;
        
        for my $field (@{$self->{fields}})
        {
            next if $field eq $self->{idField};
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

        $self->{itemArray}[$self->{nbItems}]->{$self->{idField}} = $self->{maxId};
        for my $field (@{$self->{fields}}) 
        {
            next if $field eq $self->{idField};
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

        $self->{options} = $options;

        if (! $self->load($options->file, $splash, 0))
        {
            $options->file('');
            return 0;
        }
        return 1;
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

    sub queryReplace
    {
        my ($self, $field, $old, $new) = @_;
        foreach (@{$self->{itemArray}})
        {
            $_->{$field} =~ s/$old/$new/gi;
        }
        $self->displayCurrent;
        $self->reloadList;
    }
    
    sub getMinRank
    {
        my ($self, $serie) = @_;
        
        return $self->{minRanks}->{$serie}
    }
    
    sub getMaxRank
    {
        my ($self, $serie) = @_;
        return $self->{maxRanks}->{$serie}
    }

    sub findMinMaxForSerie
    {
        my ($self, $serie) = @_;

        $self->{minRanks}->{$serie} = 1001;
        $self->{maxRanks}->{$serie} = -1;
        my $i;
        #We scan all the items to find the new master
        # (May be optimized)
        for ($i = 0; $i < $self->{nbItems}; $i++)
        {
            next if $self->{itemArray}[$i]->{$self->{serieField}} ne $serie;
            my $rank = $self->{itemArray}[$i]->{$self->{rankField}};
            $self->{minRanks}->{$serie} = $rank
                if $rank < $self->{minRanks}->{$serie};
            $self->{maxRanks}->{$serie} = $rank
                if $rank > $self->{maxRanks}->{$serie};
        }
    }
    
    sub setSerieFields
    {
        my ($self, $serie, $rank) = @_;
        
        $self->{serieField} = $serie;
        $self->{rankField} = $rank;
        
        #Now we have to regenerate the min and max info
        $self->{minRanks} = {};
        $self->{maxRanks} = {};
        foreach (@{$self->{itemArray}})
        {
            my ($serie, $rank) = ($_->{$serie},
                                  $_->{$rank});
            next if ! $serie;
            
            $self->{minRanks}->{$serie} = 1001 if ! exists $self->{minRanks}->{$serie};
            $self->{minRanks}->{$serie} = $rank if ($rank < $self->{minRanks}->{$serie});
            $self->{maxRanks}->{$serie} = -1 if ! exists $self->{maxRanks}->{$serie};
            $self->{maxRanks}->{$serie} = $rank if ($rank > $self->{maxRanks}->{$serie});
        }
    }

    sub findMaxId
    {
        my $self = shift;

        $self->{maxId} = -1;
        my $i;
        for ($i = 0; $i < $self->{nbItems}; $i++)
        {
            $self->{maxId} = $self->{itemArray}[$i]->{$self->{idField}}
                if $self->{itemArray}[$i]->{$self->{idField}} > $self->{maxId};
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
        $self->reloadList if ! $self->{parent}->{initializing};
    }

    sub load
    {
        my ($self, $file, $splash, $fullProgress, $noReload) = @_;
        $self->clean;
        my $i = 0;

        if (!$file)
        {
            #$self->initModel;
            $self->{parent}->setCurrentModel;
            return 0;
        }

        if (! -e $file)
		{
            $self->{nbItems} = 0;
            $self->{panel}->hide if $self->{panel};
            if (!open DATA, ">$file")
            {
                #die "Cannot create $file\n";
                print "Cannot create $file\n";
                $self->{parent}->setCurrentModel;
                return 0;
            }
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
            return 0;
        }

        my %tmpMap = {};
        my $gotFirstLine = 0;
        open GCS, $file;
        binmode(GCS, ':utf8');
        my $gcs = do {local $/; <GCS>};
        close GCS;
        my $collection;
        eval
        {
            my $xs = XML::Simple->new;
            $collection = $xs->XMLin($gcs, KeyAttr => [],
                                     SuppressEmpty => '',
                                     ForceArray => ['item'],
                                     SuppressEmpty => '');
        };
        if ($@)
        {
            print "Fatal error while reading $file: $@\n";
            return 0;
        }

        $self->{block} = 1;
        $self->clearList;
        $self->{block} = 0;

        $self->{informations}->{count} = $collection->{items};
        $splash->setItemsTotal($self->{informations}->{count}) if $splash;
        #$self->initModel($collection->{type});
        $self->{parent}->setCurrentModel($collection->{type});
        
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

            my ($serie, $rank) = ($item->{$self->{serieField}},
                                  $item->{$self->{rankField}});

            $i++;
            
            next if ! $serie;
            
            $self->{minRanks}->{$serie} = 1001 if ! exists $self->{minRanks}->{$serie};
            $self->{minRanks}->{$serie} = $rank if ($rank < $self->{minRanks}->{$serie});
            $self->{maxRanks}->{$serie} = -1 if ! exists $self->{maxRanks}->{$serie};
            $self->{maxRanks}->{$serie} = $rank if ($rank > $self->{maxRanks}->{$serie});
        }

        close DATA;
        $self->{nbItems} = $i;
		$self->{toBeDisplayed} = \%tmpMap;
	
		if (! $i)
		{
		    $self->{panel}->hide;
		}
		
        $self->{parent}->{menubar}->refreshFilters;
		
        $self->reloadList($splash, $fullProgress) unless $noReload;
        
        return 1;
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
            #Perform the transformation for each image value
            #my $pic;
            foreach my $pic(@{$self->{managedImages}})
            {
                $self->{itemArray}[$i]->{$pic} 
                    = $self->{parent}->transformPicturePath($self->{itemArray}[$i]->{$pic})
            }
            foreach (@{$self->{fields}})
            {
                (my $value = $self->{itemArray}[$i]->{$_}) =~ s/&/&amp;/gm;
                $line .= "  <$_>".$value."</$_>\n";
            }
            $line .= " </item>\n";

            printf DATA "$line\n";
        }
        printf DATA "</collection>\n";
        close DATA;
        
        return 1;
    }
}

1;
