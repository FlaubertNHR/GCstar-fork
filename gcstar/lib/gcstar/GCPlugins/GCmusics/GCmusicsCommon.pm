package GCPlugins::GCmusics::GCmusicsCommon;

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

use GCPlugins::GCPluginsBase;

{
    package GCPlugins::GCmusics::GCmusicsPluginsBase;

    use base qw(GCPluginParser);
    use HTML::Entities;
    
    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);
        $self->{currentTrack} = 0;
        $self->{totalTime} = 0;
        return $self;
    }
    
    sub getSearchFieldsArray
    {
        return ['title'];
    }

    sub addTrack
    {
        my ($self, $title, $time, $number) = @_;
        $self->{currentTrack}++;
        $self->{totalTime} += $time;
        $number = $self->{currentTrack} if !defined $number;
        push @{$self->{curInfo}->{tracks}->{line}},
            {
                col => [$number, $title, $self->secondsToString($time)]
            };
    }
    
    sub getTotalTime
    {
        my $self = shift;
        return $self->secondsToString($self->{totalTime});
    }
    
    sub secondsToString
    {
        my ($self, $time) = @_;
        return int($time / 60) .':'. ($time %60);
    }
}

1;