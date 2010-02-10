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
    use GD::Text;

    sub new
    {
        my ($proto) = @_;
        my $class = ref($proto) || $proto;
        my $self  = {};
        bless ($self, $class);

        GD::Text->font_path($ENV{GCS_SHARE_DIR}.'/fonts');

        return $self;
    }

    sub setData
    {
        my ($self, $items, $sort) = @_;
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
        foreach my $key(@sortedKeys)
        {
            push @val1, $key. ' ('.$stats{$key}.')';
            push @val2, $stats{$key};
        }
        $self->{data} = [\@val1, \@val2];
    }

    sub generate
    {
        my ($self, $type, $title, $width, $height) = @_;
        my $graph;
        if ($type eq 'bars')
        {
            $graph = GD::Graph::bars->new($width, $height);
            $graph->set(
                x_labels_vertical => 1,
	     );
	    $graph->set_x_label_font('LiberationSans-Regular.ttf', 12);
	    $graph->set_y_label_font('LiberationSans-Regular.ttf', 12);
        }
        elsif ($type eq 'pie')
        {
            $graph = GD::Graph::pie->new($width, $height);
	    $graph->set_value_font('LiberationSans-Regular.ttf', 12);
        }
        $graph->set( 
            title       => $title,
            transparent => 0,
            bgclr       => '#ffffff',
            dclrs       => ['#ffdf33', '#1c86ee', '#cdad00', '#6c7b8b', '#ffb618'],
            t_margin    => 20,
            b_margin    => 20,
            l_margin    => 20,
            r_margin    => 20,
        );
      
        my $gd = $graph->plot($self->{data});

	return $gd->png;
    }
}

{
    package GCStatsDialog;
    use base "Gtk2::Dialog";

    sub new
    {
        my ($proto, $parent) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent->{lang}->{ImportViewPicture},
                                       $parent,
                                       [qw/destroy-with-parent/],
                                       $parent->{lang}->{StatsGenerate} => 'apply',
                                       'gtk-close' => 'close'
                                      );
        bless($self, $class);

        $self->{parent} = $parent;
        $self->{generator} = new GCStatsImageGenerator;

        $self->{choices} = [
            {value => 'bars', displayed => $parent->{lang}->{StatsBars}},
            {value => 'pie', displayed => $parent->{lang}->{StatsPie}},
        ];
        $self->{typeOption} = new GCMenuList($self->{choices});
        $self->{typeOption}->setValue('pie');
        my $typeLabel = new GCLabel($parent->{lang}->{StatsKindOfGraph});
        my $fieldLabel = new GCLabel($parent->{lang}->{StatsFieldToUse});
        $self->{fieldOption} = new GCFieldSelector(0, undef, 1);
        $self->{sortByNumberOption} = new GCCheckBox($parent->{lang}->{StatsSortByNumber});

        my $widthLabel = new GCLabel($parent->{lang}->{StatsWidth});
        $self->{widthOption} = new GCCheckedText('0-9');
        $self->{widthOption}->setValue(400);
        my $heightLabel = new GCLabel($parent->{lang}->{StatsHeight});
        $self->{heightOption} = new GCCheckedText('0-9');
        $self->{heightOption}->setValue(300);

        my $table = new Gtk2::Table(3, 8, 0);
        $table->set_row_spacings($GCUtils::margin);
        $table->set_col_spacings($GCUtils::margin);
        $table->set_border_width($GCUtils::halfMargin);

        $table->attach($typeLabel, 0, 1, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($self->{typeOption}, 1, 2, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($widthLabel, 3, 4, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($self->{widthOption}, 4, 5, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($heightLabel, 6, 7, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($self->{heightOption}, 7, 8, 0, 1, 'fill', 'fill', 0, 0);
        $table->attach($fieldLabel, 0, 1, 1, 2, 'fill', 'fill', 0, 0);
        $table->attach($self->{fieldOption}, 1, 2, 1, 2, 'fill', 'fill', 0, 0);
        $table->attach($self->{sortByNumberOption}, 3, 5, 1, 2, 'fill', 'fill', 0, 0);
 
        $self->{image} = Gtk2::Image->new;

        $self->vbox->pack_start($self->{image},1,1,0);
        $self->vbox->pack_start($table,0,0,0);

        return $self;
    }

    sub setData
    {
        my ($self, $model, $data) = @_;
        $self->{model} = $model;
        $self->{data} = $data;
        $self->{fieldOption}->setModel($model);
        $self->{fieldOption}->setValue('genre');
    }

    sub show
    {
        my ($self) = @_;

        #$self->generatePicture;
        $self->SUPER::show();
        $self->show_all;
        $self->set_position('center');
        my $response = 'cancel';
        while ($response ne 'close')
        {
            $response = $self->run;
            $self->generatePicture if $response eq 'apply';
        }
        $self->hide;
    }

    sub generatePicture
    {
        my $self = shift;

        my $graphType = $self->{typeOption}->getValue;
        my $sortField = $self->{fieldOption}->getValue;
        my $sortByNumber = $self->{sortByNumberOption}->getValue;
        my $width = $self->{widthOption}->getValue;
        my $height = $self->{heightOption}->getValue;
        my $title = 'Statistics';

        my @valuesList = map {$self->{parent}->transformValue($_->{$sortField}, $sortField, 1)} @{$self->{data}};
        $self->{generator}->setData(\@valuesList, $sortByNumber);
        #$self->{generator}->setData($self->{data}, $sortField);
        my $png = $self->{generator}->generate($graphType, $title, $width, $height);

        my $loader = Gtk2::Gdk::PixbufLoader->new;
        $loader->write($png);
        $loader->close;
        $self->{pixbuf} = $loader->get_pixbuf;
        $self->{image}->set_from_pixbuf($self->{pixbuf});
    }

    sub save
    {
        my $self = shift;
        $self->{pixbuf}->save('stat.png', 'png');
    }
}

1;
