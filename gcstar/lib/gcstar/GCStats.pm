package GCBookmarks;

###################################################
#
#  Copyright 2005-2009 Tian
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

use strict;

{
    package GCStatsImageGenerator;

    use GD;
    use GD::Graph::bars;
    use GD::Graph::pie;
    use GD::Graph::area;
    use GD::Text;

    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {parent => $parent};
        bless ($self, $class);

        GD::Text->font_path($ENV{GCS_SHARE_DIR}.'/fonts');

        return $self;
    }

    sub setData
    {
        my ($self, $items, $sort, $type, $useNumbers) = @_;
        my %stats;
        foreach my $item(@$items)
        {
            if (ref($item) eq 'ARRAY')
            {
                $stats{$_}++ foreach (@$item);
            }
            else
            {
                $stats{$item}++;
            }
        }
        my (@val1, @val2);
        my @sortedKeys;
        if ($sort)
        {
            @sortedKeys = sort {$stats{$a} <=> $stats{$b}} keys %stats;
        }
        else
        {
            # TODO This sort should be more complicated, depending on the type of field
            @sortedKeys = sort {$a cmp $b} keys %stats;
        }
        my $val;
        foreach my $key(@sortedKeys)
        {
            $val = $key;
            $val .= ' ('.$stats{$key}.')' if $useNumbers;
            push @val1, $val;
            push @val2, $stats{$key};
        }
        $self->{data} = [\@val1, \@val2];
    }

    sub generate
    {
        my ($self, %options) = @_;
        my $graph;
        if ($options{type} eq 'bars')
        {
            $graph = GD::Graph::bars->new($options{width}, $options{height});
            $graph->set(
                x_labels_vertical => 1,
            );
            $graph->set_x_label_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_y_label_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_x_axis_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_y_axis_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_legend_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_values_font('LiberationSans-Regular.ttf', $options{fontSize});
        }
        elsif ($options{type} eq 'area')
        {
            $graph = GD::Graph::area->new($options{width}, $options{height});
            $graph->set(
                x_labels_vertical => 1,
            );
            $graph->set_x_label_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_y_label_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_x_axis_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_y_axis_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_legend_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_values_font('LiberationSans-Regular.ttf', $options{fontSize});
        }
        elsif ($options{type} eq 'history')
        {
            $graph = GD::Graph::area->new($options{width}, $options{height});
            $graph->set(
                x_labels_vertical => 1,
                x_tick_number => 'auto',
            );
            $graph->set_x_label_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_y_label_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_x_axis_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_y_axis_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_legend_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_values_font('LiberationSans-Regular.ttf', $options{fontSize});
            
            # Modify data to accumulate
            my $prev = 0;
            foreach (@{$self->{data}->[1]})
            {
                $_ += $prev;
                $prev = $_;
            }
            # Transform dates into numbers
            foreach (@{$self->{data}->[0]})
            {
                my $date = GCPreProcess::restoreDate($_);
                my $transformed = GCUtils::timeToStr($date, '%Y%j');
                #$self->{dateConversions}->{$transformed} = GCUtils::timeToStr($date, $self->{parent}->{options}->dateFormat);
                $_ = $transformed;
            }
            $graph->set(
                x_number_format => sub {
                    my $val = shift;
                    my $date = GCUtils::strToTime($val, '%Y%j');
                    return GCUtils::timeToStr($date, $self->{parent}->{options}->dateFormat);
                }
            )
        }
        else
        {
            $graph = GD::Graph::pie->new($options{width}, $options{height});
            $graph->set_value_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set_label_font('LiberationSans-Regular.ttf', $options{fontSize});
            $graph->set('3d' => ($options{type} eq '3dpie'));
        }
        $graph->set_title_font('LiberationSans-Regular.ttf', $options{fontSize});
        $graph->set( 
            title       => $options{title},
            transparent => 0,
            bgclr       => '#ffffff',
            dclrs       => ['#ffdf33', '#1c86ee', '#cdad00', '#6c7b8b', '#ffb618'],
            cycle_clrs  => 1,
            t_margin    => 20,
            b_margin    => 20,
            l_margin    => 20,
            r_margin    => 20,
            text_space  => 20,
        );
      
        my $gd = $graph->plot($self->{data});

	return $gd->png;
    }
}

{
    package GCStatsDialog;
    use base "Gtk2::Dialog";
    
    use GCUtils;
    use GCDialogs;

    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent->{lang}->{MenuStatistics},
                                       $parent,
                                       [qw/destroy-with-parent/],
                                       $parent->{lang}->{StatsGenerate} => 'apply',
                                       'gtk-save-as' => 'ok',
                                       'gtk-close' => 'close'
                                      );
        bless($self, $class);

        $self->{parent} = $parent;
        $self->{generator} = new GCStatsImageGenerator($parent);

        $self->{choices} = [
            {value => 'bars', displayed => $parent->{lang}->{StatsBars}},
            {value => 'pie', displayed => $parent->{lang}->{StatsPie}},
            {value => '3dpie', displayed => $parent->{lang}->{Stats3DPie}},
            {value => 'area', displayed => $parent->{lang}->{StatsArea}},
            {value => 'history', displayed => $parent->{lang}->{StatsHistory}},
        ];
        $self->{typeOption} = new GCMenuList($self->{choices});
        $self->{typeOption}->setValue('history');
        my $typeLabel = new GCLabel($parent->{lang}->{StatsKindOfGraph});
        my $fieldLabel = new GCLabel($parent->{lang}->{StatsFieldToUse});
        $self->{fieldOption} = new GCFieldSelector(0, undef, 1);
        $self->{sortByNumberOption} = new GCCheckBox($parent->{lang}->{StatsSortByNumber});
        $self->{sortByNumberOption}->setValue(0);
        $self->{useNumberOption} = new GCCheckBox($parent->{lang}->{StatsDisplayNumber});
        $self->{useNumberOption}->setValue(0);

        my $widthLabel = new GCLabel($parent->{lang}->{StatsWidth});
        $self->{widthOption} = new GCCheckedText('0-9');
        $self->{widthOption}->setValue(600);
        my $heightLabel = new GCLabel($parent->{lang}->{StatsHeight});
        $self->{heightOption} = new GCCheckedText('0-9');
        $self->{heightOption}->setValue(600);
        my $fontLabel = new GCLabel($parent->{lang}->{StatsFontSize});
        $self->{fontOption} = new GCNumeric(12, 1, 100, 1);

        my $table = new Gtk2::Table(3, 11, 0);
        $table->set_row_spacings($GCUtils::margin);
        $table->set_col_spacings($GCUtils::margin);
        $table->set_border_width($GCUtils::halfMargin);

        $table->attach($typeLabel, 0, 1, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($self->{typeOption}, 1, 2, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($widthLabel, 3, 4, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($self->{widthOption}, 4, 5, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($heightLabel, 6, 7, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($self->{heightOption}, 7, 8, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($fontLabel, 9, 10, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($self->{fontOption}, 10, 11, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($fieldLabel, 0, 1, 1, 2, 'fill', 'fill', 0, 0);
        $table->attach($self->{fieldOption}, 1, 2, 1, 2, 'fill', 'fill', 0, 0);
        $table->attach($self->{sortByNumberOption}, 3, 5, 1, 2, 'fill', 'fill', 0, 0);
        $table->attach($self->{useNumberOption}, 6, 8, 1, 2, 'fill', 'fill', 0, 0);
 
        $self->{image} = Gtk2::Image->new;

        $self->vbox->pack_start($self->{image},1,1,0);
        $self->vbox->pack_start($table,0,0,0);

        ($self->action_area->get_children)[1]->set_sensitive(0);

        return $self;
    }

    sub setData
    {
        my ($self, $model, $data, $title) = @_;
        $self->{model} = $model;
        $self->{data} = $data;
        $self->{title} = $title;
        $self->{fieldOption}->setModel($model);
        $self->{fieldOption}->setValue('added');
    }

    sub show
    {
        my ($self) = @_;

        #$self->generatePicture;
        $self->SUPER::show();
        $self->show_all;
        $self->set_position('center');
        my $response = 'cancel';
        while (!(($response eq 'close') || ($response eq 'delete-event')))
        {
            $response = $self->run;
            $self->generatePicture if $response eq 'apply';
            $self->save if $response eq 'ok';
        }
        $self->hide;
    }

    sub generatePicture
    {
        my $self = shift;

        my $graphType = $self->{typeOption}->getValue;
        my $sortField = $self->{fieldOption}->getValue;
        my $sortByNumber = $self->{sortByNumberOption}->getValue;
        my $useNumber = $self->{useNumberOption}->getValue;
        my $width = $self->{widthOption}->getValue;
        my $height = $self->{heightOption}->getValue;
        my $fontSize = $self->{fontOption}->getValue;

        my $type = $self->{parent}->{model}->{fieldsInfo}->{$sortField}->{type};
        my @valuesList;
        if ($type eq 'date')
        {
            @valuesList = map {GCPreProcess::reverseDate($_->{$sortField})} @{$self->{data}};
        }
        else
        {
            @valuesList = map {$self->{parent}->transformValue($_->{$sortField}, $sortField, 1)} @{$self->{data}};
        }
        $self->{generator}->setData(\@valuesList, $sortByNumber, $type, $useNumber);
        #$self->{generator}->setData($self->{data}, $sortField);
        my $png = $self->{generator}->generate(type => $graphType,
                                               title => $self->{title},
                                               width => $width,
                                               height => $height,
                                               fontSize => $fontSize);

        my $loader = Gtk2::Gdk::PixbufLoader->new;
        $loader->write($png);
        $loader->close;
        $self->{pixbuf} = $loader->get_pixbuf;
        $self->{image}->set_from_pixbuf($self->{pixbuf});
        ($self->action_area->get_children)[1]->set_sensitive(1);
    }

    sub save
    {
        my $self = shift;
        my $fileDialog = new GCFileChooserDialog($self->{parent}->{lang}->{StatsSave}, $self, 'save', 1);
        $fileDialog->set_pattern_filter(['PNG (.png)', '*.png']);
        $fileDialog->set_filename($self->{filename});
        my $response = $fileDialog->run;
        if ($response eq 'ok')
        {
            $self->{filename} = $fileDialog->get_filename;
            $self->{pixbuf}->save($self->{filename}, 'png');
        }        
        $fileDialog->destroy;
    }
}

1;
