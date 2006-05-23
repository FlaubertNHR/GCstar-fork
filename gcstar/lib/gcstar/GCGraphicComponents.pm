package GCGraphicComponents;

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

use strict;

{
    package GCShortText;
    
    use base "Gtk2::Entry";
    
    sub new
    {
        my ($proto) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new;

        bless ($self, $class);
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub getValue
    {
        my $self = shift;
        return $self->get_text;
    }
    
    sub setValue
    {
        my ($self, $value) = @_;
        $self->set_text($value);
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }
    
    sub setWidth
    {
        my ($self, $value) = @_;
        $self->set_width_chars($value);
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->can_focus(!$locked);
    }
}

{
    package GCLongText;
    
    use base "Gtk2::ScrolledWindow";
    
    sub new
    {
        my ($proto) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new;
    
        $self->{text} = new Gtk2::TextView;
        $self->{text}->set_editable(1);
        $self->{text}->set_wrap_mode('word');
        $self->set_border_width(0);
        $self->set_shadow_type('in');
        $self->set_policy('automatic', 'automatic');
        #$self->set_size_request(-1,80);
        $self->add($self->{text});

        bless ($self, $class);
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub getValue
    {
        my $self = shift;
        my $buffer = $self->{text}->get_buffer;
        my $text = $buffer->get_text($buffer->get_start_iter,
                   $buffer->get_end_iter, 1);
        #$text =~s/\n/<br\/>/g;
        return $text;
    }
    
    sub setValue
    {
        my ($self, $text) = @_;
        #$text =~s/<br\/>/\n/g;
        $self->{text}->get_buffer->set_text($text);
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->{text}->can_focus(!$locked);
    }
    
    sub setHeight
    {
        my ($self, $height) = @_;
        
        # TODO Change height
    }
}

{
    package GCHistoryText;
    
    use base "Gtk2::Combo";
    
    sub new
    {
        my ($proto) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new;

        $self->{history} = {'' => 1};

        bless ($self, $class);
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub getValue
    {
        my $self = shift;
        my @children = $self->get_children;
        return $children[0]->get_text if $children[0];
    }
    
    sub setValue
    {
        my ($self, $text) = @_;
        my @children = $self->get_children;
        $children[0]->set_text($text);
    }

    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }
    
    sub setWidth
    {
        my ($self, $value) = @_;
        ($self->get_children)[0]->set_width_chars($value);
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        ($self->get_children)[0]->can_focus(!$locked);
        ($self->get_children)[1]->set_sensitive(!$locked);
    }
    
    sub addHistory
    {
        my $self = shift;
        my $value = (scalar @_) ? shift : $self->getValue;
        $value = ucfirst $value;
        if (!exists $self->{history}->{$value})
        {
            my $previousValue = $self->getValue;
            $self->{history}->{$value} = 1;
            $self->set_popdown_strings(sort keys %{$self->{history}});
            $self->setValue($previousValue);
        }
    }
    
    sub getValues
    {
        my $self = shift;
        my @array = sort keys %{$self->{history}};
        return \@array;
    }

    sub setValues
    {
        my ($self, $values) = @_;
        
        use GCUtils;
        $self->{history} = {};
        my $previousValue = $self->getValue;
        $self->set_popdown_strings(@$values);
        $self->setValue($previousValue);
        $self->{history}->{$_} = 1 foreach (@$values);
    }
}

{
    package GCNumeric;
    
    use base "Gtk2::SpinButton";
    
    sub new
    {
        my ($proto, $default, $min, $max) = @_;
        my $class = ref($proto) || $proto;
    
        my $adj = Gtk2::Adjustment->new($default, $min, $max, 1, 1, 0) ;
        my $self = $class->SUPER::new($adj, 0, 0);
        $self->{default} = $default;
        $self->set_numeric(1);

        bless ($self, $class);
        return $self;
    }

    sub isEmpty
    {
        my $self = shift;
        
        return $self->get_text eq '';
    }

    sub getValue
    {
        my $self = shift;
        return $self->get_text;
    }

    sub setValue
    {
        my ($self, $text) = @_;
        $self->set_value($text);
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue($self->{default});
    }
    
    sub setWidth
    {
        my ($self, $value) = @_;
        $self->set_width_chars($value);
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->can_focus(!$locked);
        my $step = ($locked ? 0 : 1);
        $self->set_increments($step, $step);
    }
}

{
    package GCRange;
    
    use base "Gtk2::HBox";
    
    sub new
    {
        my ($proto, $type, $lang, $min, $max) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new;
        bless ($self, $class);

        if ($type eq 'text')
        {
            $self->{from} = new GCShortText;
            $self->{to} = new GCShortText;
        }
        else
        {
            $self->{from} = new GCNumeric($min, $max);
            $self->{to} = new GCNumeric($min, $max);
        }
        $self->pack_start(Gtk2::Label->new($lang->{PanelFrom}), 0, 0, 12);
        $self->pack_start($self->{from}, 1, 1, 0);
        $self->pack_start(Gtk2::Label->new($lang->{PanelTo}), 0, 0, 12);
        $self->pack_start($self->{to}, 1, 1, 0);
        
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub getValue
    {
        my $self = shift;
        return $self->{from}->getValue.';'.$self->{to}->getValue;
    }
    
    sub setValue
    {
        my ($self, $value) = @_;
        my @values = split m/;/, $value;
        $self->{from}->setValue($values[0]);
        $self->{to}->setValue($values[0]);
    }
    
    sub setWidth
    {
        my ($self, $value) = @_;
        $self->{from}->setWidth($value / 2);
        $self->{to}->setWidth($value / 2);
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->{from}->lock(!$locked);
        $self->{to}->lock(!$locked);
    }
    
    sub signal_connect
    {
        my $self = shift;
        $self->{from}->signal_connect(@_);
        $self->{to}->signal_connect(@_);
    }
    
    sub AUTOLOAD
    {
        my $self = shift;
        my $name = our $AUTOLOAD;
        return if $name =~ /::DESTROY$/;
        $name =~ s/.*?::(.*)/$1/;
        $self->{from}->$name(@_);
        $self->{to}->$name(@_);
    }
}

{
    package GCDate;
    
    use base "Gtk2::HBox";
    
    sub selectValue
    {
        my $self = shift;
        $self->{dialog} = new GCDateSelectionDialog($self->{parent}->{parent})
            if ! $self->{dialog};
        $self->{dialog}->date($self->{entry}->get_text);
        if ($self->{dialog}->show)
        {
            $self->{entry}->set_text($self->{dialog}->date);
        }
        $self->{parent}->showMe;
    }

    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new;
        bless ($self, $class);
        $self->{parent} = $parent;
        $self->{entry} = Gtk2::Entry->new_with_max_length(10);
        $self->{entry}->set_width_chars(12);
        $self->{button} = new Gtk2::Button($parent->{lang}->{PanelDateSelect});
        $self->{button}->signal_connect('clicked' => sub {
            $self->selectValue;
        });
        $self->pack_start($self->{entry}, 1, 1, 0);
        $self->pack_start($self->{button}, 1, 1, 0);

        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub getValue
    {
        my $self = shift;
        return $self->{entry}->get_text;
    }

    sub setValue
    {
        my ($self, $text) = @_;
        $self->{entry}->set_text($text);
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }

    sub setWidth
    {
        my ($self, $value) = @_;
        $self->set_width_chars($value);
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->{entry}->can_focus(!$locked);
        $self->{button}->set_sensitive(!$locked);
    }
}

{
    package GCFile;
    
    use base "Gtk2::HBox";
    use File::Basename;

    sub selectValue
    {
		my $self = shift;

        my $dialog = $self->getDialog;
		$dialog->set_filename($self->getValue);
		my $response = $dialog->run;
		if ($response eq 'ok')
		{
	        $self->setValue($dialog->get_filename);
        }
        $dialog->hide;
        $self->{parent}->showMe;
    }
    
    sub setPatternFilter
    {
        my ($self, $patterns) = @_;
        
        $self->getDialog->set_pattern_filter($patterns);
    }
    
    sub getDialog
    {
        my $self = shift;
    
        if (! $self->{dialog})
        {
            $self->{dialog} = GCFileChooserDialog->new($self->{title},
                                                       $self->{parent}->{parent},
                                                       $self->{type},
                                                       $self->{withFilter});
        }
        return $self->{dialog};
    }
    
    sub setType
    {
        my ($self, $type, $withFilter) = @_;
        
        if (($type != $self->{type}) || ($withFilter != $self->{withFilter}))
        {
            $self->{dialog}->destroy;
            $self->{dialog} = undef;
            $self->{type} = $type;
            $self->{withFilter} = $withFilter;
        }
    }
    
    sub new
    {
        my ($proto, $parent, $title, $type, $withFilter) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new;
        bless ($self, $class);
        $self->{parent} = $parent;
 
        $title = $self->{parent}->{lang}->{PanelTrailerTitle} if !$title;
        $self->{title} = $title;
        $type = 'open' if !$type;
        $self->{type} = $type;
        $withFilter = 0 if !$withFilter;
        $self->{withFilter} = $withFilter;

        $self->{entry} = Gtk2::Entry->new;
        $self->{button} = Gtk2::Button->new_from_stock('gtk-open');
        $self->{button}->signal_connect('clicked' => sub {
            $self->selectValue;
        });
        $self->pack_start($self->{entry}, 1, 1, 0);
        $self->pack_start($self->{button}, 0, 0, 0);

        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub getValue
    {
        my $self = shift;
        return $self->{entry}->get_text;
    }

    sub setValue
    {
        my ($self, $text) = @_;
        $self->{entry}->set_text($text);
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }

    sub setWidth
    {
        my ($self, $value) = @_;
        $self->{entry}->set_width_chars($value);
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->{entry}->can_focus(!$locked);
        $self->{button}->set_sensitive(!$locked);
    }
}

{
    package GCButton;
    
    use base "Gtk2::Button";
    
    sub new
    {
        my ($proto, $label) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new($label);

        bless ($self, $class);
        return $self;
    }
    
    sub newFromStock
    {
        my ($proto, $stock, $nolabel, $label) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new_from_stock($stock);
        
        if ($nolabel)
        {
            my $tmpWidget = $self;
            $tmpWidget = $tmpWidget->child while ! $tmpWidget->isa('Gtk2::HBox');
            ($tmpWidget->get_children)[1]->destroy;
        }
        elsif ($label)
        {
            my $tmpWidget = $self;
            $tmpWidget = $tmpWidget->child while ! $tmpWidget->isa('Gtk2::HBox');
            ($tmpWidget->get_children)[1]->set_label($label);        
        }

        bless ($self, $class);
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return 0;
    }
    
    sub getValue
    {
        my $self = shift;
    }
    
    sub setValue
    {
        my ($self, $value) = @_;
        
        return $value;
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->set_sensitive(!$locked);
    }
    
    sub setWidth
    {
        my ($self, $value) = @_;
        $self->set_size_request($value, -1);
    }
}

{
    package GCUrlButton;
    
    use base "GCButton";
    
    sub new
    {
        my ($proto, $label, $opener) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new($label);

        $self->signal_connect('clicked' => sub {
            $opener->launch($self->{url}, 'url');
        });

        bless ($self, $class);
        return $self;
    }
        
    sub getValue
    {
        my $self = shift;
        
        return $self->{url};
    }
    
    sub setValue
    {
        my ($self, $value) = @_;
        
        $self->{url} = $value;
        $self->lock(!$self->{url});
    }
}

{
    package GCCheckBox;
    
    use base "Gtk2::CheckButton";
    
    sub new
    {
        my ($proto, $label) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new($label);

        bless ($self, $class);
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return 0;
    }
    
    sub getValue
    {
        my $self = shift;
        return 1 if ($self->get_active);
        return 0;
    }
    
    sub setValue
    {
        my ($self, $value) = @_;
        $self->set_active($value);
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue(0);
    }

    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->set_sensitive(!$locked);
    }
}

{
    package GCCheckBoxWithIgnore;
    
    use base "Gtk2::HBox";
    
    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new(0,0);
        bless ($self, $class);
        
        $self->{check}->[0] = new  Gtk2::RadioButton(undef,$parent->{lang}->{CheckUndef});
        $self->{group} = $self->{check}->[0]->get_group;
        $self->{check}->[1] = new  Gtk2::RadioButton($self->{group},$parent->{lang}->{CheckNo});
        $self->{check}->[2] = new  Gtk2::RadioButton($self->{group},$parent->{lang}->{CheckYes});
        
        $self->pack_start($self->{check}->[0], 0, 0, 10);
        $self->pack_start($self->{check}->[1], 0, 0, 10);
        $self->pack_start($self->{check}->[2], 0, 0, 10);
        
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->{check}->[0]->get_active;
    }
    
    sub getValue
    {
        my $self = shift;
        my $i = 0;
        foreach (@{$self->{check}})
        {
            last if $self->{check}->[$i]->get_active;
            $i++;
        }
        $i--;
        return $i;
    }
    
    sub setValue
    {
        my ($self, $value) = @_;
        $self->{check}->[$value + 1]->set_active(1);
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue(-1);
    }

    sub lock
    {
        my ($self, $locked) = @_;

        $self->set_sensitive(!$locked);
    }
}

{
    package GCMultipleList;
    
    use base "Gtk2::HBox";
    
    sub new
    {
        my ($proto, $number, $labels, $readonly) = @_;
        my $class = ref($proto) || $proto;
    
        my $self = $class->SUPER::new(0,0);

        $self->{number} = $number;
        $self->{readonly} = $readonly;

		my $hboxActions = new Gtk2::HBox(0,0);

        my @histories;
        my @listColumns;
        my $i;
        for $i (0..($number - 1))
        {
            push @histories, {'' => 1};
            push @listColumns, ($labels->[$i] => 'text');
            next if $readonly;
            $self->{entries}->[$i] = GCHistoryText->new;
            $self->{entries}->[$i]->setWidth(12);
            $hboxActions->pack_start($self->{entries}->[$i], 0, 0, 6);
        }

        $self->{histories} = [\@histories];

        $self->{box} = new Gtk2::VBox(0,0);
        $self->{list} = new Gtk2::SimpleList(@listColumns);
        for $i (0..($number - 1))
        {
            $self->{list}->get_column($i)->set_resizable(1);
        }
        my $scroll = new Gtk2::ScrolledWindow;
        $scroll->set_policy ('automatic', 'automatic');
        $scroll->set_shadow_type('etched-in');
        $scroll->set_size_request(-1, 120);
        $scroll->add($self->{list});
        $self->{box}->pack_start($scroll, 1, 1, 2);
        if (!$readonly)
        {
            $self->{addButton} = GCButton->newFromStock('gtk-add', 1);
            $self->{addButton}->signal_connect('clicked' => sub {
                $self->addValues;
            });
            $self->{removeButton} = GCButton->newFromStock('gtk-remove', 1);
            $hboxActions->pack_start($self->{addButton}, 0, 0, 6);
            $hboxActions->pack_start($self->{removeButton}, 0, 0, 6);
            $self->{box}->pack_start($hboxActions, 1, 1, 6);
        }
        else
        {
            $self->{removeButton} = GCButton->newFromStock('gtk-remove', 0);
            $self->{clearButton} = GCButton->newFromStock('gtk-clear', 0);
            $hboxActions->pack_start($self->{removeButton}, 1, 0, 6);
            $hboxActions->pack_start($self->{clearButton}, 1, 0, 6);
            $self->{box}->pack_start($hboxActions, 0, 0, 6);
        }

        $self->{removeButton}->signal_connect('clicked' => sub {
            my @idx = $self->{list}->get_selected_indices;
            my $selected = $idx[0];
            splice @{$self->{list}->{data}}, $selected, 1;
            $selected-- if ($selected >= scalar(@{$self->{list}->{data}}));
            $selected = 0 if $selected < 0 ;
            $self->{list}->select($selected);
        });

        $self->pack_start($self->{box},1,$self->{readonly},0);

        bless ($self, $class);
        return $self;
    }

    sub addValues
    {
        my ($self, @values) = @_;
        if (!$self->{readonly})
        {
            for my $i (0..($self->{number} - 1))
            {
                $values[$i] = $self->{entries}->[$i]->getValue if !$values[$i];
                $self->{entries}->[$i]->addHistory($values[$i]);
                $self->{entries}->[$i]->clear;
            }
        }
        push @{$self->{list}->{data}}, \@values;
    }

    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub getValue
    {
        my $self = shift;
        my $result = '';

        foreach (@{$self->{list}->{data}})
        {
            foreach my $value(@{$_})
            {
                $result .= $value.';'
            }
            $result =~ s/;$/,/;
        }

        $result =~ s/,$//;
        
        my $formated = shift;
        if ($formated)
        {
            $result =~ s/;(.*?)(,|$)/$2/g;
            $result =~ s/,([^ ])/, $1/g;
        }
        
        return $result;
    }
    
    sub setValue
    {
        my ($self, $value) = @_;

        @{$self->{list}->{data}} = ();
        my @values = split m/,/, $value;
        foreach (@values)
        {
            my @items = split m/;/;
            push @{$self->{list}->{data}}, \@items;
        }
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
        return if $self->{readonly};
        $self->{addButton}->set_sensitive(!$locked);
        $self->{removeButton}->set_sensitive(!$locked);
        foreach (@{$self->{entries}})
        {
            $_->lock($locked);
        }
    }

    sub addHistory
    {
        my $self = shift;
        return if $self->{readonly};
        my $value = (scalar @_) ? shift : $self->getValue;
        my @values = split /,/, $value;

        foreach (@values)
        {
            my @items = split m/;/;
            my $i = 0;
            foreach my $item(@items)
            {
                $self->{entries}->[$i]->addHistory($item);
                $i++;
            }
        }
    }

    sub getValues
    {
        my $self = shift;
        return [] if $self->{readonly};
        my @array;
        foreach (@{$self->{entries}})
        {
            push @array, $_->getValues;
        }
        # = sort keys %{$self->{history}};
        return \@array;
    }
    
    sub setValues
    {
        my ($self, $values) = @_;
        return if $self->{readonly};
        my $i = 0;
        foreach (@$values)
        {
            $self->{entries}->[$i]->setValues($_);
            $i++;
        }
    }
}


{
    package GCItemImage;
    
    use base "Gtk2::Image";
    use File::Spec;
    use File::Basename;
    
    sub new
    {
        my ($proto, $options, $defaultImage, $fixedSize, $width, $height) = @_;
        my $class = ref($proto) || $proto;
        my $self  = Gtk2::Image->new_from_file($defaultImage);
        $self->{options} = $options;
        $self->{defaultImage} = $defaultImage;
        $self->{displayedImage} = '';
        $self->{fixedSize} = $fixedSize;
        bless ($self, $class);
        if ($width && $height)
        {
            $self->{width} = $width;
            $self->{height} = $height;
        }
        else
        {
            $self->{width} = 120;
            $self->{height} = 160;
        }
        return $self;
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub setValue
    {
        my ($self, $displayedImage) = @_;
        $self->{displayedImage} = $displayedImage;
        
        $displayedImage = GCUtils::getDisplayedImage($displayedImage,
                                                     $self->{defaultImage},
                                                     $self->{options}->file);
        my $pixbuf;
        eval
        {
            $pixbuf = Gtk2::Gdk::Pixbuf->new_from_file($displayedImage);
        };
        if ($@)
        {
            $pixbuf = Gtk2::Gdk::Pixbuf->new_from_file($self->{defaultImage});
        }
        $pixbuf = GCUtils::scaleMaxPixbuf($pixbuf, $self->{width}, $self->{height});
        $self->set_from_pixbuf($pixbuf);
        $self->set_size_request($self->{width}, $self->{height}) if $self->{fixedSize};
    }
    
    sub getValue
    {
        my $self = shift;
        return $self->{displayedImage};
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    }
}

{
    package GCImageButton;

    use base "Gtk2::Button";
    
    sub clearImage
    {
		my $self = shift;

        my $imagePrefix = $self->{mainParent}->{imagePrefix};
        if ($self->{imageFile} =~ /(\/|\\)$imagePrefix[0-9]*\./)
        {
            $self->{mainParent}->{items}->markToBeRemoved($self->{imageFile});
        }
        $self->setValueWithParent('');
    }

    sub changeImage
    {
		my ($self, $fileName) = @_;

        return 0 if $self->{locked};

        if (!$fileName)
        {
            if (! $self->{imageDialog})
            {
                $self->{imageDialog} = GCFileChooserDialog->new($self->{parent}->{lang}->{PanelImageTitle}, $self->{mainParent}, 'open');
                $self->{imageDialog}->setWithImagePreview(1);    
            }
        
            $self->{imageDialog}->set_filename($self->getValue);
            my $response = $self->{imageDialog}->run;
            $self->{imageDialog}->hide;
            $self->{parent}->showMe;
            if ($response eq 'ok')
            {
                $fileName = $self->{imageDialog}->get_filename;
            }
            else
            {
                return;
            }
        }

    	if ($fileName ne $self->{imageFile})
        {
            my $imagePrefix = $self->{mainParent}->{imagePrefix};
            if ($self->{imageFile} =~ /(\/|\\)$imagePrefix[0-9]*\./)
            {
                $self->{mainParent}->{items}->markToBeRemoved($self->{imageFile});
            }
        }
        my $image = $self->{mainParent}->transformPicturePath($fileName);
        $self->setValueWithParent($image);
    }
    
    sub isEmpty
    {
        my $self = shift;
        
        return $self->getValue eq '';
    }
    
    sub setValue
    {
        my ($self, $value) = @_;
        $self->{img}->setValue($value);
    }

    sub setValueWithParent
    {
        my ($self, $value) = @_;
        if ($self->{isCover})
        {
            my $previous = $self->{parent}->getAsHash;
            $self->setValue($value);
            my $new = $self->{parent}->getAsHash;
            $self->{mainParent}->{itemsList}->changeCurrent($previous, $new);
        }
        else
        {
            $self->setValue($value);
        }
    }

    sub getValue
    {
        my $self = shift;
        use GCUtils;
        return $self->{img}->getValue;
    }
    
    sub clear
    {
        my $self = shift;
        $self->setValue('');
    }

    sub new
    {
        my ($proto, $parent, $img, $isCover) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new;
        bless ($self, $class);

        $self->add($img);
        $self->{img} = $img;
        $self->set_size_request(130,170);
        
        # True if this is the cover used in image mode
        $self->{isCover} = $isCover;

        $self->{parent} = $parent;
        $self->{mainParent} = $parent->{parent};
        $self->{tooltips} = $parent->{parent}->{tooltips};

        $self->{tooltips}->set_tip($self, $parent->{lang}->{PanelImageTip});
        $self->{imgContext} = new Gtk2::Menu;
        $self->{imgContext}->append(Gtk2::TearoffMenuItem->new());
        $self->{itemOpen} = Gtk2::ImageMenuItem->new_from_stock('gtk-open',undef);
        $self->{itemOpen}->signal_connect("activate" , sub {
            $self->changeImage;
        });
        $self->{imgContext}->append($self->{itemOpen});
        $self->{itemShow} = Gtk2::ImageMenuItem->new_from_stock('gtk-zoom-100',undef);
        $self->{itemShow}->signal_connect("activate" , sub {
            $self->showImage;
        });
        $self->{imgContext}->append($self->{itemShow});
        $self->{itemClear} = Gtk2::ImageMenuItem->new_from_stock('gtk-clear',undef);
        $self->{itemClear}->signal_connect("activate" , sub {
            $self->clearImage;
        });
        $self->{imgContext}->append($self->{itemClear});        
        $self->{imgContext}->show_all;
        $self->signal_connect('clicked' => sub {
            $self->changeImage
        });
        $self->signal_connect('button_press_event' => sub {
            my ($widget, $event) = @_;
            return 0 if $event->button ne 3;
            $self->{imgContext}->popup(undef, undef, undef, undef, $event->button, $event->time);
            return 0;
        });

        #Drag and drop a picture on a button
        $self->drag_dest_set('all', ['copy','private','default','move','link','ask']);
        my $target_list = Gtk2::TargetList->new();
        my $atom1 = Gtk2::Gdk::Atom->new('text/uri-list');
        $target_list->add($atom1, 0, 0);
        if ($^O =~ /win32/i)
        {
            my $atom2 = Gtk2::Gdk::Atom->new('DROPFILES_DND');
            $target_list->add($atom2, 0, 0);
        }
        $self->drag_dest_set_target_list($target_list);
        $self->signal_connect(drag_data_received => sub {
            my ($widget, $context, $widget_x, $widget_y, $data, $info,$time) = @_;        
            my @files = split /\n/, $data->data;
            (my $fileName = $files[0]) =~ s/^file:\/\/\/?(.*)\W*$/$1/;
            $fileName =~ s/.$//ms;
            $self->changeImage($fileName);
        });

        return $self;
    }
    
    sub lock
    {
        my ($self, $locked) = @_;
    
        $self->{locked} = $locked;
        for my $menu('Open', 'Clear')
        {
            $self->{'item'.$menu}->set_sensitive(!$locked);
        }		
    }
    
    sub showImage
    {
        my $self = shift;
        $self->{mainParent}->launch($self->getValue, 'image');
    }
}

{
    package GCMenuList;
    use base "Gtk2::OptionMenu";

    sub isEmpty
    {
        my $self = shift;
        
        my $idx = $self->get_history;
        $idx-- if $idx >= $self->{separatorPosition};
        $idx = 0 if $idx < 0;
        return $self->{'values'}->[$idx]->{displayed} eq '';
    }
    
    sub getValue
    {
        my $self = shift;

        my $result = 0;

        my $idx = $self->get_history;
        $idx-- if $idx >= $self->{separatorPosition};
        $result = $self->{'values'}->[$idx]->{value} if $idx > -1;
        return $result;
    }

    sub setValue
    {
        my ($self, $value) = @_;

        $value = 0 if !$value;

        my $i = 0;
        if ($value)
        {
    		foreach (@{$self->{'values'}})
            {
                last if $_->{value} eq $value;
                $i++ if $i == $self->{separatorPosition};
                $i++;
            }
        }
        $i-- if ($self->{default} == -1) && ($i >= $self->{count});
        $self->set_history($i);
    }

    sub clear
    {
        my $self = shift;
        $self->set_history(0);
    }

    sub lock
    {
        my ($self, $locked) = @_;
        
        $self->set_sensitive(!$locked);
    }
    
    sub getValues
    {
        my $self = shift;
        
        my @values;
        return $self->{values};
    }
    
    sub setValues
    {
        my ($self, $values, $separatorPosition) = @_;
        
        $self->{values} = $values;
        #$self->{textValues} = [];
        $self->{separatorPosition} = $separatorPosition || 9999;
 
        if ($self->{menu})
        {
            $self->remove_menu;
            $self->{menu}->destroy;
        }
        
		$self->{menu} = new Gtk2::Menu();
        my $i = 0;
		foreach (@$values)
		{
            if ($i == $self->{separatorPosition})
            {
                $self->{menu}->append(Gtk2::SeparatorMenuItem->new);
                $i++;
            }
            #push @{$self->{textValues}}, $_->{displayed};
		    my $item = Gtk2::MenuItem->new_with_label($_->{displayed});
		    $self->{menu}->append($item);
		    $i++;
		}

        $self->{count} = $i;
        $self->set_menu($self->{menu});
        $self->{menu}->show_all;
    }
    
    sub setLastForDefault
    {
        my $self = shift;
        $self->{default} = -1;
    }
    
    sub new
    {
        my ($proto, $values, $separatorPosition) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new;

        bless ($self, $class);

        $self->setValues($values, $separatorPosition) if $values;
        $self->{default} = 0;
        
        return $self;
    }
}


{
    package GCColorLabel;
    
    use base "Gtk2::EventBox";

    sub new
    {
        my ($proto, $color, $listType) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new;

        bless ($self, $class);
    
        $self->modify_bg('normal', $color);
        $self->{label} = Gtk2::Label->new;
        $self->{label}->show;
        $self->{hboxFill} = new Gtk2::HBox(0,0);
        $self->{hboxFill}->pack_start($self->{label},1,1,0);
        $self->add($self->{hboxFill});

        $self->{history1} = {'' => 1};
        $self->{history2} = {'' => 1};

        # listType contains the type of the original field:
        #   0: No list
        #   1: Single list
        #   2: Double list
        $self->{listType} = $listType;

        return $self;
    }

    sub setMarkup
    {
        my ($self, $text) = @_;
        
        $text =~ s/&/&amp;/g;
        $self->{label}->set_markup($text);
    }

    sub getValue
    {
        my $self = shift;

        (my $label = $self->{label}->get_label) =~ s/<.*?>(.*?)<\/.*?>/$1/g;
        return $label;
    }
    
    sub setBgColor
    {
        my ($self, $color) = @_;
        $self->modify_bg('normal', $color);
    }

    sub addHistory
    {
        my $self = shift;
        my $value = shift;
        
        if ($self->{listType} <= 1)
        {
            my @values;
            push @values, $value if $self->{listType} == 0;
            @values = split m/,/, $value if $self->{listType} == 1;
            foreach my $item(@values)
            {
                $self->{history1}->{ucfirst $item} = 1;
            }
        }
        elsif ($self->{listType} == 2)
        {
            my @values = split m/,/, $value;
            foreach (@values)
            {
                my @items = split m/;/, $_;
                $self->{history1}->{ucfirst $items[0]} = 1;
                $self->{history2}->{ucfirst $items[1]} = 1;
            }
        }
    }

    sub getValues
    {
        my $self = shift;
        my @array;
        
        
        if ($self->{listType} < 1)
        {
            @array = sort keys %{$self->{history1}};
        }
        else
        {
            my @array1 = sort keys %{$self->{history1}};
            push @array, \@array1;
            if ($self->{listType} == 2)
            {
                my @array2 = sort keys %{$self->{history2}};
                push @array, \@array2;
            }
        }
        return \@array;
    }

    sub setValues
    {
        my ($self, $values) = @_;
        if ($self->{listType} < 1)
        {
            $self->{history1} = {};
            $self->{history1}->{$_} = 1 foreach (@$values);
        }
        else
        {
            $self->{history1} = {};
            $self->{history1}->{$_} = 1 foreach (@{$values->[0]});
            if ($self->{listType} == 2)
            {
                $self->{history2} = {};
                $self->{history2}->{$_} = 1 foreach (@{$values->[1]});
            }
        }
    }
    sub set_justify
    {
        my ($self, $value) = @_;
        $self->{label}->set_justify($value);
        $self->{label}->set_alignment(0.5,0) if $value eq 'center';
        $self->{label}->set_alignment(1,0) if $value eq 'right';
    }
    
    sub AUTOLOAD
    {
        my $self = shift;
        my $name = our $AUTOLOAD;
        return if $name =~ /::DESTROY$/;
        $name =~ s/.*?::(.*)/$1/;
        $self->{label}->$name(@_);
    }
}

{
    package GCColorTable;
    
    use base "Gtk2::Table";

    sub new
    {
        my ($proto, $columns, $labels, $headerStyle, $contentStyle, $topHeader) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new(1, $columns);

        bless ($self, $class);

        $self->set_col_spacings(3);
        $self->set_row_spacings(3);
        $self->{number} = $columns;
        $self->{style} = $contentStyle;
        $self->{firstRow} = 0;
        if ($topHeader)
        {
            $self->{firstRow}++;
            my $top = new GCColorLabel($headerStyle->{bg});
            $top->set_padding(6,6);
            $top->setMarkup('<span '.$headerStyle->{style}.'>'.$topHeader.'</span>');
            $self->attach($top, 0, $columns, 0, 1, ['expand', 'fill'], 'fill', 0, 0);            
        }
        my $i;
        for $i(0..($columns - 1))
        {
            my $header = new GCColorLabel($headerStyle->{bg});
            $header->set_padding(6,6);
            $header->setMarkup('<span '.$headerStyle->{style}.'>'.$labels->[$i].'</span>');
            $self->attach($header, $i, $i + 1, $self->{firstRow}, $self->{firstRow} + 1, ['expand', 'fill'], 'fill', 0, 0);
        }
        $self->{firstRow}++;

        return $self;
    }

    sub setValue
    {
        my ($self, $text) = @_;
        $self->{value} = $text;
 
        foreach (@{$self->{labels}})
        {
            $self->remove($_);
            $_->destroy;
        }

        $self->{labels} = [];
        my @lines = split m/,/, $text;
        if ($#lines < 0)
        {
            $self->hide_all;
            return;
        }
        my $i = $self->{firstRow};
        $self->resize($#lines + 1 + $self->{firstRow}, $self->{number});
        foreach (@lines)
        {
            my @cols = split m/;/, $_;
            my $j = 0;
            for my $col(@cols)
            {
                my $label = new GCColorLabel($self->{style}->{bg});
                $label->set_padding(6,6);
                $label->setMarkup('<span '.$self->{style}->{style}.'>'.$col.'</span>');
                $self->attach($label, $j, $j + 1, $i, $i + 1, ['expand', 'fill'], 'fill', 0, 0);
                push @{$self->{labels}}, $label;
                $j++;
            }
            $i++;
        }
        $self->show_all;
    }

    sub getValue
    {
        my $self = shift;
        return $self->{value};
    }
    
    sub setBgColor
    {
        my ($self, $color) = @_;
        return;
    }

    sub addHistory
    {
        my ($self, $value) = @_;
        return;
    }

    sub getValues
    {
        my $self = shift;
        return;
    }

    sub setValues
    {
        my ($self, $values) = @_;
        return;
    }
    sub set_justify
    {
        my ($self, $value) = @_;
        return;
    }
    
#    sub AUTOLOAD
#    {
#        my $self = shift;
#        return;
#        my $name = our $AUTOLOAD;
#        return if $name =~ /::DESTROY$/;
#        $name =~ s/.*?::(.*)/$1/;
#        $self->{label}->$name(@_);
#    }
}

{
    package GCColorText;

    use base "Gtk2::ScrolledWindow";

    sub new
    {
        my ($proto, $color, $height) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new;

        bless ($self, $class);

        $self->{label} = new GCColorLabel($color);
        $self->set_border_width(0);
        $self->set_shadow_type('none');
        $self->set_policy('automatic', 'automatic');
        #$self->set_size_request(-1,$height);
        $self->add_with_viewport($self->{label});
        $self->child->set_shadow_type('none');      
        $self->{label}->set_alignment(0,0.5);
        $self->{label}->set_selectable(0);
        $self->{label}->set_padding(5,5);
        $self->{label}->set_justify('fill');

        #$self->signal_connect('size-allocate' => sub {
        #        $self->resize;
        #});
        #$self->unblockResize;
        
        my $layout = $self->create_pango_layout('G');
        my (undef, $rect) = $layout->get_pixel_extents;
        $self->{em} = 1.5 * $rect->{height};        

        $self->setHeight($height);

        return $self;
    }

    sub blockResize
    {
        my $self = shift;
        $self->signal_handler_disconnect($self->{signalHandler})
            if $self->{signalHandler};
    }

    sub unblockResize
    {
        my $self = shift;
        Gtk2->main_iteration while (Gtk2->events_pending);
        $self->{signalHandler} = $self->signal_connect('size-allocate' => sub {
                $self->resize;
        });
    }

    sub resize
    {
        my $self = shift;
        return if !$self->visible || $self->{blockResize};
        (my $text = $self->{text}) =~ s/(<.*?>)(.*?)(<\/.*?>)/$2/gms;
        my $before = $1;
        my $after = $3;
        $text = GCPreProcess::wrapText($self, $text);
        $self->blockResize;
        $self->{label}->set_markup($before.$text.$after);
        $self->unblockResize;
    }

    sub setMarkup
    {
        my ($self, $text) = @_;
        
        $text =~ s/&/&amp;/g;
        $self->{text} = $text;
        if ($self->{resize})
        {
            $self->resize;
        }
        else
        {
            $self->{label}->set_markup($text);
        }
    }

    sub getValue
    {
        my $self = shift;

        (my $label = $self->{text}) =~ s/<.*?>(.*?)<\/.*?>/$1/g;
        return $label;
    }

    sub setHeight
    {
        my ($self, $height) = @_;
        $self->blockResize;
        $height =~ s/^([0-9]+)em$/$1*$self->{em}/e;
        $self->set_size_request(-1, $height);
        $self->unblockResize;
    }

    sub AUTOLOAD
    {
        my $self = shift;
        my $name = our $AUTOLOAD;
        return if $name =~ /::DESTROY$/;
        $name =~ s/.*?::(.*)/$1/;
        $self->{label}->$name(@_);
    }
}

{
    package GCDialogHeader;
    
    use base "Gtk2::HBox";
    
    sub new
    {
        my ($proto, $text, $imageStock, $logosDir) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new;

        bless ($self, $class);
        
        $self->{label} = new Gtk2::Label;
        $self->{label}->set_markup("<span size='large' weight='bold'>$text</span>");
        $self->{label}->set_alignment(0,0.5);
        
        if (-f $logosDir.$imageStock.'.png')
        {
            $self->{image} = Gtk2::Image->new_from_file($logosDir.$imageStock.'.png');
            $self->pack_start($self->{image},0,1,5);
        }
        
        $self->pack_start($self->{label},0,1,5);
        
        return $self;
    }
}

{
    package GCImageBox;
    
    use base "Gtk2::VBox";
    
    sub new_from_file
    {
        my ($proto, $imageFile, $label) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        bless ($self, $class);

        my $image = Gtk2::Image->new_from_file($imageFile);
        $self->init($image, $label);
        
        return $self;
    }
    sub new_from_stock
    {
        my ($proto, $stockId, $label) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        bless ($self, $class);

        my $image = Gtk2::Image->new_from_stock($stockId, 'large-toolbar');
        $self->init($image, $label);
         
        return $self;        
    }
    
    sub init
    {
        my ($self, $image, $label) = @_;
        
        $self->{label} = new Gtk2::Label($label);
        
        $self->pack_start($image, 0, 0, 0);
        $self->pack_start($self->{label}, 0, 0, 0);
        
        $self->show_all;
    }
}

{
    package GCGroup;
    use base 'Gtk2::Frame';
    
    sub new
    {
        my ($proto, $title) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new;

        bless ($self, $class);

        $self->set_shadow_type('none');
        $self->set_border_width($GCUtils::margin);
        my $label = new Gtk2::Label;
        $label->set_padding(0,0);
        #$label->set_border_width(0);
        $label->set_markup('<b>'.$title.'</b>');
        $self->set_label_widget($label);
        $self->set_label_align(0,0);

        $self->{marginBox} = new Gtk2::HBox(0,0);
        $self->{marginBox}->set_border_width($GCUtils::halfMargin);
        $self->add($self->{marginBox});

        return $self;        
    }
    
    sub addWidget
    {
        my ($self, $widget) = @_;
        $self->{marginBox}->pack_start($widget, 1, 1, $GCUtils::halfMargin);
    }
    
    sub setPadding
    {
        my ($self, $value) = @_;
        
        $self->{marginBox}->set_border_width($value);
    }
}

{
    package GCMenuBar;
    use base "Gtk2::MenuBar";

    use GCExport;
    use GCImport;

    sub addHistoryMenu
    {
        my $self = shift;
        my $parent = $self->{parent};

        $parent->{options}->historysize (5) if $parent->{options}->historysize eq "";
        $parent->{options}->history ("none|" x ($parent->{options}->historysize - 1) . "none") if $parent->{options}->history eq "";

        my @tmpHistory = split(/\|/, $parent->{options}->history);
        my $current_size = scalar @tmpHistory;
        if ($current_size < $parent->{options}->historysize)
        {
            $parent->{options}->history ($parent->{options}->history . "|none" x ($parent->{options}->historysize - $current_size));
        }
        elsif ($current_size > $parent->{options}->historysize)
        {
            my $size = $parent->{options}->historysize - 1;
            (my $history = $parent->{options}->history) =~ s/^((?:[^\|]*\|){$size})?([^\|]*)\|.*$/$1$2/;
            $parent->{options}->history ($history);
        }

        my @history_array = split /\|/, $parent->{options}->history;
        foreach my $filename(@history_array)
        {
            next if $filename eq "none";
            next if $filename eq "";
            my $item = Gtk2::MenuItem->new_with_label($filename);
            $item->signal_connect ("activate" => sub {
						$parent->openFile($filename);
					});
            $self->{menuHistory}->append($item);
            $item->show();
        }
        $self->{menuHistoryItem}->set_submenu($self->{menuHistory});
    }

    sub initFilters
    {
        my ($self, $info) = @_;

        $self->selectAll;
        $self->block;
        my $fieldsInfo = $self->{fieldsInfo};
        foreach (keys %$info)
        {
            my $activeIdx = 0;
            my $filtersInfo = $self->{filtersInfo}->{$_};
            next if !$filtersInfo;
            
            if ($fieldsInfo->{$_}->{type} eq 'menu list')
            {
                foreach my $valueInfo(@{$self->{model}->getValues($fieldsInfo->{$_}->{'values'})})
                {
                    last if $valueInfo->{value} eq $info->{$_};
                    $activeIdx++;
                }
                $activeIdx++ if $activeIdx >= $fieldsInfo->{$_}->{separator};
            }
            elsif ($fieldsInfo->{$_}->{type} eq 'number')
            {
                #The value that means no check
                my $boundary = $fieldsInfo->{$_}->{min};
                $boundary = $fieldsInfo->{$_}->{max}
                    if ($filtersInfo->{type}->{comparison} =~ /^l/);
                if ($info->{$_} != $boundary)
                {
                    $activeIdx = 1;
                    $self->{numberValues}->{$_} = $info->{$_};
                }
            }
            elsif (($fieldsInfo->{$_}->{type} eq 'history text')
		        || ($fieldsInfo->{$_}->{type} eq 'single list'))
            {
                my @values;
                @values = @{$self->{parent}->{panel}->getValues($_)}
                    if ($fieldsInfo->{$_}->{type} eq 'history text');
                @values = @{$self->{parent}->{panel}->getValues($_)->[0]}
                    if ($fieldsInfo->{$_}->{type} eq 'single list');
                foreach my $value(@values)
                {
                    last if $value eq $info->{$_};
                    $activeIdx++;
                }
                $activeIdx = 0 if $activeIdx >= $#values;
            }
            elsif ($fieldsInfo->{$_}->{type} eq 'yesno')
            {
                $activeIdx = 1;
                $activeIdx = 0 if (($filtersInfo->{values} eq 'off') && ($info->{$_} == 1))
                               || (($filtersInfo->{values} eq 'on') && ($info->{$_} == 0));
                $activeIdx = 2 if ($filtersInfo->{values} eq 'both') && ($info->{$_} == 0);
            }
		    
		    $self->{'menuFilter'.$_}->set_active($activeIdx);
		    $self->{'menuFilter'.$_}->get_active->set_active(1);
		}
		
		
#		$self->{parent}->{menubar}->{deactivateFilters} = 1;
#		
#		$self->{menuSeen}->set_active($seen + 1);
#		$self->{menuSeen}->get_active->set_active(1);
#
#        $self->{menuRating}->set_active(($rating > 0) ? 1 : 0);
#		$self->{menuRating}->get_active->set_active(1);
#
#        $self->{menuAge}->set_active(0) if $age < 2;
#        $self->{menuAge}->set_active(1) if ($age > 1) && ($age < 5);
#        $self->{menuAge}->set_active(2) if ($age > 4) && ($age < 8);
#        $self->{menuAge}->set_active(3) if $age > 7;
#        $self->{menuAge}->get_active->set_active(1);
#
#        my @children = $self->{menuCategories}->get_children;
#        my $idx = 0;
#        foreach (@children)
#        {
#            last if $_->child->get_label eq $type;
#            $idx++;
#        }
#        $self->{menuCategories}->set_active($idx);
#        $self->{menuCategories}->get_active->set_active(1);
#
#        $idx = 0;
#        $idx = 1 if $borrower eq 'none';
#        $self->{menuBorrowing}->set_active($idx);
#        $self->{menuBorrowing}->get_active->set_active(1);
#
        $self->unblock;
    }
    
    sub initExportList
    {
        my ($self, $model) = @_;
        
        my $modelName = $model->getName;
        #It will hide the export modules that don't support current model
        foreach my $exporter(@GCExport::exportersArray)
        {
            my $item = $self->{exporters}->{$exporter->getName};
            my @models = @{$exporter->getModels};
            my $show = 0;
            $show = 1 if !@models;
            foreach (@models)
            {
                $show = 1 if $modelName eq $_;
            }
            $item->hide if !$show;
            $item->show if $show;
        }
    }
    
    sub createFilters
    {
        my ($self, $model, $fieldsInfo) = @_;

        foreach (@{$self->{existingFilters}})
        {
            $self->{menuDisplay}->remove($_);
        }
        
        $self->{existingFilters} = [];
        $self->{existingFiltersMenu} = [];
        $self->{model} = $model;
        $self->{fieldsInfo} = $fieldsInfo;
        $self->{filtersInfo} = {};
        foreach my $filter(@{$model->{filters}})
        {
            next if $filter->{quick} ne 'true';
            my $field = $filter->{field};
            $self->{filtersInfo}->{$field} = $filter;
            $self->{'menuFilter'.$field} = Gtk2::Menu->new();
            
            my $all = Gtk2::RadioMenuItem->new_with_mnemonic(undef,$self->{parent}->{lang}->{MenuNoFilter});
            $self->{'group'.$field} = $all->get_group();
            $self->{'menuFilter'.$field}->append($all);
            $all->signal_connect('activate' => sub {
                $self->changeFilter(shift, $field, '');
            });

            if (($fieldsInfo->{$field}->{type} eq 'history text') ||
                ($fieldsInfo->{$field}->{type} eq 'single list'))
            {
                $self->{dynamicFilters}->{$field} = 1;
                #$self->checkFilter($field);
            }
            elsif ($fieldsInfo->{$field}->{type} eq 'yesno')
            {
                if (($filter->{'values'} eq 'on') || ($filter->{'values'} eq 'both'))
                {
                    my $on = Gtk2::RadioMenuItem->new_with_mnemonic($self->{'group'.$field},
                                                                    $model->getDisplayedText($filter->{labelon}));
                    $self->{'menuFilter'.$field}->append($on);
                    $on->signal_connect('activate' => sub {
                        $self->changeFilter(shift, $field, 1);
                    });
                }
                if (($filter->{'values'} eq 'off') || ($filter->{'values'} eq 'both'))
                {
                    my $off = Gtk2::RadioMenuItem->new_with_mnemonic($self->{'group'.$field},
                                                                     $model->getDisplayedText($filter->{labeloff}));
                    $self->{'menuFilter'.$field}->append($off);
                    $off->signal_connect('activate' => sub {
                        $self->changeFilter(shift, $field, 0);
                    });
                }
            }
            elsif ($fieldsInfo->{$field}->{type} eq 'menu list')
            {
                $self->{dynamicFilters}->{$field} = 1
                    if $field eq $self->{parent}->{items}->{borrowerField};
                my $i = 0;
                foreach my $valueInfo(@{$model->getValues($fieldsInfo->{$field}->{'values'})})
                {
                    $self->{'menuFilter'.$field}->append(Gtk2::SeparatorMenuItem->new)
                        if (exists $fieldsInfo->{$field}->{separator})
                        && ($fieldsInfo->{$field}->{separator} == $i);
                    $i++;
                    next if $valueInfo->{displayed} eq '';
                    my $item = Gtk2::RadioMenuItem->new_with_mnemonic($self->{'group'.$field},
                                                                      $valueInfo->{displayed});
                    $self->{'menuFilter'.$field}->append($item);
                    $item->signal_connect('activate' => sub {
                        $self->changeFilter(shift, $field, $valueInfo->{value});
                    });
                }
            }
            elsif ($fieldsInfo->{$field}->{type} eq 'number')
            {
                my $item = Gtk2::RadioMenuItem->new_with_mnemonic($self->{'group'.$field},
                                                                  $model->getDisplayedText($filter->{labelselect}));
                $self->{'menuFilter'.$field}->append($item);
                $item->signal_connect('activate' => sub {
                    my $widget = shift;
                    return if ! $widget->get_active;
                    return if $self->{deactivated};
                    my $dialog = new GCNumberEntryDialog($self->{parent},
                                                         $model->getDisplayedText($filter->{labelselect}),
                                                         $fieldsInfo->{$field}->{min},
                                                         $fieldsInfo->{$field}->{max});
                    $dialog->setValue($self->{numberValues}->{$field})
                        if $self->{numberValues} != undef;
                    my $value = $dialog->getUserValue;
                    if ($value >= 0)
                    {
                        $self->changeFilter($widget, $field, $value);
                        $self->{numberValues}->{$field} = $value;
                    }
                });
            }
            
            my $label = $fieldsInfo->{$field}->{displayed};
            $label = $model->getDisplayedText($filter->{label}) if $filter->{label};            
            $self->{'item'.$field} = Gtk2::MenuItem->new_with_mnemonic($label);
            $self->{'item'.$field}->set_submenu($self->{'menuFilter'.$field});
            $self->{menuDisplay}->append($self->{'item'.$field});
            $self->{'item'.$field}->show_all;
            
            push @{$self->{existingFilters}}, $self->{'item'.$field};
            push @{$self->{existingFiltersMenu}}, $self->{'menuFilter'.$field};
        }
    }
    
    sub refreshFilters
    {
        my $self = shift;
        
        foreach (keys %{$self->{dynamicFilters}})
        {
            $self->checkFilter($_);
        }
    }
    
    sub checkFilter
    {
        my ($self, $field) = @_;

        return if ! exists $self->{dynamicFilters}->{$field};
        
        $self->{deactivated} = 1;
        my $values = $self->{parent}->{panel}->getValues($field);
        $values = $values->[0] if ref($values->[0]) eq 'ARRAY';
        my $current = $self->{'menuFilter'.$field}->get_active->child->get_label;
        my $first = 1;
        foreach ($self->{'menuFilter'.$field}->get_children)
        {
            if ($first)
            {
                $first = 0;
                $_->set_active(1);
            }
            else
            {
                $self->{'menuFilter'.$field}->remove($_);
            }
        }
        my $active = 0;
        my $i = 0;
        foreach (@$values)
        {
            next if !$_;
            my ($label, $value) = ($_, $_);
            if (ref($_) eq 'HASH')
            {
                $label = $_->{displayed};
                $value = $_->{value};
            }
            my $item = Gtk2::RadioMenuItem->new_with_mnemonic($self->{'group'.$field}, $label);
            $self->{'menuFilter'.$field}->append($item);
            $item->signal_connect('activate' => sub {
                $self->changeFilter(shift, $field, $value);
            });
            if ($label eq $current)
            {
                $item->set_active(1);
                $active = $i + 1;
            }
            $i++;
        }
        $self->{'menuFilter'.$field}->show_all;
        $self->{'menuFilter'.$field}->set_active($active);

        $self->{deactivated} = 0;
    }
    
    sub changeFilter
    {
        my ($self, $widget, $filter, $value) = @_;
        return if $self->{deactivated};
        return if ! $widget->get_active;
        $self->{parent}->setFilter($filter, $value);
    }
    
    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        $self->{parent} = $parent;
        $self->{accel} = Gtk2::AccelGroup->new();

        $self->{menuFile} = Gtk2::Menu->new();

        my $fto = Gtk2::TearoffMenuItem->new();
        $self->{menuFile}->append($fto);

        my $newitem = Gtk2::ImageMenuItem->new_from_stock('gtk-add', $self->{accel});
        $self->{menuFile}->append($newitem);
        $newitem->signal_connect ("activate" => sub {
            $self->{parent}->newItem;
        });


        my $savedb = Gtk2::ImageMenuItem->new_from_stock('gtk-save', $self->{accel});
        $self->{menuFile}->append($savedb);
        $savedb->signal_connect ("activate" => sub {
            $self->{parent}->saveList;
        });

        $self->{menuFile}->append(Gtk2::SeparatorMenuItem->new);
        #my $newdb = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuNewList});
        my $newdb = Gtk2::ImageMenuItem->new_from_stock('gtk-new', $self->{accel});
        $newdb->signal_connect ("activate" => sub {
            $self->{parent}->newList;
        });
        $self->{menuFile}->append($newdb);
        my $saveasdb = Gtk2::ImageMenuItem->new_from_stock('gtk-save-as', $self->{accel});
        $saveasdb->signal_connect ("activate" => sub {
            $self->{parent}->saveAs;
        });
        $self->{menuFile}->append($saveasdb);
        my $opendb = Gtk2::ImageMenuItem->new_from_stock('gtk-open', $self->{accel});
        $opendb->signal_connect ("activate" => sub {
            $self->{parent}->openList;
        });
        $self->{menuFile}->append($opendb);

       	$self->{menuHistoryItem} = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuHistory});
        $self->{menuHistory} = Gtk2::Menu->new();
    		addHistoryMenu($self);
        $self->{menuFile}->append($self->{menuHistoryItem});

        $self->{menuFile}->append(Gtk2::SeparatorMenuItem->new);

        my $lend = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuLend});
        $lend->signal_connect ("activate" => sub {
            $self->{parent}->showBorrowed;
        });
        $self->{menuFile}->append($lend);
                
        #my $importItem = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuImport});
        my $importItem = Gtk2::ImageMenuItem->new_from_stock('gtk-convert', $self->{accel});
        $self->{menuImport} = Gtk2::Menu->new();
       
        foreach my $importer(@GCImport::importersArray)
        {
            $importer->setLangName($parent->{options}->lang);
            my $item = Gtk2::MenuItem->new_with_mnemonic($importer->getName);
            $item->signal_connect ("activate" => sub {
                    $self->{parent}->import($importer);
                });
            $self->{menuImport}->append($item);
        }        
        $importItem->set_submenu($self->{menuImport});
        $self->{menuFile}->append($importItem);        

        #my $exportItem = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuExport});
        my $exportItem = Gtk2::ImageMenuItem->new_from_stock('gtk-revert-to-saved', $self->{accel});
        $self->{menuExport} = Gtk2::Menu->new();
        $self->{exporters} = {};
        foreach my $exporter(@GCExport::exportersArray)
        {
            $exporter->setLangName($parent->{options}->lang);
            my $item = Gtk2::MenuItem->new_with_mnemonic($exporter->getName);
            $item->signal_connect ("activate" => sub {
                    $self->{parent}->export($exporter);
                });
            $self->{menuExport}->append($item);
            $self->{exporters}->{$exporter->getName} = $item;
        }        
        $exportItem->set_submenu($self->{menuExport});
        $self->{menuFile}->append($exportItem);        

        $self->{menuFile}->append(Gtk2::SeparatorMenuItem->new);

        my $leave = Gtk2::ImageMenuItem->new_from_stock('gtk-quit', $self->{accel});
        $self->{menuFile}->append($leave);
        $leave->signal_connect("activate" ,sub {
            $self->{parent}->leave;
        });

        my $fileitem = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuFile});
        $fileitem->set_submenu($self->{menuFile});

        $self->append($fileitem);

		#Edit menu
		#Container creation
		$self->{menuEdit} = Gtk2::Menu->new();
		my $eto = Gtk2::TearoffMenuItem->new();
        $self->{menuEdit}->append($eto);

		my $queryReplaceItem = Gtk2::ImageMenuItem->new_from_stock('gtk-find-and-replace', $self->{accel});
        $queryReplaceItem->signal_connect("activate" , sub {
            $self->{parent}->queryReplace;
        });

        $self->{menuEdit}->append($queryReplaceItem);

        $self->{menuEdit}->append(Gtk2::SeparatorMenuItem->new);

		my $duplicateItem = Gtk2::ImageMenuItem->new_from_stock('gtk-dnd', $self->{accel});
        $duplicateItem->signal_connect("activate" , sub {
            $self->{parent}->duplicateItem;
        });
        $self->{menuEdit}->append($duplicateItem);

		my $deleteCurrentItem = Gtk2::ImageMenuItem->new_from_stock('gtk-delete', $self->{accel});
        $deleteCurrentItem->signal_connect("activate" , sub {
            $self->{parent}->deleteCurrentItem;
        });
        $self->{menuEdit}->append($deleteCurrentItem);

        $self->{menuEdit}->append(Gtk2::SeparatorMenuItem->new);

		my $lockItemsItem = Gtk2::CheckMenuItem->new_with_mnemonic($parent->{lang}->{MenuEditLockItems});
		$self->{menuEdit}->append($lockItemsItem);
	 	$lockItemsItem->set_active($parent->{options}->lockPanel);
 		$lockItemsItem->signal_connect("activate" , sub {
						my $parent = $self;
						my $self = shift;
						$parent->{parent}->{panel}->changeState($parent->{parent}->{panel}, $self->get_active());
						$parent->{parent}->{options}->lockPanel($self->get_active());
						$self->toggled();
			},$lockItemsItem);
		$self->{menuEditLockItemsItem}=$lockItemsItem;
		$lockItemsItem->{parent}=$self->{menuEdit};

		my $edititem = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuEdit});
        $edititem->set_submenu($self->{menuEdit});
        $self->append($edititem);

        $self->{menuDisplay} = Gtk2::Menu->new();

        my $dto = Gtk2::TearoffMenuItem->new();
        $self->{menuDisplay}->append($dto);

        my $allItems = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuViewAllItems});
        $allItems->signal_connect("activate" , sub {
                $self->{parent}->selectAll
        });
        $self->{menuDisplay}->append($allItems);

        my $search = Gtk2::ImageMenuItem->new_from_stock('gtk-find', $self->{accel});
        $search->signal_connect("activate" , sub {
                $self->{parent}->search('all');
        }); 
        $self->{menuDisplay}->append($search);


        $self->{menuDisplay}->append(new Gtk2::SeparatorMenuItem);
        
#        $self->{menuBorrowing} = Gtk2::Menu->new();
#        my $allBorrowed = Gtk2::RadioMenuItem->new_with_mnemonic(undef,$parent->{lang}->{MenuAllMovies});
#        $self->{menuBorrowing}->append($allBorrowed);
#        $allBorrowed->signal_connect("activate" ,\&on_borrowedChange, $self);
#        $self->{borrowedGroup} = $allBorrowed->get_group();
#        my $notBorrowed = Gtk2::RadioMenuItem->new_with_mnemonic($self->{borrowedGroup},$parent->{lang}->{MenuNotBorrowed});
#        $self->{menuBorrowing}->append($notBorrowed);
#        $notBorrowed->signal_connect("activate" ,\&on_borrowedChange, $self);
#        my $isBorrowed = Gtk2::RadioMenuItem->new_with_mnemonic($self->{borrowedGroup},$parent->{lang}->{MenuBorrowed});
#        $self->{menuBorrowing}->append($isBorrowed);
#        $isBorrowed->signal_connect("activate" ,\&on_borrowedChange, $self);
#        $self->{borrowedItem} = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuBorrowing});
#        $self->{borrowedItem}->set_submenu($self->{menuBorrowing});
#        $self->{menuDisplay}->append($self->{borrowedItem});

        $self->{displayItem} = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuDisplay});
        $self->{displayItem}->set_submenu($self->{menuDisplay});

        $self->append($self->{displayItem});

        $self->{menuConfig} = Gtk2::Menu->new();
        my $cto = Gtk2::TearoffMenuItem->new();
        $self->{menuConfig}->append($cto);
        my $options = Gtk2::ImageMenuItem->new_from_stock('gtk-preferences',$self->{accel});
        $options->signal_connect("activate" , sub {
            my ($widget, $window) = @_;
            $window->options;
        }, $self->{parent});
        $self->{menuConfig}->append($options);

        my $displayOptions = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuDisplayOptions});
        $displayOptions->signal_connect ("activate" => sub {
            $self->{parent}->displayOptions;
        });
        $self->{menuConfig}->append($displayOptions);

        my $borrowers = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuBorrowers});
        $borrowers->signal_connect ("activate" => sub {
            $self->{parent}->borrowers;
        });
        $self->{menuConfig}->append($borrowers);

#        my $genresConversion = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuGenresConversion});
#        $genresConversion->signal_connect ("activate" => sub {
#            $self->{parent}->genresConversion;
#        });
#        $self->{menuConfig}->append($genresConversion);

        my $configitem = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuConfiguration});
        $configitem->set_submenu($self->{menuConfig});
        $self->append($configitem);

        $self->{menuHelp} = Gtk2::Menu->new();
        my $hto = Gtk2::TearoffMenuItem->new();
        $self->{menuHelp}->append($hto);
        my $help = Gtk2::ImageMenuItem->new_from_stock('gtk-help',$self->{accel});
        $help->signal_connect("activate" , sub {
            my ($widget, $window) = @_;
            $window->help;
        }, $self->{parent});
        $self->{menuHelp}->append($help);
        my $depend = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{InstallDependencies});
        $depend->signal_connect ("activate" => sub {
            $self->{parent}->showDependencies;
        });
        $self->{menuHelp}->append($depend);
        my $about = Gtk2::ImageMenuItem->new_from_stock('gtk-about',$self->{accel});
        $about->signal_connect("activate" , sub {
            my ($widget, $window) = @_;
            $window->about;
        }, $self->{parent});
        $self->{menuHelp}->append($about);


        my $helpitem = Gtk2::MenuItem->new_with_mnemonic($parent->{lang}->{MenuHelp});
        $helpitem->set_submenu($self->{menuHelp});
        $self->append($helpitem);

        $parent->add_accel_group($self->{accel});

        #$self->{ratingAsk} = new GCRatingDialog($parent);
        #$self->{ageAsk} = new GCAgeDialog($parent);

        $self->{deactivateFilters} = 0;
        $self->{contextUpdating} = 0;

        bless ($self, $class);
        return $self;
    }

#    sub on_borrowedChange
#    {
#        my ($widget, $self) = @_;
#
#        if ($widget->get_active)
#        {
#            my $value = $widget->child->get_label();
#            my $filter = 'borrowing';
#            my $parameter = '';
#            
#            if ($value eq $self->{parent}->{lang}->{MenuAllItems})
#            {
#                $parameter = 'all';
#            }
#            elsif ($value eq $self->{parent}->{lang}->{MenuBorrowed})
#            {
#                $parameter = 'yes';
#            }
#            else
#            {
#                $parameter = 'no';
#            }
#            
#            return if $self->{deactivateFilters};        
#
#            $self->{parent}->setFilter($filter, $parameter);
#        }
#    }
    
    sub selectAll
    {
        my $self = shift;
        
        $self->block;
        $self->{parent}->removeSearch;
        
        foreach (@{$self->{existingFiltersMenu}})
        {
            $_->set_active(0);
            $_->get_active->set_active(1);
        }
        $self->unblock;
    }
    
    sub block
    {
        my $self = shift;

        $self->{parent}->blockListUpdates(1);
        $self->{deactivated} = 1;
    }
    
    sub unblock
    {
        my $self = shift;

        $self->{deactivated} = 0;
        $self->{parent}->blockListUpdates(0);
    }
}

{
    package GCToolBar;
    use base "Gtk2::Toolbar";

    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        bless($self, $class);

        $self->{parent} = $parent;
        $self->{lang} = $parent->{lang};
        
        $self->set_name('GCToolbar');

        $self->insert_stock("gtk-add" ,$self->{lang}->{NewItemTooltip}, undef, sub {$parent->newItem}, undef, -1);
        $self->insert_stock("gtk-save" ,$self->{lang}->{SaveListTooltip}, undef, sub {$parent->saveList}, undef, -1);
        $self->insert_stock("gtk-preferences" ,$self->{lang}->{PreferencesTooltip}, undef, sub {$parent->options}, undef, -1);
        $self->append_space;
        $self->insert_stock("gtk-find" ,$self->{lang}->{SearchTooltip}, undef, sub {$parent->search('all')}, undef, -1);
        $self->insert_stock("gtk-refresh" ,$self->{lang}->{ToolbarAllTooltip}, undef, sub {$parent->allItems}, undef, -1);
        $self->insert_stock("gtk-execute" ,$self->{lang}->{RandomTooltip}, undef, sub {$parent->randomItem}, undef, -1);
        $self->append_space;

        return $self;
    }
    
}

1;
