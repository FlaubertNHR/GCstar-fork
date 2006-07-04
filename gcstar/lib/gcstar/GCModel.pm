package GCModel;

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
use GCPlugins;

{
    package GCModelLoader;

    use XML::Simple;

    sub load
    {
        my ($self, $file) = @_;
        open XML, $file;
        $self->{xmlString} = do {local $/; <XML>};
        $self->loadFromString;
        close XML;
    }

    sub loadFromString
    {
        my $self = shift;
        my $xs = XML::Simple->new;
        $self->{collection} = $xs->XMLin($self->{xmlString},
                                         ForceArray => ['item', 'values', 'filter', 'panel', 'group'],
                                         KeyAttr => {'group' => '',
                                                     'values' => 'id'
                                                    }
                                        );
        $self->{groups} = $self->{collection}->{groups}->{group};
        $self->{fields} = $self->{collection}->{fields}->{field};
        #$self->{filters} = $self->{collection}->{filters}->{filter};
        $self->initFilters;
        $self->{options} = $self->{collection}->{options};
        $self->{commonFields} = $self->{collection}->{options}->{fields};
        $self->{resultsFields} = $self->{collection}->{options}->{fields}->{results}->{field};
        $self->{defaultImage} = $ENV{GCS_SHARE_DIR}.'/logos/'.$self->{options}->{defaults}->{image};
        $self->{random} = $self->{collection}->{random}->{filter};
        if (exists $self->{collection}->{lang})
        {
            my $lang = $self->{collection}->{lang};
            my %tmpLang;
            eval "use GCLang::".$self->{parent}->{options}->lang."::GCModels::$lang\n";
            eval "%tmpLang = %GCLang::".$self->{parent}->{options}->lang."::GCModels::".$lang."::lang";
            $self->{lang} = \%tmpLang;
        }
        $self->loadPreferences;
        #$self->checkMaster;
        $self->checkLending;
        $self->initFields;
        $self->setDefaults;
        $self->initPanels;
    }
    
    sub toString
    {
        my ($self, $root) = @_;
        use Storable qw(dclone);
        my $xs = XML::Simple->new;
        #First we clone our collection to do remove everything that have been auto-generated
        my $collection = dclone $self->{collection};
        delete $collection->{panels};
        if ($self->{hasLending})
        {
            my @fields = @{$collection->{fields}->{field}};
            for (my $i = 0; $i <= $#fields; $i++)
            {
                delete $collection->{fields}->{field}->[$i]
                    if $fields[$i]->{group} eq 'lending';
            }
            delete $collection->{groups}->{group}->[(scalar @{$collection->{groups}->{group}}) - 1];
        }
        my $xmlData = $xs->XMLout($collection,
                                  RootName => $root,
                                  KeyAttr => {'group' => '',
                                              'values' => 'id'
                                             });
    }
    
    sub loadPreferences
    {
        my $self = shift;
        $self->{configFile} = $ENV{GCS_CONFIG_HOME}.'/'.$self->getName.'.conf';
        $self->{preferences} = new GCOptionLoader($self->{configFile}, 0);
    }

    sub setDefaults
    {
        my $self = shift;
        
        $self->{model}->{options}->{defaults}->{mastertype} = 'generated'
            if ! exists $self->{model}->{options}->{defaults}->{mastertype};
        $self->{model}->{options}->{defaults}->{orderby} = $self->{commonFields}->{title}
            if ! exists $self->{model}->{options}->{defaults}->{orderby};
            
        $self->{preferences}->groupBy($self->{options}->{defaults}->{groupby})
            if ! $self->{preferences}->exists('groupBy');
        $self->{preferences}->masterType($self->{options}->{defaults}->{mastertype})
            if ! $self->{preferences}->exists('masterType');
        $self->{preferences}->orderBy($self->{options}->{defaults}->{orderby})
            if ! $self->{preferences}->exists('orderBy');
    }

    sub initFields
    {
        my $self = shift;
        
        my @fieldsNames;
        my %fieldsInfo;
        my @fieldsHistory;
        my @fieldsNotNull;
        my @managedImages;
        my $name;
        foreach (@{$self->{fields}})
        {
            $name = $_->{value};
            push @fieldsNames, $name;
            $fieldsInfo{$name} = $_;
            $fieldsInfo{$name}->{displayed} = $self->getDisplayedText($fieldsInfo{$name}->{label});
            if (($_->{type} =~ /history/)
            || (($_->{type} =~ /list/) && ($_->{history} ne 'false')))
            {
                push @fieldsHistory, $name;
                $fieldsInfo{$name}->{hasHistory} = 1;
            }
            elsif (($_->{type} eq 'image')
                && ($_->{imported} eq 'true'))
            {
                push @managedImages, $name;
            }
            push @fieldsNotNull, $name
                if $_->{notnull} eq 'true';
        }
        $self->{fieldsNames} = \@fieldsNames;
        $self->{fieldsInfo} = \%fieldsInfo;
        $self->{fieldsHistory} = \@fieldsHistory;
        $self->{fieldsNotNull} = \@fieldsNotNull;
        $self->{managedImages} = \@managedImages;
    }

    sub initFilters
    {
        my $self = shift;
        
        for my $group (@{$self->{collection}->{filters}->{group}})
        {
            foreach (@{$group->{filter}})
            {
                push @{$self->{filters}}, $_;
            }
        }
        $self->{filtersGroup} = $self->{collection}->{filters}->{group};
    }

    sub checkLending
    {
        my $self = shift;
        $self->{hasLending} = 0;
        return if ! $self->{collection}->{fields}->{lending} eq 'true';
        $self->{hasLending} = 1;        

        # Add group
        push @{$self->{groups}}, {
                                id => 'lending',
                                label => 'PanelLending'
                              };
        
        # Add lending fields
        push @{$self->{fields}}, (
            {
                value => 'borrower',
                type => 'options',
                label => 'PanelBorrower',
                init => 'none',
                group => 'lending',
                imported => 'false'
            },
            {
                value => 'lendDate',
                type => 'date',
                label => 'PanelLendDate',
                init => '',
                group => 'lending',
                imported => 'false'
            },
            {
                value => 'borrowings',
                type => 'triple list',
                label => 'PanelHistory',
                label1 => 'PanelBorrower',
                label2 => 'PanelLendDate',
                label3 => 'PanelReturnDate',
                init => '',
                group => 'lending',
                imported => 'false'
            },
        );
        
        # Set fields names
        $self->{commonFields}->{borrower} = {
                                                name => 'borrower',
                                                date => 'lendDate',
                                                history => 'borrowings'
                                            };
    }

    sub initPanels
    {
        my $self = shift;
        $self->createDefaultPanel if !$self->{collection}->{panels}->{panel};
        my @panels = @{$self->{collection}->{panels}->{panel}};
        $self->{panelsNames} = [];
        $self->{panels} = {};
        foreach (@panels)
        {
            push @{$self->{panelsNames}}, $_->{name};
            $self->{panels}->{$_->{name}} = $_;
        }
    }

    sub createDefaultPanel
    {
        my $self = shift;
        my $panel;
        $panel->{name} = 'form';
        $panel->{label} = 'PanelForm';
        $panel->{editable} = 'true';
        my @items;
        my $header = {type => 'line',
                    item => [
                                {
                                    type => 'value',
                                    for => $self->{commonFields}->{id},
                                    width => '5'
                                },
                                {
                                    type => 'value',
                                    for => $self->{commonFields}->{title},
                                    expand => 'true'
                                },
                                {
                                    type => 'special',
                                    for => 'searchButton',
                                }
                            ]
                   };
        push @items, $header;
        
        my $fields = $self->getDisplayedInfo;
        my $notebook = {type => 'notebook', expand => 'true'};
        
        foreach (@{$fields})
        {
            my $tab = {type => 'tab', value => 'bla', title => $_->{title} };
            $tab->{item} = [{type => 'table', cols => '2'}];
            my $row = 0;
            foreach my $item (@{$_->{items}})
            {
                next if ($item->{id} eq $self->{commonFields}->{id})
                     || ($item->{id} eq $self->{commonFields}->{title})
                     || ($item->{id} eq $self->{commonFields}->{url});
                my $label = {type => 'label', for => $item->{id},
                             row => $row, col => '0'};
                my $value = {type => 'value', for => $item->{id},
                             row => $row, col => '1', expand => 'true'};
                push @{$tab->{item}->[0]->{item}}, $label;
                push @{$tab->{item}->[0]->{item}}, $value;
                $row++;
            }
            $tab->{item}->[0]->{rows} = $row;
            push @{$notebook->{item}}, $tab;
        }
        
        push @items, $notebook;
        
        my $footer = {type => 'line',
                    item => [
                                {
                                    type => 'value',
                                    for => $self->{commonFields}->{url},
                                    expand => 'true'
                                },
                                {
                                    type => 'special',
                                    for => 'deleteButton',
                                    expand => 'true'
                                }
                            ]
                   };
        push @items, $footer;

        $panel->{item} = \@items;
        $self->{collection}->{panels}->{panel}->[0] = $panel;        
    }

    sub getGroups
    {
        my $self = shift;
        
        if (!$self->{groupsHash})
        {
            $self->{groupsHash} = {};
            foreach (@{$self->{groups}})
            {
                $self->{groupsHash}->{$_->{id}} = {
                                                      'id' => $_->{id},
                                                      'label' => $_->{label}
                                                  };
            }
        }
        return $self->{groupsHash};
    }

    sub getDefaultPanel
    {
        my $self = shift;
        
        return $self->{panels}->{$self->{panelsNames}->[0]};
    }

    sub getName
    {
        my $self = shift;
        return $self->{collection}->{name};
    }

    sub getDescription
    {
        my $self = shift;
        my $description = $self->getDisplayedText('Description');
        return $description eq 'Description' ? $self->getName : $description;
    }

    sub getDisplayedText
    {
        my ($self, $id) = @_;

        return $self->{lang}->{$id} if exists $self->{lang}->{$id};
        return $self->{parent}->{lang}->{$id} if exists $self->{parent}->{lang}->{$id};
        return $id;
    }

    sub getDisplayedValue
    {
        my ($self, $values, $value) = @_;
        
        foreach (@{$self->{collection}->{options}->{'values'}->{$values}->{value}})
        {
            return $self->getDisplayedText($_->{displayed}) if $_->{content} eq $value;
        }
    }

    sub getValues
    {
        my ($self, $id) = @_;
        my @result;
        if ($id eq $self->{commonFields}->{borrower}->{name})
        {
            @result = (
                        {value => '', displayed => ''},
                        {value => 'none', displayed => $self->getDisplayedText('PanelNobody')}
                      );
            my @borrowers = split m/\|/, $self->{parent}->{options}->borrowers;
            foreach (@borrowers)
            {
                push @result, {value => $_, displayed => $_};
            }
            push @result, {value => 'unknown', displayed => $self->getDisplayedText('PanelUnknown')};
        }
        else
        {
            push @result, {displayed => $self->getDisplayedText($_->{displayed}), value => $_->{content}}
               foreach (@{$self->{collection}->{options}->{'values'}->{$id}->{value}});
        }
        return \@result;
    }

    sub getFieldsCopy
    {
        my $self = shift;
        my @result;
        foreach (@{$self->{fieldsNames}})
        {
            push @result, $_ if $self->{fieldsInfo}->{$_}->{group};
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
        foreach (@{$self->{fieldsNames}})
        {
            my $info = $self->{fieldsInfo}->{$_};
            my $group = $info->{group};
            push @{$groups{$group}}, {
                id => $_,
                label => $self->getDisplayedText($info->{label})
            } if $group;
            
            $i++;
        }

        foreach (@{$self->{groups}})
        {
            push @$result, {
                title => $self->getDisplayedText($_->{label}),
                items => $groups{$_->{id}}
            };
        }
        
        return $result;
    }

    sub getInitInfo
    {
        my $self = shift;
        my $info = {};
        $info->{$_} = $self->getDisplayedText($self->{fieldsInfo}->{$_}->{init})
            foreach (@{$self->{fieldsNames}});
        return $info;
    }


    sub getFilterType
    {
        my ($self, $filter) = @_;
        
        if (! $self->{filterTypes})
        {
            foreach (@{$self->{filters}})
            {
                $self->{filterTypes}->{$_->{field}} = [$_->{comparison}, $_->{numeric}, $_->{preprocess}];
            }
        }
        return $self->{filterTypes}->{$filter};
    }

    sub getPluginsNames
    {
        my $self = shift;
        
        my $tmp = $GCPlugins::pluginsNameArrays{$self->getName};
        return [] if !$tmp;
        return $tmp;
    }

    sub getAllPlugins
    {
        my $self = shift;
        
        my $tmp = $GCPlugins::pluginsMap{$self->getName};
        return {} if !$tmp;
        return $tmp;
    }
    
    sub getPlugin
    {
        my ($self, $pluginName) = @_;
        
        return $GCPlugins::pluginsMap{$self->getName}->{$pluginName};
    }

    sub new
    {
        my ($proto, $parent, $file) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {parent => $parent};
        bless $self, $class;
        $self->load($file);
        $self->{isInline} = 0;
        return $self;
    }

    sub newFromInline
    {
        my ($proto, $parent, $container) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {parent => $parent};
        bless $self, $class;
        $self->{xmlString} = $container->{inlineModel};
        $self->loadFromString;
        $self->{isInline} = 1;        
        return $self;
    }
    
    sub save
    {
        my $self = shift;
        $self->{preferences}->save;
    }
}

{
    package GCModelsCache;

    use File::Basename;
    use GCUtils 'glob';
    
    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {
            parent => $parent,
            cache => {},
            modelsDirectories => [$ENV{GCS_DATA_HOME}.'/GCModels/', $ENV{GCS_LIB_DIR}.'/GCModels/'],
            modelsSuffix => '.gcm',
        };
        bless $self, $class;
        return $self;
    }
    
    sub getModel
    {
        my ($self, $name) = @_;

        if (!exists $self->{cache}->{$name})
        {
            my $dir;
            foreach $dir(@{$self->{modelsDirectories}})
            {
                my $file = $dir.$name;
                $file .= $self->{modelsSuffix}
                    if $file !~ /$self->{modelsSuffix}$/;
                next if ! -e $file;
                $self->{cache}->{$name} = GCModelLoader->new($self->{parent}, $file);
            }
        }
            
        return $self->{cache}->{$name};
    }
    
    sub getAllModels
    {
        my $self = shift;
        
        my @results;
        my $file;
        my $dir;
        foreach $dir(@{$self->{modelsDirectories}})
        {
            foreach $file(glob $dir.'*'.$self->{modelsSuffix})
            {
                push @results, $self->getModel(basename($file));
            }
        }
        return \@results;
    }
}

use Gtk2;
 
{
    package GCModelsDialog;

    use base "Gtk2::Dialog";

    sub show
    {
        my $self = shift;
        $self->SUPER::show();
        $self->show_all;
        
        my $result = 0;
        my $response = $self->run;
        $self->{model} = undef;
        if ($response eq 'ok')
        {
            $result = 1;
            my $idx = ($self->{modelsList}->get_selected_indices)[0];
            $self->{model} = $self->{currentModelsList}->[$idx];
        }
        $self->hide;
        return $result;
    }

    sub new
    {
        my ($proto, $parent, $list) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent->{lang}->{ModelsSelect},
                  $parent,
                  [qw/modal destroy-with-parent/],
                  @GCDialogs::okCancelButtons
                  );
        
        bless ($self, $class);
        
        $self->{parent} = $parent;

        $self->{modelsList} = new Gtk2::SimpleList($parent->{lang}->{ModelsList} => "text");
        $self->{modelsList}->signal_connect(row_activated => sub {
            $self->response('ok');
        });

        my $scrollPanelList = new Gtk2::ScrolledWindow;
        $scrollPanelList->set_border_width(5);
        $scrollPanelList->set_policy('never', 'automatic');
        $scrollPanelList->set_shadow_type('etched-in');
        $scrollPanelList->add($self->{modelsList});

        $self->vbox->pack_start($scrollPanelList, 1, 1, 10);
        
        $self->setModelsList($list);
        $self->set_default_size(300,350);
        
        return $self;
    }

    sub model
    {
        my $self = shift;
    
        return $self->{model};
    }

    sub setModelsList
    {
        my ($self, $list) = @_;

        $self->{currentModelsList} = $list;

        my @newData;
        foreach (@$list)
        {
            push @newData, [$_->getDescription];
        }
        @{$self->{modelsList}->{data}} = @newData;
    }
}


1;