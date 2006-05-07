package GCImport::GCImportDirectory;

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
use GCImport::GCImportBase;

{
    package GCImport::GCImporterDirectory;
    use base qw(GCImport::GCImportBaseClass);

    use GCExtract;
    use GCUtils 'glob';
    
    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);
        $self->{errors} = '';
        return $self;
    }

    sub getName
    {
        my ($self, $parent) = @_;
        
        return "Directory";
        #return $parent->{lang}->{ImportListName};
    }
    
    sub getFilePatterns
    {
       return ([]);
    }
    
    sub getOptions
    {
        my $self = shift;
        
        return [
            {
                name => 'patterns',
                type => 'shortText',
                label => 'Patterns',
                default => '*.mpg'
                #default => '*.avi,*.mov'
            },
            {
                name => 'words',
                type => 'shortText',
                label => 'Words to remove',
                default => 'divx,xvid,english'
            }
        ];
    }
    
    # Ignored for the moment
    sub wantsFieldsSelection
    {
        return 0;
    }
    
    sub wantsDirectorySelection
    {
        return 1;
    }
    
    sub getEndInfo
    {
        return "";
    }
    
    
    sub transformTitle
    {
        my ($self, $title) = @_;
        
        $title =~ s/\.[^.]*$//;
        $title =~ s/(\.|_)/ /g;
        $title =~ s/(\[.*?\]|\(.*?\))//g;
        
        return $title;
    }
    
    sub getMoviesArray
    {
        my ($self, $dir) = @_;
        my @results;
        chdir $dir;
        
        my $patterns = $self->{options}->{patterns};
        $patterns =~ s/,/ /g;
        my @files = glob $patterns;
        my $i = 0;
        foreach (@files)
        {
            my $infoExtractor = new GCVideoInfo($_);
            my $info = $infoExtractor->getInfo;
        
            next if !$info;
        
            $results[$i]->{time} = $info->{length}.' min.' if $info->{length};
            $results[$i]->{video} = $info->{type};
            $results[$i]->{audio} = ';'.$info->{audioEncoding} if $info->{audioEncoding};
            $results[$i]->{trailer} = $dir.$_;
            $results[$i]->{comment} = $info->{width}.'*'.$info->{height};
            $results[$i]->{title} = $self->transformTitle($_);

            $i++;
        }
        
        return \@results;
    }
}

1;
