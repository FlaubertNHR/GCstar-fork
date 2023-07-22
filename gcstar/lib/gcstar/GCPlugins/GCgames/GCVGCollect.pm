###################################################
#
#  Copyright 2023 Giacomo Montagner <https://www.fiverr.com/gimont>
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
#  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA
#
###################################################

package GCPlugins::GCgames::GCVGCollect;

use strict;
use utf8;

use GCPlugins::GCgames::GCgamesCommon;

{
    package GCPlugins::GCgames::GCPluginVGCollect;

    use base 'GCPlugins::GCgames::GCgamesPluginsBase';

    use GCUtils;

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        $self->{hasField} = {
            name     => 1,
            platform => 1,
        };

        $self->{'fieldsMapping'} = {
            'Developer(s):'    => 'developer',
            'Genre:'           => 'genre',
            'Platform:'        => 'platform',
            'Publisher(s):'    => 'editor',
            'Release Date:'    => 'released',
            'item-image-front' => 'boxpic',
            'item-image-back'  => 'screenshot1',
            'item-image-media' => 'screenshot2',
        };

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;
        return $html;
    }

    sub getName
    {
        return 'VGCollect';
    }

    sub getAuthor
    {
        return '@gimont';
    }

    sub getLang
    {
        return 'EN';
    }

    sub isPreferred
    {
        return 1;
    }

    sub getSearchUrl
    {
        my ($self, $word) = @_;
        return 'https://vgcollect.com/search/'. $word .'/';
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;
        return $url;
    }

    sub getCharset
    {
        my $self = shift;
        return "UTF-8";
    }

    sub _resolveFieldName
    {
        my ($self, $alias) = @_;
        my $fieldsMapping = $self->{'fieldsMapping'};
        return
            exists $fieldsMapping->{$alias} ?
            $fieldsMapping->{$alias}        :
            undef;
    }

    sub start
    {
        my ($self, $tag, $attr) = @_;

        if ($self->{parsingList})
        {
            if ($tag eq 'div')
            {
                $self->{'insideItem'}++
                    if $self->{'insideItem'};

                if (exists $attr->{'class'} && $attr->{'class'} eq 'item')
                {
                    $self->{'insideItem'}     = 1;
                    $self->{'currentItem'}    = {};
                    $self->{'currentElement'} = '';

                }
                elsif (exists $attr->{'class'} && $attr->{'class'} =~ /item-(platform|name|)/)
                {
                    $self->{'currentElement'} = $1;
                }
            }
            elsif ($tag eq 'a' && $self->{'insideItem'} && $self->{'currentElement'} eq 'name')
            {
                $self->{'currentItem'}->{'url'} = $attr->{'href'}
                    unless $self->{'currentItem'}->{'url'};
            }
        }
        else
        {
            if ($tag eq 'div')
            {
                if (exists $attr->{'class'} && $attr->{'class'} =~ /tab-pane/ && exists $attr->{'id'})
                {
                    $self->{'currentTab'} = $attr->{'id'};
                }
                elsif (exists $attr->{'class'} && $attr->{'class'} =~ /item-page-photos/)
                {
                    $self->{'insideImagesDiv'} = 1;
                }
                elsif (exists $self->{'insideImagesDiv'})
                {
                    $self->{'insideImagesDiv'}++;
                    if (exists $attr->{'id'} && $attr->{'id'} =~ /(item-image-(front|back|media))/)
                    {
                        $self->{'currentImage'} = $1;
                    }
                }
            }
            elsif ($tag eq 'td' && exists $self->{'currentTab'})
            {
                $self->{'currentFieldDepth'}++;
            }
            elsif ($tag eq 'img' && exists $self->{'currentImage'} && exists $attr->{'src'})
            {
                my $info  = $self->{'curInfo'};
                my $field = $self->_resolveFieldName($self->{'currentImage'});

                $info->{$field} = $attr->{'src'}
                    if $field;
            }
        }
    }

    sub _trim
    {
        my ($self, $text) = @_;
        chomp($text);
        $text =~ s/^\s+|\s+$//g;  # Remove leading and trailing whitespace
        return $text;
    }

    sub _normalizeDate
    {
        my ($self, $text) = @_;

        # trying several date format to normalize it (taken from GCGameSpot plugin)
        my $date = GCUtils::strToTime((lc $text),"%B %e %Y",$self->getLang());
        $date = GCUtils::strToTime($date,"%b %e %Y",$self->getLang());
        $date = GCUtils::strToTime($date,"%B %Y", $self->getLang());
        $date = GCUtils::strToTime($date,"%B %Y",$self->getLang());
        $date = GCUtils::strToTime($date,"%b %Y",$self->getLang());
        #$date = GCUtils::strToTime($date,"%Y",$self->getLang())
        #    if (! ($date =~ m|/|));
        $date = GCUtils::strToTime($date,"%Y",$self->getLang())
                if (! ($date =~ m|/|));

        return $date;
    }

    sub text
    {
        my ($self, $text) = @_;

        $text = $self->_trim($text);

        if ($self->{parsingList})
        {
            if ($self->{'insideItem'})
            {

                if ($text ne '' && $self->{'currentElement'})
                {
                    my $fieldName = $self->{'currentElement'};
                    if (!exists $self->{'currentItem'}->{$fieldName})
                    {
                        $self->{'currentItem'}->{$fieldName} = $text;
                    }
                }
            }
        }
        else
        {
            if (exists $self->{'currentFieldDepth'})
            {
                if ($self->{'currentFieldDepth'} == 1 && !exists $self->{'currentField'})
                {
                    my $field = $self->_resolveFieldName($text);

                    $self->{'currentField'} = $field
                        if $field;
                }
                elsif ($self->{'currentFieldDepth'} == 2)
                {
                    if (exists $self->{'currentField'} && $self->{'currentField'} ne '')
                    {
                        my $field = $self->{'currentField'};
                        my $info  = $self->{'curInfo'};

                        $text = $self->_normalizeDate($text)
                            if $field eq 'released';

                        $info->{$field} = $text;
                    }

                    delete $self->{'currentField'};
                    delete $self->{'currentFieldDepth'};
                }
            }
        }
    }

    sub end {
        my ($self, $tag) = @_;

        if ($self->{parsingList})
        {
            if ($tag eq 'div' && $self->{'insideItem'})
            {
                if ($self->{'insideItem'} == 1)
                {
                    push @{$self->{itemsList}}, $self->{'currentItem'};
                    $self->{'insideItem'}  = 0;
                    $self->{'itemIdx'}     = scalar @{$self->{itemsList}} - 1;
                    $self->{'currentItem'} = {};
                }
                else
                {
                    $self->{'insideItem'}--;
                }
            }
        }
        else
        {
            if ($tag eq 'div')
            {
                if ($self->{'currentTab'})
                {
                    delete $self->{'currentTab'}
                        if exists $self->{'currentTab'};
                    delete $self->{'currentImage'}
                        if exists $self->{'currentImage'};
                }

                if (exists $self->{'insideImagesDiv'})
                {
                    if ($self->{'currentImage'})
                    {
                        delete $self->{'currentImage'};
                    }

                    $self->{'insideImagesDiv'}--;
                    if (!$self->{'insideImagesDiv'})
                    {
                        delete $self->{'insideImagesDiv'};
                    }
                }
            }
        }
    }
}

1;

