package GCPanel;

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
use utf8;
use Gtk2;
use GCBorrowings;
use GCGraphicComponents;

use strict;

{
    package GCItemPanel;
    use base "Gtk2::Frame";
    
    sub new
    {
        my ($proto, $parent, $options) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        bless ($self, $class);

        $self->{disableBorrowerChange} = 0;
        $self->{autoUpdate} = 1;
        $self->{previouslyHidden} = 0;

        $self->{expanders} = [];
        $self->{formatted} = [];

        $self->{parent} = $parent;
        $self->{lang} = $parent->{lang};
        $self->{options} = $options;
        $self->set_shadow_type('none');
        
        $self->{infoBox} = new Gtk2::VBox(1,0);
        $self->{viewAllBox} = new Gtk2::EventBox;
        $self->{viewAllVBox} = new Gtk2::VBox(0,0);
        $self->{viewAll} = new Gtk2::HBox(0,0);
        $self->{viewAllButton} = new Gtk2::Button->new_from_stock('gtk-refresh');
        $self->{viewAll}->pack_start($self->{viewAllButton},1,0,50);
        $self->{viewAllVBox}->pack_start($self->{viewAll},0,0,0);
        $self->{viewAllBox}->add($self->{viewAllVBox});
        $self->{viewAllButton}->signal_connect('clicked' => sub {
            $self->{parent}->allItems;
        });

        $self->{margin} = 12;
        $self->{halfMargin} = $self->{margin} / 2;
        $self->{quarterMargin} = $self->{margin} / 4;

        return $self;
    }
    
    sub createContent
    {
        my ($self, $data) = @_;

        return if $self->{model}
              && ($self->{model}->getName eq $data->{model}->getName);

        if ($self->{model})
        {
            my @children = $self->{mainBox}->get_children;
            $self->{mainBox}->remove($_) foreach (@children);
            foreach (@{$self->{toDestroy}})
            {
                $_->destroy if $_;
            }
        }

        $self->{model} = $data->{model};
        $self->{toDestroy} = [];
        foreach (@{$data->{fields}})
        {
            $self->{$_} = $self->createItem($data->{fieldsInfo}->{$_});
            push @{$self->{toDestroy}}, $self->{$_};
            $self->{$_.'Label'} = $self->createLabel($data->{fieldsInfo}->{$_}, $self->{withSeparator});
            push @{$self->{toDestroy}}, $self->{$_.'Label'};
        }
        $self->createSpecial;
        $self->createAllLayout($self->{options});

        $self->show_all;
    }
    
    sub initShow
    {
        my ($self, $show, $hasToShow) = @_;
       
        $self->{show} = $show;
       
        if ($hasToShow)
        {
            $self->show_all;
            $self->{infoBox}->hide;
            return 1;
        }
        else
        {
            $self->hide(0);
            $self->{previouslyHidden} = 1;
            return 0;
        }
    }
    
    sub show
    {
        my $self = shift;
        $self->{mainBox}->show;
        $self->{infoBox}->hide;
        $self->setShowOption($self->{show}, 1) if $self->{previouslyHidden};
        $self->{previouslyHidden} = 0;
    }
    
    sub hide
    {
        my ($self, $filtering) = @_;
        
        $self->{infoBox}->show_all;
        if ($filtering)
        {
            $self->{warning}->set_markup('<b>'.$self->{lang}->{AllItemsFiltered}.'</b>');
        }
        else
        {
            $self->{warning}->set_markup($self->{lang}->{Warning}) if !$filtering;
            $self->{viewAllBox}->hide;
        }
        $self->{mainBox}->hide;
    }
    
    sub showMe
    {
        my $self = shift;
        my $parent = $self->parent;
        while ($parent)
        {
           last if ($parent->isa('Gtk2::Window'));
           $parent = $parent->parent;
        }
        $parent->present if $parent;
    }
    
    sub getAsHash
    {
        my $self = shift;
        my $hash = {};
        $hash->{$_} = $self->$_ foreach(@{$self->{parent}->{items}->{fields}});
        return $hash;
    }
    
    sub getValue
    {
        my ($self, $field) = @_;
        
        return $self->$field;
    }
    
    sub disableBorrowerChange
    {
        my $self = shift;
        $self->{disableBorrowerChange} = 1;
    }
    
    sub disableAutoUpdate
    {
        my $self = shift;
        $self->{autoUpdate} = 0;
    }

    sub dataChanged
    {
        my $self = shift;
        
        foreach (@{$self->{expanders}})
        {
            $self->setExpanderLabel($_, 1);
        }
        foreach (@{$self->{formatted}})
        {
            $self->setFormattedLabel($_, 1);
        }
    }

    sub createLabel
    {
        my ($self, $info, $withSeparator) = @_;

        my $label = $self->{model}->getDisplayedText($info->{label});
        $label .= $self->{parent}->{lang}->{Separator} if $withSeparator;
        my $widget = new Gtk2::Label($label);
        $widget->set_alignment(0,0.5);
        return $widget;
    }
    
    sub formatLabel
    {
        my ($self, $format) = @_;

        (my $label = $format) =~ s/%(.*?)%/$self->{$1}->getValue(1)/eg;
        $label =~ s/@(.*?)@/$self->{model}->getDisplayedText($1)/eg;
        return $label;
    }
    
    sub setExpanderLabel
    {
        my ($self, $expander, $init) = @_;

        if ($expander->{collapsedTemplate}
        && ($expander->get_expanded xor $init))
        {
            $expander->set_label($expander->{originalLabel}.$self->{parent}->{lang}->{Separator}.
                                 $self->formatLabel($expander->{collapsedTemplate}));
        }
        else
        {
            $expander->set_label($expander->{originalLabel});
        }
    }
    
    sub setFormattedLabel
    {
        my ($self, $label, $init) = @_;

        my $name = $label->{name};
        $self->$name($self->formatLabel($label->{format}));
    }

    sub addToContainer
    {
        my ($self, $container, $widget, $info) = @_;
        
        if ($container->isa('Gtk2::Notebook'))
        {
            $container->append_page($widget,
                                    $self->{model}->getDisplayedText($info->{title}));
        }
        elsif ($container->isa('Gtk2::Table'))
        {
            my $left = $info->{col};
            my $right = $left + ($info->{colspan} ? $info->{colspan} : 1);
            my $top = $info->{row};
            my $bottom = $top + ($info->{rowspan} ? $info->{rowspan} : 1);
            my $fill = [];
            push @$fill, 'fill' if ! ($info->{expand} eq 'false');
            push @$fill, 'expand' if ($info->{expand} eq 'true');
            $container->attach($widget,
                               $left, $right, $top, $bottom,
                               $fill, $fill,
                               0, 0);            
        }
        else
        {
            my $expand = ($info->{expand} eq 'true') ? 1 : 0;
            if ($container->isa('Gtk2::VBox'))
            {
                my $margin = $self->{halfMargin};
                $margin = 0 if $info->{nomargin} eq 'true';
                if ($info->{place} eq 'end')
                {
                    $container->pack_end($widget, $expand, $expand, $margin);
                }
                else
                {
                    $container->pack_start($widget, $expand, $expand, $margin);
                }
            }
            else
            {
                if ($container->get_children)
                {
                    my $marginBox = new Gtk2::HBox(0,0);
                    $container->pack_start($marginBox, 0, 0, $self->{halfMargin});
                }
                $container->pack_start($widget, $expand, $expand, 0);
            }
        }
    }
    
    sub setWidgetStyle
    {
        my ($self, $widget, $name, $style) = @_;
    }
    
    sub createLayout
    {
        my ($self, $xml, $container, $parent, $noTab) = @_;
        foreach (@{$xml->{item}})
        {
            my $widget;
            my $box;
            my $isContainer = 0;
            if ($_->{type} eq 'formatted')
            {
                my $info = {};
                $info->{type} = 'fixed text';
                $info->{value} = $_->{name};
                $widget = $self->createItem($info);
                $widget->{format} = $_->{value};
                $widget->{name} = $_->{name};
                $self->{$_->{name}} = $widget;
                push @{$self->{formatted}}, $widget;
                $_->{for} = $widget->{name};
            }
            elsif ($_->{type} eq 'value')
            {
                $widget = $self->{$_->{for}};
                $widget->setWidth($_->{width}) if $_->{width};
                $widget->setHeight($_->{height}) if $_->{height};
            }
            elsif ($_->{type} eq 'label')
            {
                $widget = $self->{$_->{for}.'Label'};
            }
            elsif ($_->{type} eq 'special')
            {
                $widget = $self->{$_->{for}};
                $widget->{param} = $_->{param};
            }
            elsif ($_->{type} eq 'line')
            {
                $widget = new Gtk2::HBox(0,0);
                #$widget->set_border_width($self->{halfMargin});
                $box = $widget;
                $isContainer = 1;
            }
            elsif ($_->{type} eq 'box')
            {
                $widget = new Gtk2::VBox(0,0);
                #$widget->set_border_width($self->{halfMargin});
                $box = $widget;
                if ($_->{width})
                {
                    $widget = new Gtk2::EventBox;
                    $widget->add($box);
                    $widget->set_size_request($_->{width}, -1);
                }
                $isContainer = 1;
            }
            elsif ($_->{type} eq 'notebook')
            {
                if ($noTab)
                {
                    $widget = new Gtk2::VBox(0,0);
                }
                else
                {
                    $widget = new Gtk2::Notebook;
                }
                #$widget->set_border_width($self->{margin});
                $box = $widget;
                $isContainer = 1;
            }
            elsif ($_->{type} eq 'tab')
            {
                $widget = new Gtk2::VBox(0,0);
                if ($noTab)
                {
                    my $label = new Gtk2::Label;
                    $label->set_markup('<b>'.$self->{model}->getDisplayedText($_->{title}).'</b>');
                    $label->set_alignment(0,0);
                    $widget->pack_start($label, 0, 0, 0);
                    $widget->set_border_width(0);
                    $box = new Gtk2::VBox(0,0);
                    $box->set_border_width($self->{margin});
                    $widget->pack_start($box, 1, 1, 0);
                }
                else
                {
                    $widget->set_border_width($self->{margin});
                    $box = $widget;
                }
                $isContainer = 1;
            }
            elsif ($_->{type} eq 'table')
            {
                $widget = new Gtk2::Table($_->{rows},$_->{cols});
                #$widget->set_border_width($self->{margin});
                $widget->set_col_spacings($self->{colSpacing});
                $widget->set_row_spacings($self->{rowSpacing});
                $box = $widget;
                $isContainer = 1;
            }
            elsif ($_->{type} eq 'frame')
            {
                $widget = new Gtk2::Frame;
                $widget->set_shadow_type('none');
                $widget->set_label_align(0,0);
                my $label = new Gtk2::Label;
                $label->set_markup('<b>'.$self->{model}->getDisplayedText($_->{title}).'</b>');
                $widget->set_label_widget($label);
                $widget->set_border_width(0);
                my $inBox = new Gtk2::HBox(0,0);
                my $marginBox = new Gtk2::VBox(0,0);
                $box = new Gtk2::Table($_->{rows},$_->{cols});
                $box->set_border_width($self->{halfMargin});
                $box->set_col_spacings($self->{margin});
                $box->set_row_spacings($self->{halfMargin});
                $inBox->pack_start($marginBox,0,0,$self->{margin});
                $inBox->pack_start($box,1,1,0);
                $widget->add($inBox);
                $isContainer = 1;
            }
            elsif ($_->{type} eq 'expander')
            {
                $widget = new Gtk2::Expander($self->{model}->getDisplayedText($_->{title}));
                $widget->{originalLabel} = $self->{model}->getDisplayedText($_->{title});
                $widget->{collapsedTemplate} = $_->{collapsed};
                $self->setExpanderLabel($widget, 1);
                $widget->signal_connect('activate' => sub {
                    $self->setExpanderLabel($widget, 0);
                });
                push @{$self->{expanders}}, $widget;
                $box = new Gtk2::VBox(0,0);
                $box->set_border_width($self->{halfMargin});
                $widget->add($box);
                $isContainer = 1;
            }
            
            if (exists $_->{border})
            {
                $widget->set_border_width($_->{border});
            }
            
            if ($isContainer)
            {
                $self->createLayout($_, $box, $widget, $noTab);
            }
            push @{$self->{toDestroy}}, $widget;
            $widget->{realParent} = $parent if $parent;
            $self->setWidgetStyle($widget, $_->{for}, $_->{style}) if $_->{style};
            $self->addToContainer($container, $widget, $_) if $widget;
        }
    }
}

{
    package GCReadOnlyPanel;
    use base 'GCItemPanel';

    use File::Basename;
    use Text::Wrap;

    sub new
    {
        my ($proto, $parent, $options) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent, $options);

        bless ($self, $class);

        $self->{withSeparator} = 0;
        $self->{colSpacing} = $self->{quarterMargin};
        $self->{rowSpacing} = $self->{quarterMargin};
        $self->{styles} = {};

        my $bgColor;
        my $boxColor;
        my $fieldColor;
        my $titleColor;
        my $labelColor;
        my $titleTextColor;
        my $labelTextColor;
        my $fieldTextColor;
        my $boxTextColor;
        my $inactiveTextColor;
        
        $options->order(3) if (! -d $ENV{GCS_SHARE_DIR}.'/panel/');
        
        if ($options->order == 3)
        {
            #Classic layout
            $bgColor = new Gtk2::Gdk::Color(65535,65535,65535);
            $self->{labelBg} = new Gtk2::Gdk::Color(60000,60000,60000);
            $self->{fieldBg} = new Gtk2::Gdk::Color(45000,45000,45000);
            $self->{headerBg} = new Gtk2::Gdk::Color(65535,65535,65535);
            $self->{boxBg} = new Gtk2::Gdk::Color(60000,60000,60000);
            $labelColor = new Gtk2::Gdk::Color(0,0,0);
            $titleTextColor = '#000000';
            $labelTextColor = '#000000';
            $fieldTextColor = '#ffffff';
            $boxTextColor = '#000000';
            $inactiveTextColor = '#444444';
        }
        else
        {
            #Web site layout
            $bgColor = new Gtk2::Gdk::Color(65535,65535,65535);
            $self->{labelBg} = new Gtk2::Gdk::Color(61166,61166,61166);
            $self->{fieldBg} = new Gtk2::Gdk::Color(30583,34952,39321);
            $self->{headerBg} = new Gtk2::Gdk::Color(65535,55255,0);
            $self->{boxBg} = new Gtk2::Gdk::Color(61166,61166,61166);
            $labelColor = new Gtk2::Gdk::Color(7196,34438,61166);
            $titleTextColor = '#ffffff';
            $labelTextColor = '#1c86ee';
            $fieldTextColor = '#ffffff';
            $boxTextColor = '#000000';
            $inactiveTextColor = '#444444';            
        }

        $self->{invisibleBg} = $bgColor;
        $self->{subheaderBg} = $self->{headerBg};

        $self->{styles}->{field} = "foreground='".$fieldTextColor."'";
        $self->{styles}->{label} = "weight='bold' foreground='".$labelTextColor."'";
        $self->{styles}->{header} = "size='xx-large' weight='bold' foreground='".$labelTextColor."'";
        $self->{styles}->{subheader} = "size='x-large' weight='bold' foreground='".$labelTextColor."'";
        $self->{styles}->{box} = "weight='bold' foreground='".$boxTextColor."'";

        $self->{mainBox} = new Gtk2::VBox(0, 0);
        my $hboxMargins = new Gtk2::HBox(0,0);
        $hboxMargins->pack_start($self->{mainBox}, 1, 1, 50);
        $self->{bgBox} = new Gtk2::EventBox;
        $self->{bgBox}->modify_bg('normal', $bgColor);
        $self->{bgBox}->add($hboxMargins);

        my $realMain = new Gtk2::VBox(0,0);
        $realMain->pack_start($self->{bgBox},1,1,0);

        $self->add($realMain);
        $self->show_all;

        $self->{warning} = new GCColorLabel($bgColor);

        $self->{infoBox}->pack_start($self->{warning},1,1,0);
        $self->{viewAllBox}->modify_bg('normal', $bgColor);
        $self->{infoBox}->pack_start($self->{viewAllBox},1,1,0);
        $realMain->pack_start($self->{infoBox},1,1,0);


        return $self;

        #Item is made of:
        # [Automatic creation?, X, Y, Background color, span style, Table Name, Height, Pre Process?]
        # If (Pre Process == 1), there must be a method prepare_<fieldName>
        $self->{items} = {
            'title' => [0,1,0,$titleColor,"size='xx-large' weight='bold' foreground='".$titleTextColor."'",'header', 0, 0],
            'orig' =>  [0,1,1,$titleColor,"size='x-large' style='italic' foreground='".$titleTextColor."'",'header', 0, 0],

            'dateLabel' => [1,0,0,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'info', 0, 0],
            'date' => [1,1,0,$fieldColor,"foreground='".$fieldTextColor."'",'info', 0, 0],
            'directorLabel' => [1,0,1,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'info', 0, 0],
            'director' => [1,1,1,$fieldColor,"foreground='".$fieldTextColor."'",'info', 0, 0],
            'timeLabel' => [1,0,2,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'info', 0, 0],
            'time' => [1,1,2,$fieldColor,"foreground='".$fieldTextColor."'",'info', 0, 0],
            'natLabel' => [1,0,3,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'info', 0, 0],
            'nat' => [1,1,3,$fieldColor,"foreground='".$fieldTextColor."'",'info', 0, 0],
            'ageLabel' => [1,0,4,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'info', 0, 0],
            'age' => [1,1,4,$fieldColor,"foreground='".$fieldTextColor."'",'info', 0, 1],
            'genreLabel' => [1,0,5,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'info', 0, 0],
            'genre' => [1,1,5,$fieldColor,"foreground='".$fieldTextColor."'",'info', 0, 1],

            'rating' => [0,0,0,0,"foreground='".$boxTextColor."'",'', 0, 1],
            'seenYes' => [0,0,0,0,"foreground='".$inactiveTextColor."'",'', 0, 0],
            'seenNo' => [0,0,0,0,"weight='bold' foreground='".$boxTextColor."'",'', 0, 0],
            'lendedYes' => [0,0,0,0,"foreground='".$inactiveTextColor."'",'', 0, 0],
            'lendedNo' => [0,0,0,0,"weight='bold' foreground='".$boxTextColor."'",'', 0, 0],
            
            'formatLabel' => [1,0,0,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'perso', 0, 0],
            'format' => [1,1,0,$fieldColor,"foreground='".$fieldTextColor."'",'perso', 0, 1],
            'placeLabel' => [1,0,1,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'perso', 0, 0],
            'place' => [1,1,1,$fieldColor,"foreground='".$fieldTextColor."'",'perso', 0, 0],
            'collectionLabel' => [1,0,2,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'perso', 0, 0],
            'collection' => [1,1,2,$fieldColor,"foreground='".$fieldTextColor."'",'perso', 0, 1],
            'audioLabel' => [1,0,3,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'perso', 0, 0],
            'audio' => [1,1,3,$fieldColor,"foreground='".$fieldTextColor."'",'perso', 0, 1],
            'subtLabel' => [1,0,4,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'perso', 0, 0],
            'subt' => [1,1,4,$fieldColor,"foreground='".$fieldTextColor."'",'perso', 0, 1],
            'videoLabel' => [1,0,5,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'perso', 0, 0],
            'video' => [1,1,5,$fieldColor,"foreground='".$fieldTextColor."'",'perso', 0, 0],

            'actorsLabel' => [1,0,0,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'details', 0, 0],
            'actors' => [1,1,0,$fieldColor,"foreground='".$fieldTextColor."'",'details', 45, 0],
            'synopsisLabel' => [1,0,1,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'details', 0, 0],
            'synopsis' => [1,1,1,$fieldColor,"foreground='".$fieldTextColor."'",'details', 80, 1],
            'commentLabel' => [1,0,2,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'details', 0, 0],
            'comment' => [1,1,2,$fieldColor,"foreground='".$fieldTextColor."'",'details', 80, 1],

            'borrowerLabel' => [1,0,0,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'lending', 0, 0],
            'borrower' => [1,1,0,$fieldColor,"foreground='".$fieldTextColor."'",'lending', 0, 0],
            'lendDateLabel' => [1,0,1,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'lending', 0, 0],
            'lendDate' => [1,1,1,$fieldColor,"foreground='".$fieldTextColor."'",'lending', 0, 0],
            'historyLabel' => [1,0,2,$boxColor,"weight='bold' foreground='".$labelTextColor."'",'lending', 0, 0],
            'historyHeader' => [0,0,0,$fieldColor,"weight='bold' foreground='".$fieldTextColor."'",'lending', 0, 0],
            'history' => [0,1,2,$fieldColor,"foreground='".$fieldTextColor."'",'lending', 0, 0],
        };

        $self->{tooltips} = $parent->{tooltips};

        $self->{vboxMain} = new Gtk2::VBox(0, 0);

        $self->{rating} = new Gtk2::Label;
        $self->{seen} = new Gtk2::Label;
        $self->{lended} = new Gtk2::Label;
        $self->{image} = new GCItemImage($options, $parent->{defaultImage},1);

        $self->{tables} = {};
        $self->{tables}->{header} = new Gtk2::Table(4,3);
        $self->{tables}->{header}->set_col_spacings(0);
        $self->{tables}->{header}->set_row_spacings(0);
        $self->{tables}->{info} = new Gtk2::Table(7,2);
        $self->{tables}->{info}->set_col_spacings(2);
        $self->{tables}->{info}->set_row_spacings(2);
        $self->{tables}->{perso} = new Gtk2::Table(7,2);
        $self->{tables}->{perso}->set_col_spacings(2);
        $self->{tables}->{perso}->set_row_spacings(2);
        $self->{tables}->{details} = new Gtk2::Table(4,2);
        $self->{tables}->{details}->set_col_spacings(2);
        $self->{tables}->{details}->set_row_spacings(5);
        $self->{tables}->{lending} = new Gtk2::Table(3,2);
        $self->{tables}->{lending}->set_col_spacings(2);
        $self->{tables}->{lending}->set_row_spacings(2);
        $self->{tables}->{history} = new Gtk2::Table(0,3);
        $self->{tables}->{history}->set_col_spacings(2);
        $self->{tables}->{history}->set_row_spacings(2);
        foreach (keys %{$self->{tables}})
        {
            my $fillLabel = new Gtk2::Label;
            $fillLabel->set_name('fillLabel'.$_);
            $fillLabel->set_markup("<span size='x-small'> </span>");
            $self->{tables}->{$_}->attach($fillLabel, 1,2,0,1,'expand','fill',0,0);
            $fillLabel->hide;
        }

        for my $name (keys %{$self->{items}})
        {
            my $item = $self->{items}->{$name};
            next if ! $item->[0];

            $self->{$name} = new GCColorLabel($item->[3]);
            if ($name =~ /Label$/)
            {
                (my $langName = $name) =~ s/Label$//;
                my $label = $parent->{lang}->{Displayed}->{$langName};
                $self->$name($label);
            }
            $self->{$name}->set_selectable(0);
            $self->{$name}->set_alignment(0,0.5);
            $self->{$name}->set_padding(5,5);
            $self->{$name}->set_justify('fill');

            my $widget = $self->{$name};
            if ($item->[6])
            {
                $self->{'scroll'.$name} = new Gtk2::ScrolledWindow;
                $self->{'scroll'.$name}->set_border_width(0);
                $self->{'scroll'.$name}->set_shadow_type('none');
                $self->{'scroll'.$name}->set_policy('automatic', 'automatic');
                $self->{'scroll'.$name}->set_size_request(-1,$item->[6]);
                $self->{'scroll'.$name}->add_with_viewport($self->{$name});
                $self->{'scroll'.$name}->child->set_shadow_type('none');
                $widget = $self->{'scroll'.$name};
            }
            
            $self->{tables}->{$item->[5]}->attach($widget,
                                                  $item->[1], 
                                                  $item->[1] + 1,
                                                  $item->[2] + 1,
                                                  $item->[2] + 2,
                                                  'fill', 'fill', 0, 0);
        }
        
        my $item = $self->{items}->{history};
        $self->{tables}->{lending}->attach($self->{tables}->{history},
                                           $item->[1], 
                                           $item->[1] + 1,
                                           $item->[2] + 1,
                                           $item->[2] + 2,
                                           'expand', 'fill', 0, 0);

        $self->{title} = new GCColorLabel($self->{items}->{title}->[3]);
        $self->{original} = new GCColorLabel($self->{items}->{original}->[3]);
        my $floatingBox = new Gtk2::VBox(0,0);
        $floatingBox->pack_start($self->{rating},1,1,2);
        $floatingBox->pack_start($self->{seen},1,1,2);
        $floatingBox->pack_start($self->{lended},1,1,2);
        my $greyBox = new Gtk2::EventBox;
        $greyBox->modify_bg('normal', $boxColor);
        $greyBox->set_size_request(100,-1);
        $greyBox->add($floatingBox);
        my $titlesBox = new Gtk2::VBox(0,0);
        $titlesBox->pack_start($self->{title},1,1,0);
        $titlesBox->pack_start($self->{original},1,1,0);
        my $titleColorBox = new Gtk2::EventBox;
        $titleColorBox->modify_bg('normal', $titleColor);
        $titleColorBox->set_size_request(-1,50);
        my $spacingBox = new Gtk2::VBox(0,0);
        $spacingBox->pack_start($titleColorBox,1,1,0);
        
        if ($options->order == 4)
        {
            #Web site layout
            $self->{title}->set_alignment(0,0.5);
            $self->{title}->set_padding(10,0);
            $self->{original}->set_alignment(0,0.5);
            $self->{original}->set_padding(10,0);
            my $titleImg = Gtk2::Image->new_from_file($ENV{GCS_SHARE_DIR}.'/panel/title_back.png');
            $self->{tables}->{header}->attach($titleImg,
                                              0, 1, 1, 3, 'fill', 'fill', 0, 0);
            my $bgColorBox1 = new Gtk2::EventBox;
            $bgColorBox1->modify_bg('normal', $bgColor);
            $bgColorBox1->set_size_request(-1,11);
            my $bgColorBox2 = new Gtk2::EventBox;
            $bgColorBox2->modify_bg('normal', $bgColor);
            $bgColorBox2->set_size_request(-1,8);
            $titlesBox->pack_start($bgColorBox1,0,0,0);
            $titlesBox->reorder_child($bgColorBox1,0);
            $titlesBox->pack_start($bgColorBox2,0,0,0);
            my $rightCorner = Gtk2::Image->new_from_file($ENV{GCS_SHARE_DIR}.'/panel/title_right.png');
            $spacingBox->pack_start($rightCorner,0,0,0);
            $spacingBox->reorder_child($rightCorner,0);
            $titleColorBox->set_size_request(-1,40);
            my $topImg = Gtk2::Image->new_from_file($ENV{GCS_SHARE_DIR}.'/panel/floating_top.png');
            my $bottomImg = Gtk2::Image->new_from_file($ENV{GCS_SHARE_DIR}.'/panel/floating_bottom.png');
            $floatingBox->pack_start($topImg,0,0,0);
            $floatingBox->reorder_child($topImg,0);
            $floatingBox->pack_start($bottomImg,0,0,0);
        }
        else
        {
            #Classic layout
            my $leftSpacer = new Gtk2::HBox;
            $leftSpacer->set_size_request(100,-1);
            $self->{tables}->{header}->attach($leftSpacer,
                                              0, 1, 1, 3, 'fill', 'fill', 0, 0);
        }
 
        $self->{tables}->{header}->attach($titlesBox,
                                          1, 2, 1, 3, 'fill', 'fill', 0, 0);
        $self->{tables}->{header}->attach($spacingBox,
                                          2, 3, 1, 2, 'fill', 'fill', 0, 0);
        $self->{tables}->{header}->attach($greyBox,
                                          2, 3, 2, 4, 'fill', 'fill', 0, 0);
 
        $self->{vboxMain}->pack_start($self->{tables}->{header}, 0, 0, 0);
        
        my $hboxPicInfos = new Gtk2::HBox(0,0);
        $hboxPicInfos->set_border_width(0);
        $hboxPicInfos->pack_start($self->{image}, 0, 0, 20);
        $hboxPicInfos->pack_start($self->{tables}->{info}, 1, 1, 20);
        
        $self->{expanderPerso} = new Gtk2::Expander($parent->{lang}->{PanelPrivateInfo});
        $self->{expanderPerso}->modify_fg('normal', $labelColor);
        $self->{expanderPerso}->get_label_widget->modify_fg('normal', $labelColor);
        $self->{expanderPerso}->modify_fg('prelight', $labelColor);
        $self->{expanderPerso}->get_label_widget->modify_fg('prelight', $labelColor);
        $self->{expanderPerso}->modify_bg('normal', $bgColor);
        $self->{expanderPerso}->get_label_widget->modify_bg('normal', $bgColor);
        $self->{expanderPerso}->modify_bg('prelight', $boxColor);
        $self->{expanderPerso}->get_label_widget->modify_bg('prelight', $boxColor);
        my $hboxPersoMargins = new Gtk2::HBox(0,0);
        $hboxPersoMargins->pack_start($self->{tables}->{perso},1,1,40);
        $self->{expanderPerso}->add($hboxPersoMargins);

        $self->{expanderLending} = new Gtk2::Expander($parent->{lang}->{PanelLendInfo});
        $self->{expanderLending}->modify_fg('normal', $labelColor);
        $self->{expanderLending}->get_label_widget->modify_fg('normal', $labelColor);
        $self->{expanderLending}->modify_fg('prelight', $labelColor);
        $self->{expanderLending}->get_label_widget->modify_fg('prelight', $labelColor);
        $self->{expanderLending}->modify_bg('normal', $bgColor);
        $self->{expanderLending}->get_label_widget->modify_bg('normal', $bgColor);
        $self->{expanderLending}->modify_bg('prelight', $boxColor);
        $self->{expanderLending}->get_label_widget->modify_bg('prelight', $boxColor);
        my $hboxLendingMargins = new Gtk2::HBox(0,0);
        $hboxLendingMargins->pack_start($self->{tables}->{lending},1,1,40);
        $self->{expanderLending}->add($hboxLendingMargins);

        $self->{vboxMain}->pack_start($hboxPicInfos, 0, 0, 0);
        $self->{vboxMain}->pack_start($self->{tables}->{details}, 0, 0, 5);
        $self->{vboxMain}->pack_start($self->{expanderPerso}, 0, 0, 5);
        $self->{vboxMain}->pack_start($self->{expanderLending}, 0, 0, 5);

        my $hboxMargins = new Gtk2::HBox(0,0);
        $hboxMargins->pack_start($self->{vboxMain}, 1, 1, 50);
        $self->{mainBox} = new Gtk2::EventBox;
        $self->{mainBox}->modify_bg('normal', $bgColor);
        $self->{mainBox}->add($hboxMargins);

        my $realMain = new Gtk2::VBox(0,0);
        $realMain->pack_start($self->{mainBox},1,1,0);

        $self->add($realMain);
        $self->show_all;

        $self->{warning} = new GCColorLabel($bgColor);

        $self->{infoBox}->pack_start($self->{warning},1,1,0);
        $self->{viewAllBox}->modify_bg('normal', $bgColor);
        $self->{infoBox}->pack_start($self->{viewAllBox},1,1,0);
        $realMain->pack_start($self->{infoBox},1,1,0);
        
        return $self;
    }
    
    sub deactivate
	{
        my $self = shift;
	}
   
    sub setShowOption
    {
        my ($self, $show, $hasToShow) = @_;
       
        return;
       
        return if ! $self->initShow($show, $hasToShow);

        foreach (keys %{$show})
        {
            $self->{$_.'Label'}->hide if (! $show->{$_}) && ($self->{$_.'Label'});
            $self->{$_}->hide if (! $show->{$_}) && ($self->{$_});
            $self->{'scroll'.$_}->hide if (! $show->{$_}) && $self->{items}->{$_}->[6];
        }

        $self->{tables}->{history}->hide if (! $show->{history});

        my $showExpander = 0;
        my @children = $self->{tables}->{perso}->get_children;
        foreach (@children)
        {
            next if $_->get_name =~ /^fillLabel/;
            if ($_->visible)
            {
                $showExpander = 1;
                last;
            }
        }
        $self->{expanderPerso}->visible($showExpander);
        
        $showExpander = 0;
        @children = $self->{tables}->{lending}->get_children;
        foreach (@children)
        {
            next if $_->get_name =~ /^fillLabel/;
            if ($_->visible)
            {
                $showExpander = 1;
                last;
            }
        }
        $self->{expanderLending}->visible($showExpander);
    }

    sub selectTitle
    {
        my $self = shift;
    }

    sub setBorrowers
    {
        my ($self, $values) = @_;
    }

    sub setFormats
    {
        my ($self, $values) = @_;
    }

#    sub setHistory
#    {
#        my ($self, $values) = @_;
#    }

    sub trailer
    {
        my $self = shift;

        if (@_)
        {
            my $value = shift;
            $self->{parent}->enablePlay($value ? 1 : 0);
            $self->{trailerValue} = $value;
        }
        else
        {
            return $self->{trailerValue};
        }
    }

    sub webPage
    {
        my $self = shift;

        if (@_)
        {
            my $value = shift;
            $self->{urlValue} = $value;
        }
        else
        {
            return $self->{urlValue};
        }
    }

    sub image
    {
        my $self = shift;

        if (@_)
        {
            $self->{image}->setValue(shift);
        }
        else
        {
            return $self->{image}->getValue;
        }
    }

    sub seen
    {
        my $self = shift;
        if (scalar @_)
        {
            my $text = shift;
            $self->{seenValue} = $text;
            my $style;
            if ($text)
            {
                $text = $self->{lang}->{PanelSeenYes};
                $style = $self->{items}->{seenYes}->[4];
            }
            else
            {
                $text = $self->{lang}->{PanelSeenNo};
                $style = $self->{items}->{seenNo}->[4];
            }
            $self->{seen}->set_markup("<span ".
                                            $style.
                                            ">".$text.'</span>');
        }
        else
        {
            return $self->{seenValue};
        }
        
    }
    
#    sub borrower
#    {
#        my $self = shift;
#
#        our $AUTOLOAD = 'borrower';
#        if (scalar @_)
#        {
#            my $text = shift;
#            $self->{borrowerValue} = $text;
#            my $style;
#            my $lended;
#            if ($text eq 'none' || !$text)
#            {
#                $text = $self->{lang}->{PanelNobody};
#                $lended = $self->{lang}->{PanelLendedNo};
#                $style = $self->{items}->{lendedNo}->[4];
#            }
#            else
#            {
#                $lended = $self->{lang}->{PanelLendedYes};
#                $style = $self->{items}->{lendedYes}->[4];
#            }
#            $self->AUTOLOAD($text,1);
#            $self->{lended}->set_markup("<span ".
#                                            $style.
#                                            ">".$lended.'</span>');
#        }
#        else
#        {
#            return $self->{borrowerValue};
#        }
#    }

    sub history
    {
        my $self = shift;
        return;
        if (scalar @_)
        {
            my $text = shift;
            $self->{historyValue} = $text;
            
            my @children = $self->{tables}->{history}->get_children;
        
            foreach (@children)
            {
                $self->{tables}->{history}->remove($_);
                $_->destroy;
            }
            my @lines = split m/,/, $text;
            my $number = scalar @lines;

            $self->{tables}->{history}->resize($number+1,3);
            my $label1 = new GCColorLabel($self->{items}->{history}->[3]);
            $label1->set_padding(5,5);
            $label1->set_markup("<span ".
                                    $self->{items}->{historyHeader}->[4].
                                ">".$self->{lang}->{Panel}->{borrower}.'</span>');
            $self->{tables}->{history}->attach($label1,0,1,1,2,'fill','fill',0,0);                
            my $label2 = new GCColorLabel($self->{items}->{history}->[3]);
            $label2->set_padding(5,5);
            $label2->set_markup("<span ".
                                    $self->{items}->{historyHeader}->[4].
                                ">".$self->{lang}->{Panel}->{lendDate}.'</span>');
            $self->{tables}->{history}->attach($label2,1,2,1,2,'fill','fill',0,0);                
            my $label3 = new GCColorLabel($self->{items}->{history}->[3]);
            $label3->set_padding(5,5);
            $label3->set_markup("<span ".
                                    $self->{items}->{historyHeader}->[4].
                                ">".$self->{lang}->{PanelReturnDate}.'</span>');
            $self->{tables}->{history}->attach($label3,2,3,1,2,'fill','fill',0,0);                

            my $row = 2;
            foreach (@lines)
            {
                my @values = split m/:/;
                my $col = 0;
                for my $field (@values)
                {
                    my $label = new GCColorLabel($self->{items}->{history}->[3]);
                    $label->set_padding(5,5);
                    $label->set_markup("<span ".
                                            $self->{items}->{history}->[4].
                                        ">".$field.'</span>');
                    $self->{tables}->{history}->attach($label,$col,$col+1,$row,$row+1,'fill','fill',0,0);
                    $col++;
                }
                $row++;
            }
            $self->{tables}->{history}->show_all if ($self->{show}->{history});
        }
        else
        {
            return $self->{historyValue};
        }
    }

#    sub number
#    {
#        my $self = shift;
#        if (scalar @_)
#        {
#            my $text = shift;
#            $self->{numberValue} = $text;
#            $text = $self->{formatValue}." (".$text.")";
#            $self->{'format'}->set_markup("<span ".
#                                            $self->{items}->{'format'}->[4].
#                                            ">".$text.'</span>')
#        }
#        else
#        {
#            return $self->{numberValue};
#        }
#    }
    
    sub rank
    {
        my $self = shift;
        if (scalar @_)
        {
            my $text = shift;
            $text = 0 if !$text;
            $self->{rankValue} = $text;
            return '' if !$self->{collectionValue};
            $text = $self->{collectionValue}." (".$text.")";
            $self->{'collection'}->set_markup("<span ".
                                            $self->{items}->{'collection'}->[4].
                                            ">".$text.'</span>')
        }
        else
        {
            return $self->{rankValue};
        }
    }

    sub prepare_genre
    {
        my ($self, $value) = @_;

        $value =~ s/,*$//;
        $value =~ s/,([^ ])/, $1/g;
        return $value;
    }

    sub prepare_age
    {
        my ($self, $value) = @_;
        
        return $value                               if $value >= 10;
        return ''                                   if !$value;
        return $self->{lang}->{PanelAgeUnknown}     if $value == 1;
        return $self->{lang}->{PanelAgeNone}        if ($value > 1) && ($value < 5);
        return $self->{lang}->{PanelAgeParent}      if ($value > 4) && ($value < 10);
        
    }

    sub prepare_synopsis
    {
        my ($self, $value) = @_;

        #$value =~ s/<br\/>/\n/g;
        return $value;
    }
    
    sub prepare_comment
    {
        my ($self, $value) = @_;

        $value =~ s/<br\/>/\n/g;
        return $value;
    }
    
#    sub prepare_format
#    {
#        my ($self, $value) = @_;
#
#        $value = $value." (".$self->{numberValue}.")" if $value;
#        return $value;
#    }
    
    sub prepare_collection
    {
        my ($self, $value) = @_;

        $value = $value." (".$self->{rankValue}.")" if $value;
        return $value;
    }

    sub prepare_audio
    {
        my ($self, $value) = @_;

        $value =~ s/;.*?(,|$)/$1/g;
        $value =~ s/,*$//;
        $value =~ s/,([^ ])/, $1/g;
        return $value;
    }
    
    sub prepare_subt
    {
        my ($self, $value) = @_;

        $value =~ s/,*$//;
        $value =~ s/,([^ ])/, $1/g;
        return $value;
    }
    
    sub prepare_rating
    {
        my ($self, $value) = @_;

        $value .= '/10';
        return $value;
    }

    sub createSpecial
    {
        my $self = shift;
    }
    
    sub createLabel
    {
        my ($self, $info) = @_;
        
        my $label = $self->{model}->getDisplayedText($info->{label});
        my $widget = new GCColorLabel($self->{labelBg});
        $widget->set_selectable(0);
        $widget->set_alignment(0,0.5);
        $widget->set_padding(5,5);
        $widget->set_justify('fill');
        $widget->set_markup("<span ".$self->{styles}->{label}.">".$label.'</span>');
        return $widget;
    }
    
    sub setWidgetStyle
    {
        my ($self, $widget, $name, $style) = @_;
        $self->{style}->{$name} = $style;
        if ($self->{$style.'Bg'})
        {
            $widget->modify_bg('normal', $self->{$style.'Bg'});
        }

        if ($widget->isa('GCColorLabel'))
        {
            $widget->set_alignment(0.5,0.5) if ($style);
            $widget->set_alignment(0.5,0) if ($style eq 'subheader');
        }
    }
    
    sub createItem
    {
        my ($self, $info) = @_;
        
        my $widget;
        
        if ($info->{type} eq 'long text')
        {
            $widget = new GCColorText($self->{fieldBg}, $info->{height});
            $self->{style}->{$info->{value}} = 'field';
        }
        elsif ($info->{type} eq 'image')
        {
            $widget = new GCItemImage($self->{parent}->{options}, 
                                      $self->{model}->{defaultImage});
        }
        elsif ($info->{type} eq 'button')
        {
            $widget = new GCButton($self->{model}->getDisplayedText($info->{label}));
        }
        else
        {
            if ($info->{type} eq 'single list')
            {
                $self->{prepare}->{$info->{value}} = 'prepareSingleList';
            }
            elsif ($info->{type} eq 'double list')
            {
                $self->{prepare}->{$info->{value}} = 'prepareDoubleList';
            }
            $widget = new GCColorLabel($self->{fieldBg});
            $widget->set_alignment(0,0.5);
            $self->{style}->{$info->{value}} = 'field';
            $widget->set_selectable(0);
            $widget->set_padding(5,5);
            $widget->set_justify('fill');
        }
        
        return $widget;
    }

    sub createAllLayout
    {
        my ($self, $options) = @_;
        
        $self->{isWebsite} = ($options->order == 4);
        $self->createLayout($self->{model}->{panels}->{readonly}, $self->{mainBox}, undef, 1);
    }
    
    sub prepareSingleList
    {
        my ($self, $value) = @_;
        $value =~ s/,*$//;
        $value =~ s/,([^ ])/, $1/g;
        return $value;
    }

    sub prepareDoubleList
    {
        my ($self, $value) = @_;

        $value =~ s/;(.*?)(,|$)/ ($1)$2/g;
        $value =~ s/,([^ ])/, $1/g;
        $value =~ s/ \(\)//g;
        return $value;
    }
    
    sub AUTOLOAD
    {
        my $self = shift;
        my $name = our $AUTOLOAD;
        return if $name =~ /::DESTROY$/;
        $name =~ s/.*?::(.*)/$1/;
        if (scalar @_)
        {
            my $text = shift;
            $self->{$name.'Value'} = $text;

            if (my $func = $self->{prepare}->{$name})
            {
                $text = $self->$func($text);
            }
            $text = ' ' if ! defined $text;

#            if ($self->{items}->{$name}->[6])
#            {
#                $Text::Wrap::columns = 80;
#                $text =  wrap('', '', $text);
#            }
            
            $self->{$name}->set_markup("<span ".
                                       $self->{styles}->{$self->{style}->{$name}}.
                                       ">".$text.'</span>')
                if $self->{$name};
        }
        else
        {
            return $self->{$name.'Value'};
        }
    }
}








{
    package GCFormPanel;

    use base 'GCItemPanel';

    sub createSpecial
    {
        my $self = shift;
    
        $self->{mailButton} = new Gtk2::Button($self->{parent}->{lang}->{MailTitle});
        $self->{mailButton}->signal_connect('clicked' => sub {
            $self->sendEmail;
        });
        push @{$self->{toDestroy}}, $self->{mailButton};

        $self->{searchButton} = GCButton->new_from_stock('gtk-jump-to');
        $self->{searchButton}->signal_connect('clicked' => sub {
            $self->searchItem;
        });
        $self->{tooltips}->set_tip($self->{searchButton}, $self->{parent}->{lang}->{PanelSearchTip}, '');
        push @{$self->{toDestroy}}, $self->{searchButton};
        
        $self->{deleteButton} = Gtk2::Button->new_from_stock('gtk-delete');
        $self->{deleteButton}->signal_connect("clicked" => \&deleteItem, $self);
        $self->{tooltips}->set_tip($self->{deleteButton}, $self->{parent}->{lang}->{PanelRemoveTip}, '');
        push @{$self->{toDestroy}}, $self->{deleteButton};
    }

    sub new
    {
        my ($proto, $parent, $options, $show) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent, $options);

        bless ($self, $class);

        $self->{withSeparator} = 1;
        $self->{colSpacing} = $self->{margin};
        $self->{rowSpacing} = $self->{halfMargin};

        $self->{mainBox} = new Gtk2::VBox(0, 0);
        $self->{mainBox}->set_border_width($self->{margin});
        $self->{lang} = $parent->{lang};

        $self->{defaultImage} = $parent->{defaultImage};
        $self->{tooltips} = $parent->{tooltips};

        #$self->deactivate if ($readonly ||  $parent->{options}->lockPanel);
        $self->{trailerExtract} = Gtk2::Button->new($parent->{lang}->{ExtractButton});
        $self->{trailerExtract}->signal_connect('clicked' => sub {
            $self->{parent}->extractInfo($self->{trailer}->get_text, $self);
        });

        $self->{returnedButton} = new Gtk2::Button($parent->{lang}->{PanelReturned});
        $self->{returnedButton}->signal_connect('clicked' => \&returnedItem, $self);
       
        $self->set_name('GCItemFrame');

        my $realMain = new Gtk2::VBox(0,0);

        $realMain->pack_start($self->{mainBox},1,1,0);

        $self->add($realMain);
        $self->show_all;

        $self->{warning} = new Gtk2::Label;
        
        $self->{infoBox}->pack_start($self->{warning},1,1,0);
        $self->{infoBox}->pack_start($self->{viewAllBox},1,1,0);
        $realMain->pack_start($self->{infoBox},1,1,0);
        
        return $self;
    }

    sub searchItem
    {
        my $self = shift;

        $self->{parent}->searchItemForPanel($self->{$self->{model}->{commonFields}->{title}}->getValue, $self);

        $self->showMe;
    }

    sub checkBorrowerButtons
    {
        my $self = shift;
        $self->{mailButton}->set_sensitive($self->{hasBorrower} && !$self->{locked});
        $self->{returnedButton}->set_sensitive($self->{hasBorrower} && !$self->{locked});
    }
    
    sub deactivate
	{
        my $self = shift;
		$self->changeState($self,1);
	}

	sub changeState
    {
        my ($caller, $self, $locked)  = @_;
        
        $self->{locked} = $locked;

        foreach (@{$self->{parent}->{items}->{fields}})
        {
            $self->{$_}->lock($locked) if ($self->{$_});
        }

        # TODO Lock specials
        $self->{searchButton}->set_sensitive(!$locked);
        $self->{mailButton}->set_sensitive(!$locked);
    }
    
    sub setShowOption
    {
        my ($self, $show, $hasToShow) = @_;
        return if ! $self->initShow($show, $hasToShow);
        
        my %parentsToHide;
        foreach (keys %{$show})
        {
            $self->{$_.'Label'}->hide if (! $show->{$_}) && ($self->{$_.'Label'});
            my $widget = $self->{$_};
            if ($widget)
            {
                if ($show->{$_})
                {
                    $parentsToHide{$widget->{realParent}} = 0;
                }
                else
                {
                    $widget->hide;
                    $parentsToHide{$widget->{realParent}} = $widget->{realParent} if ! exists $parentsToHide{$widget->{realParent}};
                }
            }
        }

        foreach (keys %parentsToHide)
        {
            $parentsToHide{$_}->hide if $parentsToHide{$_};
        }

        # Special Items

        $self->{mailButton}->hide
            if ! $show->{$self->{model}->{commonFields}->{borrower}->{name}};
   }

   sub returnedItem
   {
        use GCDialogs;

        shift;
        my $self = shift;

        my $dialog = new GCDateSelectionDialog($self->{parent});
        if ($dialog->show)
        {
            my @data = [$self->borrower, $self->lendDate, $dialog->date];
            unshift @{$self->{history}->{data}}, @data;
            my $previous = $self->getAsHash;
            $self->borrower('none');
            $self->lendDate('');
            my $new = $self->getAsHash;           
            $self->{parent}->{itemsList}->changeCurrent($previous, $new) if $self->image;
        }
        $self->showMe;
   }

    sub sendEmail
    {
        use GCDialogs;

        my $self = shift;

        my %info;
        $info{title} = $self->{$self->{model}->{commonFields}->{title}}->getValue;
        $info{borrower} = $self->{$self->{model}->{commonFields}->{borrower}->{name}}->getValue;
        $info{lendDate} = $self->{$self->{model}->{commonFields}->{borrower}->{date}}->getValue;

        my $dialog = new GCMailDialog($self->{parent}, \%info);

        $dialog->show;
        $self->showMe;
    }

    sub selectTitle
    {
        my $self = shift;
        my $titleField = $self->{model}->{commonFields}->{title};
        $self->{$titleField}->select_region(0, length($self->{$titleField}->get_text()));
        $self->{$titleField}->grab_focus;
    }

    sub deleteItem
    {
       my ($widget, $self) = @_;

       $self->{parent}->deleteCurrentItem;
    }

    sub setBrowser
    {
        my ($self, $cmd) = @_;

        $self->{browser} = $cmd;
    }

    sub viewItemPage
    {
        my ($widget, $self) = @_;
        $self->{parent}->openUrl($self->url);
    }

    sub changeTrailer
    {
		my $self = shift;

        if (! $self->{trailerDialog})
        {
            $self->{trailerDialog} = GCFileChooserDialog->new($self->{parent}->{lang}->{PanelTrailerTitle}, $self->{parent}, 'open');
        }

		$self->{trailerDialog}->set_filename($self->{trailer}->get_text);
		my $response = $self->{trailerDialog}->run;
		if ($response eq 'ok')
		{
	        $self->{trailer}->set_text($self->{trailerDialog}->get_filename);
        }
        $self->{trailerDialog}->hide;
        $self->showMe;
    }

    sub history
    {
        my $self = shift;
        return;
        if (@_)
        {
            my $value = shift;
            @{$self->{history}->{data}} = ();
            my @lines = split m/,/, $value;
            foreach (@lines)
            {
                my @values = split m/:/;
                my @data = [ $values[0], $values[1], $values[2]];
                push @{$self->{history}->{data}}, @data;
            }
        }
        else
        {
            my $result = '';
            foreach (@{$self->{history}->{data}})
            {
                $result .= $_->[0].':'.$_->[1].':'.$_->[2].',';
            }
            $result =~ s/.$//;
            return $result;
        }
    }

#    sub genre
#    {
#        return;
#    
#        my $self = shift;
#        if (@_)
#        {
#            $_ = shift;
#            my @styles = split m/,/;
#            my @stylesLists = @{$self->{genre}};
#            my $style;
#            foreach $style (@stylesLists)
#            {
#                my @children = $style->get_children;
#                my $genre = shift @styles;
#                $genre =~ s/^\s*//;
#                $children[0]->set_text($genre);
#            }
#        }
#        else
#        {
#            my $result = '';
#            my @stylesLists = @{$self->{genre}};
#            my $style;
#            foreach $style (@stylesLists)
#            {
#                my @children = $style->get_children;
#                $result .= $children[0]->get_text if @children[0];
#                $result .= ',';
#            }
#            return $result;
#        }
#    }

#    sub audio
#    {
#        my $self = shift;
#        if (@_)
#        {
#            $_ = shift;
#            @{$self->{audioList}->{data}} = ();
#            my @audios = split m/,/;
#
#            foreach my $info(@audios)
#            {
#                my @track = split m/;/, $info;
#                push @{$self->{audioList}->{data}}, \@track;
#            }
#            $self->refreshExpanderLang(0);
#        }
#        else
#        {
#            my $result = '';
#
#            foreach (@{$self->{audioList}->{data}})
#            {
#                $result .= join ';', @$_;
#                $result .= ',';
#            }
#
#            return $result;
#        }
#    }

#    sub subt
#    {
#        my $self = shift;
#
#        if (@_)
#        {
#            $_ = shift;
#            @{$self->{subList}->{data}} = ();
#            my @subs = split m/,/;
#
#            foreach my $info(@subs)
#            {
#                push @{$self->{subList}->{data}}, [$info];
#            }
#            $self->refreshExpanderLang(0);
#        }
#        else
#        {
#            my $result = '';
#
#            foreach (@{$self->{subList}->{data}})
#            {
#                $result .= $_->[0].',';
#            }
#
#            return $result;
#        }
#    }

    sub getLangsAsString
    {
        my $self = shift;

        my $audio = $self->audio;
        my $subt = $self->subt;

        $audio =~ s/;.*?(,|$)/$1/g;
        $audio =~ s/,$//;
        $subt =~ s/,$//;

        return '['.$self->{lang}->{Panel}->{audio}.$self->{lang}->{Separator}.$audio
          .'] - ['.$self->{lang}->{Panel}->{subt}.$self->{lang}->{Separator}.$subt.']';
    }

    sub url
    {
        #use GCPlugins;
        my $self = shift;
        if (@_)
        {
            my $url = shift;
            $self->{url} = $url;
            if ($self->{urlType} eq 'text')
            {
                $self->{webPage}->set_sensitive($url ? 1 : 0);
                return;   
            }
            my $baseUrl;
            my $plugin;
            foreach (values %GCPlugins::pluginsMap)
            {
                ($baseUrl = $_->getItemUrl) =~ s/http:\/\/(w{3})?//;
                 $plugin = $_;
                last if $url =~ m/$baseUrl/;
            }
            if ($url =~ m/$baseUrl/)
            {
                if ($self->{parent}->{hasPluginsPictures})
                {
                    my $picFile = $self->{parent}->{pluginsPicturesDir}.$plugin->getImageFile;
                    $picFile = $ENV{GCS_SHARE_DIR}.'/icons/gcstar_32x32.png' if ! -f $picFile;
                    $self->{urlImage}->set_from_file($picFile);
                    $self->{urlImage}->set_size_request(128,32);
                }
                else
                {
                    $self->{urlLabel}->set_label($plugin->getName);
                }
                $self->{webPage}->set_sensitive(1);
            }
            else
            {
                if ($self->{parent}->{hasPluginsPictures})
                {
                    $self->{urlImage}->set_from_file($self->{parent}->{pluginsPicturesDir}.'default.png');
                    $self->{urlImage}->set_size_request(128,32);
                }
                else
                {
                    $self->{urlLabel}->set_label('');
                }
                $self->{webPage}->set_sensitive(0);
            }
        }
        return $self->{url};
    }

    sub setBorrowers
    {
        my ($self, $values) = @_;

        return if ! $self->{borrowerControl};
  
        my $borrowers = $self->{model}->getValues('borrower');
        shift @{$borrowers} if !$borrowers->[0]->{displayed};
        $self->{borrowerControl}->setValues($borrowers);

        return;

#        my $current = $self->borrower if $self->{borrowerMenu};
#
#        my @borrowers = ($self->{lang}->{PanelNobody}, @{$values}, $self->{lang}->{PanelUnknown});
#
#        $self->{borrower}->remove_menu;
#        $self->{borrowerMenu}->destroy if $self->{borrowerMenu};
#        $self->{borrowerMenu} = new Gtk2::Menu();
#
#        foreach (@borrowers)
#        {
#            my $item = Gtk2::MenuItem->new_with_mnemonic($_);
#		    $self->{borrowerMenu}->append($item);
#        }
#        $self->{borrowers} = \@borrowers;
#		$self->{borrower}->set_menu($self->{borrowerMenu});
#
#        $self->borrower($current) if $self->{borrowerMenu};
#
#        $self->{borrower}->show_all;
#
#        $self->{borrowerMenu}->signal_connect(
#          'selection-done' => sub {
#            my $widget = shift;
#            my $borrower;
#            my $previous = $self->getAsHash;
#            $previous->{borrower} = '0';
#            return if !$widget->get_active->child;
#            if ($widget->get_active->child->get_label eq $self->{lang}->{PanelNobody})
#            {
#                $borrower = 'none';
#                $self->{hasBorrower} = 0;
#            }
#            else
#            {
#                $borrower = $widget->get_active->child->get_label;
#                $self->{hasBorrower} = 1;
#            }
#
#    		$self->checkBorrowerButtons;
#            my $new = $self->getAsHash;
#            $new->{borrower} = $borrower;
#            $self->{parent}->{itemsList}->changeCurrent($previous, $new)
#                if $self->image && (! $self->{disableBorrowerChange});
#        });
    }
    
#    sub setFormats
#    {
#        my ($self, $values) = @_;
#
#        GCUtils::printStack;
#
#        my $current = $self->format if $self->{formatMenu};
#
#        my @formats = @{$values};
#
#        $self->{format}->remove_menu;
#        $self->{formatMenu}->destroy if $self->{formatMenu};
#        $self->{formatMenu} = new Gtk2::Menu();
#
#        foreach (@formats)
#        {
#            my $item = Gtk2::MenuItem->new_with_mnemonic($_);
#		    $self->{formatMenu}->append($item);
#        }
#        $self->{formats} = \@formats;
#		$self->{format}->set_menu($self->{formatMenu});
#        $self->format($current) if $self->{formatMenu};
#        $self->{format}->show_all;
#    }

#    sub setHistory
#    {
#        my ($self, $field, $values) = (shift, shift, shift);
#
#        return;
#
#        if ($field eq 'genre')
#        {
#            my @stylesLists = @{$self->{genre}};
#            my $style;
#            foreach $style (@stylesLists)
#            {
#                $style->set_popdown_strings(@$values);
#            }
#            return;
#        }
#        elsif ($field eq 'audio')
#        {
#            my $encodings = shift;
#            $self->{encoding}->set_popdown_strings(@$encodings);
#        }
#        print "Setting for $field\n";
#        $self->{$field}->set_popdown_strings(@$values);
#    }

    sub createAllLayout
    {
        my ($self, $options) = @_;
        
        if ($options->order == 0)
        {
            $self->createLayout($self->{model}->{panels}->{form}, $self->{mainBox});
        }
        elsif ($options->order == 1)
        {
            $self->createLayout($self->{model}->{panels}->{form}, $self->{mainBox}, undef, 1);
        }
        elsif ($options->order == 2)
        {
            $self->createLayout($self->{model}->{panels}->{compact}, $self->{mainBox});
        }
    }

    sub createItem
    {
        my ($self, $info) = @_;
        
        my $widget;
        
        if (($info->{type} eq 'short text') || ($info->{type} eq 'text list'))
        {
            $widget = new GCShortText;
        }
        elsif ($info->{type} eq 'long text')
        {
            $widget = new GCLongText;
        }
        elsif ($info->{type} eq 'history text')
        {
            $widget = new GCHistoryText;
        }
        elsif ($info->{type} eq 'single list')
        {
            $widget = new GCSingleList($self->{model}->getDisplayedText($info->{label}));
        }
        elsif ($info->{type} eq 'double list')
        {
            $widget = new GCDoubleList($self->{model}->getDisplayedText($info->{label1}),
                                       $self->{model}->getDisplayedText($info->{label2}));
        }
        elsif ($info->{type} eq 'number')
        {
            $widget = new GCNumeric($info->{init}, 
                                    $info->{min},
                                    $info->{max});
        }
        elsif ($info->{type} eq 'image')
        {
            my $img = new GCItemImage($self->{parent}->{options}, 
                                      $self->{model}->{defaultImage});
                                      
            $widget = new GCImageButton($self, $img);
        }
        elsif ($info->{type} eq 'button')
        {
            $widget = new GCButton($self->{model}->getDisplayedText($info->{label}));
        }
        elsif ($info->{type} eq 'url')
        {
            $widget = new GCUrlButton($self->{model}->getDisplayedText($info->{label}),
                                      $self->{parent});
        }
        elsif ($info->{type} eq 'checkbox')
        {
            $widget = new GCCheckBox($self->{model}->getDisplayedText($info->{label}));
        }
        elsif ($info->{type} eq 'menu list')
        {
            $info->{values} = $info->{value} if !$info->{values};
            if ($info->{value} eq $self->{parent}->{items}->{borrowerField})
            {
                $widget = new GCMenuList;
                $self->{borrowerControl} = $widget;
                $self->setBorrowers;
            }
            else
            {
                $widget = new GCMenuList($self->{model}->getValues($info->{values}), $info->{separator});
            }
        }
        elsif ($info->{type} eq 'file')
        {
            $widget = new GCFile($self, 1);
        }
        elsif ($info->{type} eq 'date')
        {
            $widget = new GCDate($self);
        }
        else
        {
            print "Invalid type : ",$info->{type}," for ",$info->{value},"\n";
            $widget = 0;
        }
        
        return $widget;
    }
    
    sub getValues
    {
        my ($self, $field) = @_;
        
        return $self->{$field}->getValues;
    }
    
    sub AUTOLOAD
    {
        my $self = shift;
        my $name = our $AUTOLOAD;
        return if $name =~ /::DESTROY$/;
        $name =~ s/.*?::(.*)/$1/;
        return if !$name;
        
        if (scalar @_)
        {
            my $text = shift;
            $self->{$name}->setValue($text);
        }
        else
        {
            return $self->{$name}->getValue;
        }
    }
}

1;
