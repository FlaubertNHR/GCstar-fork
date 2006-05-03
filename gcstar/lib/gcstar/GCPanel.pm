package GCPanel;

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
        my ($proto, $parent, $options, $layout) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        bless ($self, $class);

        $self->{disableBorrowerChange} = 0;
        $self->{autoUpdate} = 1;
        $self->{previouslyHidden} = 0;

        $self->{expanders} = [];
        $self->{formatted} = [];
        #Stores for each fields the formatted label which depends on it
        $self->{dependencies} = {};

        $self->{parent} = $parent;
        $self->{lang} = $parent->{lang};
        $self->{options} = $options;
        $self->{layout} = $layout;
        $self->set_shadow_type('none');
        
        $self->{defaultImage} = $parent->{defaultImage};
        $self->{tooltips} = $parent->{tooltips};
        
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
    
    sub loadStyles
    {
        my ($self, $style) = @_;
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

        $self->{data} = $data;
        $self->{model} = $data->{model};
        $self->{fieldsInfo} = $data->{fieldsInfo};
        $self->{toDestroy} = [];
        foreach (@{$data->{fields}})
        {
            $self->{$_} = $self->createItem($data->{fieldsInfo}->{$_});
            push @{$self->{toDestroy}}, $self->{$_};
            $self->{$_.'Label'} = $self->createLabel($data->{fieldsInfo}->{$_}, $self->{withSeparator});
            push @{$self->{toDestroy}}, $self->{$_.'Label'};
        }
        $self->createSpecial;
        #$self->createAllLayout($self->{options});
        $self->{displayedValues} = {};
        $self->createLayout($self->{layout}, $self->{layoutBox});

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
                    foreach my $dependency(@{$self->{dependencies}->{$_}})
                    {
                        $parentsToHide{$dependency->{realParent}} = 0;
                    }
                }
                else
                {
                    $widget->hide;
                    $parentsToHide{$widget->{realParent}} = $widget->{realParent} if ! exists $parentsToHide{$widget->{realParent}};
                    foreach my $dependency(@{$self->{dependencies}->{$_}})
                    {
                        $dependency->hide;
                    }
                }
            }
        }

        foreach (keys %parentsToHide)
        {
            if ($parentsToHide{$_})
            {
                $parentsToHide{$_}->hide;
                $parentsToHide{$_}->{realParent}->hide
                    if ($parentsToHide{$_}->{realParent})
                    && ($parentsToHide{$_}->{realParent}->isa('Gtk2::Expander'));
            }
        }
        
        $self->setShowOptionForSpecials($show, $hasToShow);
    }

    sub setShowOptionForSpecials
    {
        my ($self, $show, $hasToShow) = @_;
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
        #
        foreach (@{$xml->{item}})
        {
            my $widget;
            my $box;
            my $isContainer = 0;

            if ($_->{type} eq 'formatted')
            {
                my $info = {};
                $info->{type} = 'short text';
                $info->{value} = $_->{name};
                $widget = $self->createItem($info);
                $widget->{format} = $_->{value};
                $widget->{name} = $_->{name};
                $self->{$_->{name}} = $widget;
                push @{$self->{formatted}}, $widget;
                while ($_->{value} =~ /%(.*?)%/g)
                {
                    push @{$self->{dependencies}->{$1}}, $widget;
                }
                $_->{for} = $widget->{name};
            }
            elsif ($_->{type} eq 'value')
            {
                $widget = $self->{$_->{for}};
                $widget->setWidth($_->{width}) if $_->{width};
                $widget->setHeight($_->{height}) if $_->{height};
                $self->{displayedValues}->{$_->{for}} = $_->{values} if $_->{values};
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
        my ($proto, $parent, $options, $layout) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent, $options, $layout);

        bless ($self, $class);

        $self->{withSeparator} = 0;
        $self->{colSpacing} = $self->{quarterMargin};
        $self->{rowSpacing} = $self->{quarterMargin};
        $self->loadStyles($options->panelStyle);

        $self->{inBox} = new Gtk2::VBox(0, 0);
        $self->{inBox}->set_border_width($self->{margin});
       
        $self->set_name('GCItemFrame');

        $self->{inBox} = new Gtk2::VBox(0, 0);
        my $hboxMargins = new Gtk2::HBox(0,0);
        $hboxMargins->pack_start($self->{inBox}, 1, 1, 50);
        $self->{mainBox} = new Gtk2::EventBox;
        $self->{mainBox}->modify_bg('normal', $self->{styles}->{page}->{bg});
        $self->{mainBox}->add($hboxMargins);

        my $realMain = new Gtk2::VBox(0,0);
        $realMain->pack_start($self->{mainBox},1,1,0);

        $self->{layoutBox} = $self->{inBox};

        $self->add($realMain);
        $self->show_all;


        $self->{warning} = new Gtk2::Label;
        
        $self->{infoBox}->pack_start($self->{warning},1,1,0);
        $self->{infoBox}->pack_start($self->{viewAllBox},1,1,0);
        $realMain->pack_start($self->{infoBox},1,1,0);

        return $self;
    }
    
    sub loadStyles
    {
        my ($self, $style) = @_;
        
        $self->{styles} = {};
        my $styleFile = $ENV{GCS_SHARE_DIR}.'/panels/'.$style;
        
        open STYLE, $styleFile;
        while (<STYLE>)
        {
            chomp;
            next if !$_;
            m/^(.*?)\s*=\s*(.*)$/;
            my $item = $1;
            (my $value = $2) =~ s/^"(.*?)"$/$1/;
            $item =~ /(.*?)(Bg|Color|Style)/;
            my $comp = $1;
            my $style = lc $2;
            $self->{styles}->{$comp}->{$style} = $value;
        }            
        close STYLE;
        foreach (keys %{$self->{styles}})
        {
            $self->{styles}->{$_}->{bg} = Gtk2::Gdk::Color->parse($self->{styles}->{$_}->{bg});
            $self->{styles}->{$_}->{style} = $self->{styles}->{$_}->{style}
                                           . " foreground='".$self->{styles}->{$_}->{color}."'";
        }
        #$self->{styles}->{invisible}->{}
    }
    
    sub deactivate
	{
        my $self = shift;
	}
   
#    sub setShowOption
#    {
#        my ($self, $show, $hasToShow) = @_;
#       
#        #return;
#       
#        return if ! $self->initShow($show, $hasToShow);
#
#         my %parentsToHide;
#        foreach (keys %{$show})
#        {
#            $self->{$_.'Label'}->hide if (! $show->{$_}) && ($self->{$_.'Label'});
#            my $widget = $self->{$_};
#            if ($widget)
#            {
#                if ($show->{$_})
#                {
#                    $parentsToHide{$widget->{realParent}} = 0;
#                }
#                else
#                {
#                    $widget->hide;
#                    $parentsToHide{$widget->{realParent}} = $widget->{realParent} if ! exists $parentsToHide{$widget->{realParent}};
#                }
#            }
#        }
#
#        foreach (keys %parentsToHide)
#        {
#            $parentsToHide{$_}->hide if $parentsToHide{$_};
#        }
#        return;
#
#        foreach (keys %{$show})
#        {
#            $self->{$_.'Label'}->hide if (! $show->{$_}) && ($self->{$_.'Label'});
#            $self->{$_}->hide if (! $show->{$_}) && ($self->{$_});
#            $self->{'scroll'.$_}->hide if (! $show->{$_}) && $self->{items}->{$_}->[6];
#        }
#
#        $self->{tables}->{history}->hide if (! $show->{history});
#
#        my $showExpander = 0;
#        my @children = $self->{tables}->{perso}->get_children;
#        foreach (@children)
#        {
#            next if $_->get_name =~ /^fillLabel/;
#            if ($_->visible)
#            {
#                $showExpander = 1;
#                last;
#            }
#        }
#        $self->{expanderPerso}->visible($showExpander);
#        
#        $showExpander = 0;
#        @children = $self->{tables}->{lending}->get_children;
#        foreach (@children)
#        {
#            next if $_->get_name =~ /^fillLabel/;
#            if ($_->visible)
#            {
#                $showExpander = 1;
#                last;
#            }
#        }
#        $self->{expanderLending}->visible($showExpander);
#    }

    sub getValues
    {
        my ($self, $field) = @_;
        
        return $self->{$field}->getValues;
                
    }
    
    sub selectTitle
    {
        my $self = shift;
    }

    sub setBorrowers
    {
        my ($self, $values) = @_;
    }

#    sub setHistory
#    {
#        my ($self, $values) = @_;
#    }

#    sub trailer
#    {
#        my $self = shift;
#
#        if (@_)
#        {
#            my $value = shift;
#            $self->{parent}->enablePlay($value ? 1 : 0);
#            $self->{trailerValue} = $value;
#        }
#        else
#        {
#            return $self->{trailerValue};
#        }
#    }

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

#    sub image
#    {
#        my $self = shift;
#
#        if (@_)
#        {
#            $self->{image}->setValue(shift);
#        }
#        else
#        {
#            return $self->{image}->getValue;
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

    sub createSpecial
    {
        my $self = shift;
    }
    
    sub createLabel
    {
        my ($self, $info) = @_;
        
        my $label = $self->{model}->getDisplayedText($info->{label});
        my $widget = new GCColorLabel($self->{styles}->{label}->{bg});
        $widget->set_selectable(0);
        $widget->set_alignment(0,0.5);
        $widget->set_padding(5,5);
        $widget->set_justify('fill');
        $widget->set_markup("<span ".$self->{styles}->{label}->{style}.">".$label.'</span>');
        return $widget;
    }
    
    sub setWidgetStyle
    {
        my ($self, $widget, $name, $style) = @_;
        $self->{style}->{$name} = $style;
        if ($self->{styles}->{$style}->{bg})
        {
            $widget->modify_bg('normal', $self->{styles}->{$style}->{bg});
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
            $widget = new GCColorText($self->{styles}->{field}->{bg}, $info->{height});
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
            # See GCColorLabel constructor for the meaning of listType;
            my $listType = 0;
            if ($info->{type} eq 'single list')
            {
                $self->{prepare}->{$info->{value}} = 'prepareSingleList';
                $listType = 1;
            }
            elsif ($info->{type} eq 'double list')
            {
                $self->{prepare}->{$info->{value}} = 'prepareDoubleList';
                $listType = 2;
            }
            elsif ($info->{value} eq $self->{data}->{borrowerField})
            {
                $self->{prepare}->{$info->{value}} = 'prepareBorrower';
            }
            $widget = new GCColorLabel($self->{styles}->{field}->{bg}, $listType);
            $widget->set_alignment(0,0.5);
            $self->{style}->{$info->{value}} = 'field';
            $widget->set_selectable(0);
            $widget->set_padding(5,5);
            $widget->set_justify('fill');
        }
        
        return $widget;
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
    
    sub prepareBorrower
    {
        my ($self, $value) = @_;

        $value = $self->{lang}->{PanelNobody} if $value eq 'none';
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

            if ($self->{fieldsInfo}->{$name}->{type} eq 'image')
            {
                $self->{$name}->setValue($text);
                return;
            }

            if (my $func = $self->{prepare}->{$name})
            {
                $text = $self->$func($text);
            }
            $text = ' ' if ! defined $text;
            if ($self->{displayedValues}->{$name})
            {
                $text = $self->{model}->getDisplayedValue($self->{displayedValues}->{$name}, $text);
            }

#            if ($self->{items}->{$name}->[6])
#            {
                $Text::Wrap::columns = 100;
                $text =  wrap('', '', $text);
#            }
            
            $self->{$name}->setMarkup("<span ".
                                       $self->{styles}->{$self->{style}->{$name}}->{style}.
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
        my ($proto, $parent, $options, $layout) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent, $options, $layout);

        bless ($self, $class);

        $self->{withSeparator} = 1;
        $self->{colSpacing} = $self->{margin};
        $self->{rowSpacing} = $self->{halfMargin};

        $self->{mainBox} = new Gtk2::VBox(0, 0);
        $self->{mainBox}->set_border_width($self->{margin});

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
        $self->{layoutBox} = $self->{mainBox};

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
    
    sub setShowOptionForSpecials
    {
        my ($self, $show, $hasToShow) = @_;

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

#    sub createAllLayout
#    {
#        my ($self, $options) = @_;
#        
#        $self->createLayout($self->{layout}, $self->{mainBox});
#        
##        if ($options->order == 0)
##        {
##            $self->createLayout($self->{model}->{panels}->{form}, $self->{mainBox});
##        }
##        elsif ($options->order == 1)
##        {
##            $self->createLayout($self->{model}->{panels}->{form}, $self->{mainBox}, undef, 1);
##        }
##        elsif ($options->order == 2)
##        {
##            $self->createLayout($self->{model}->{panels}->{compact}, $self->{mainBox});
##        }
#    }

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
