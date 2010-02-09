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
        my ($self, $type, $title) = @_;
        my $graph;
        if ($type eq 'bars')
        {
            $graph = GD::Graph::bars->new(800, 600);
        }
        elsif ($type eq 'pie')
        {
            $graph = GD::Graph::pie->new(800, 600);
            #$graph->set_value_font(
            #    ['verdana', 'arial'], 120);
            #$graph->set_value_font(gdSmallFont);
            $graph->set_value_font(['verdana', 'arial', gdMediumBoldFont], 12);
            #$graph->set_label_font(gdGiantFont);
            
        }
        $graph->set( 
            title       => $title,
            transparent => 0,
            bgclr       => '#ffffff',
            dclrs       => ['#ff0000', '#00ff00', '#0000ff', '#00ffff', '#ff00ff', '#ffff00'],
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
                                       'gtk-ok' => 'ok'
                                      );
        bless($self, $class);

        $self->{parent} = $parent;
        $self->{generator} = new GCStatsImageGenerator;

        $self->{image} = Gtk2::Image->new;
        $self->vbox->pack_start($self->{image},1,1,0);

        return $self;
    }

    sub setData
    {
        my ($self, $model, $data) = @_;
        $self->{model} = $model;
        $self->{data} = $data;
    }

    sub show
    {
        my ($self) = @_;

        $self->generatePicture;
        $self->SUPER::show();
        $self->show_all;
        $self->set_position('center');
        my $code = $self->run;
        $self->hide;
    }

    sub generatePicture
    {
        my $self = shift;

        my $sortField = 'genre';
        my $graphType = 'pie';
        my $title = 'Statistics';

        my @valuesList = map {$self->{parent}->transformValue($_->{$sortField}, $sortField, 1)} @{$self->{data}};
        $self->{generator}->setData(\@valuesList);
        #$self->{generator}->setData($self->{data}, $sortField);
        my $png = $self->{generator}->generate($graphType, $title);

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
