package GCExtract::GCExtractMusics;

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
use GCExtract;

{
    package GCExtract::GCmusicsExtracter;
    use base 'GCItemExtracter';
    
    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new(@_);
        bless ($self, $class);

        $self->{hasAudioFile} = $self->checkModule('Audio::File');
        $self->{hasAudioTagLib} = $self->checkModule('Audio::TagLib');
        $self->{hasAudioFileInfo} = $self->checkModule('AudioFile::Info');
        $self->{hasMP3Info} = $self->checkModule('MP3::Info');
        # Even previous check fails, we want to use it for tracks feature
        $self->{errors} = 0;
        return $self;
    }

    sub resetTracks
    {
        my $self = shift;
        $self->{tracks} = {};
        $self->{totalTime} = 0;
        $self->{currentTrack} = 0;
        $self->{firstTrack} = '';
    }

    sub addTrack
    {
        my ($self, $title, $time, $number) = @_;
        $self->{currentTrack}++;
        $self->{totalTime} += $time;
        $number = $self->{currentTrack} if !defined $number;
        push @{$self->{tracks}->{line}},
            {
                col => [$number, $title, $self->secondsToString($time)]
            };
    }

    sub getTracks
    {
        my $self = shift;
        return $self->{tracks};
    }

    sub secondsToString
    {
        my ($self, $time) = @_;
        return int($time / 60) .':'. sprintf '%02d', ($time %60);
    }

    sub getTotalTime
    {
        my $self = shift;
        return $self->secondsToString($self->{totalTime});
    }

    sub getM3UInfo
    {
        my ($self, $file) = shift;
        my $file = $self->{file};
        my $info = {};
        while (<$file>)
        {
            chomp;
            s/\r//;
            if (/^#/)
            {
                next if ! /^#EXTINF:(.*)/;
                my @values = split /,/, $1;
                $self->addTrack($values[1], $values[0]);
                #EXTINF:677,Iron Maiden - Sing Of The Cross
            }
            else
            {
                next if $self->{firstTrack};
                ($self->{firstTrack} = $_) =~ s|\\|/|g;
                if ($^O =~ /win32/i)
                {
                    $self->{fileName} =~ /^(.{2})/;
                    my $drive = $1;
                    $self->{firstTrack} = $drive.$self->{firstTrack}
                        if $self->{firstTrack} =~ m|^/|;
                }
            }
        }
        $info->{tracks} = $self->getTracks;
        return $info;
    }

    sub addFirstTrackInfo
    {
        my ($self, $info) = @_;
        return if ! $self->{hasAudioInfo}; 
        my $song = AudioFile::Info->new($self->{firstTrack});
        $info->{title} = $song->album;
        $info->{artist} = $song->artist;
        $info->{release} = '01/01/'.$song->year;
        $info->{genre} = $song->genre;
    }

    sub getInfo
    {
        my $self = shift;
        open FILE, '<'.$self->{fileName};
        binmode FILE;

        my $info = {};
        $self->resetTracks;

        $self->{file} = \*FILE;
        my $header = <FILE>;
        
        $info = $self->getM3UInfo
            if ($self->{fileName} =~ /m3u$/) || ($header =~ /^#EXTM3U/);
        $info = $self->getPLSInfo
            if ($self->{fileName} =~ /pls$/) || ($header =~ /^\[playlist\]/);
        $self->addFirstTrackInfo($info);

        close FILE;
        
        my $result;
        my $firstTrackName = $info->{tracks}->{line}->[0]->{col}->[1];
        $result->{tracks} = {displayed => $firstTrackName, value => $info->{tracks}};
        foreach ('title', 'artist', 'release', 'genre')
        {
            $result->{$_} = {displayed => $info->{$_}, value => $info->{$_}};
        }
        return $result;
    }
    
    sub getFields
    {
        return ['title', 'artist', 'release', 'genre', 'tracks'];
    }
}


1;
