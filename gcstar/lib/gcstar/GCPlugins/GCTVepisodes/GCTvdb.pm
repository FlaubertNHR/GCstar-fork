package GCPlugins::GCTVepisodes::GCTvdb;

###################################################
#
#  Copyright 2005-2007 Tian
#  Copyright 2018-2026 Kerenoc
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

use strict;

use GCPlugins::GCTVepisodes::GCTVepisodesCommon;


{
    package GCPlugins::GCTVepisodes::GCPluginTvdb;

    use base qw(GCPlugins::GCTVepisodes::GCTVepisodesPluginsBase);

    use XML::Simple;
    use Encode;

    sub parse
    {
        my ($self, $page) = @_;

        if ($page =~ /^local:/)
        {
            # add episode info to serie info
            $self->{curInfo} = { %{$self->{itemsList}[$self->{wantedIdx}]} };
            return;
        }

        # HTML web page from drag and drop
        if ($page =~ /^<!DOCTYPE html/)
        {
            if ($self->{loadedUrl} =~ /seasons/)
            {
                $page =~ s/.*artwork\/upload[^"]*series=//s;
                $page =~ s/".*//s;

                return if ($page !~ /^(\d+)&season=(\d+)/);
                $self->{seriesid} = $1;
                $self->{seasonid} = $2;
                $self->{curInfo}->{nextUrl} = "https://www.thetvdb.com/api/A8CC4AF70D0385F3/series/".$self->{seriesid}."/all/".$self->siteLanguage().".xml";
                return;
            }
            elsif ($self->{loadedUrl} =~ /episodes\/()/)
            {
                $page =~ s/.*"(\/series\/[^\/]*\/seasons\/official\/\d+)//s;
                $self->{curInfo}->{nextUrl} = "https://www.thetvdb.com".$1;
                return;
            }
            else
            {
               $page =~ s/.*favorite_button"[^"]*"series" data-id="//s;
               $page =~ s/".*//s;
               return if ($page !~ /^\d+$/);
               $self->{seriesid} = $page;
               $self->{curInfo}->{nextUrl} = "https://www.thetvdb.com/api/A8CC4AF70D0385F3/series/".$self->{seriesid}."/all/".$self->siteLanguage().".xml";
               return;
            }
        }

        # XML API
        my $xml;
        my $xs = XML::Simple->new;

        if ($self->{pass} eq 1)
        {
            # Searching on series name
            $xml = $xs->XMLin(
                $page,
                ForceArray => ['Series'],
                KeyAttr    => []
            );

            foreach my $series ( @{$xml->{Series}})
            {
                $self->{itemIdx}++;
                $self->{itemsList}[$self->{itemIdx}]->{nextUrl} = "https://www.thetvdb.com/api/A8CC4AF70D0385F3/series/".$series->{id}."/all/".$self->siteLanguage().".xml";
                $self->{itemsList}[$self->{itemIdx}]->{name} = $series->{SeriesName};
                $self->{itemsList}[$self->{itemIdx}]->{firstaired} = $series->{FirstAired}
                    if (! (ref($series->{FirstAired}) eq 'HASH'));
                $self->{itemsList}[$self->{itemIdx}]->{synopsis} = $series->{Overview};
            }
        }
        else
        {
            if ($self->{parsingList})
            {
                # Searching on episodes
                $xml = $xs->XMLin(
                    $page,
                    ForceArray => ['Episode'],
                    KeyAttr    => [],

                );

                foreach my $episode (@{$xml->{Episode}})
                {
                    $self->{itemIdx}++;
                    $self->{itemsList}[$self->{itemIdx}]->{name} = $episode->{EpisodeName}
                        if (!ref($episode->{EpisodeName}));
                    $self->{itemsList}[$self->{itemIdx}]->{season} = $episode->{SeasonNumber};
                    $self->{itemsList}[$self->{itemIdx}]->{episode} = $episode->{EpisodeNumber};
                    $self->{itemsList}[$self->{itemIdx}]->{director} = $episode->{Director}
                        if (!ref($episode->{Director}));
                    $self->{itemsList}[$self->{itemIdx}]->{writer} = $episode->{Writer}
                        if (!ref($episode->{Writer}));
                    $self->{itemsList}[$self->{itemIdx}]->{overview} = $episode->{Overview}
                        if (!ref($episode->{Overview}));
                    $self->{itemsList}[$self->{itemIdx}]->{image} = "https://thetvdb.com/banners/".$episode->{filename}
                        if (!ref($episode->{filename}));
                    $self->{itemsList}[$self->{itemIdx}]->{series} = $xml->{Series}->{SeriesName}
                        if (!ref($xml->{Series}->{SeriesName}));
                    $self->{itemsList}[$self->{itemIdx}]->{synopsis} = $xml->{Series}->{Overview}
                        if (!ref($xml->{Series}->{Overview}));
                    $self->{itemsList}[$self->{itemIdx}]->{firstaired} = $xml->{Series}->{FirstAired}
                        if (!ref($xml->{Series}->{FirstAired}));
                    $self->{itemsList}[$self->{itemIdx}]->{actors} = $xml->{Series}->{Actors}
                        if (!ref($xml->{Series}->{Actors}));
                    $self->{itemsList}[$self->{itemIdx}]->{genre} = $xml->{Series}->{Genre}
                        if (!ref($xml->{Series}->{Genre}));
                    $self->{itemsList}[$self->{itemIdx}]->{runtime} = $xml->{Series}->{Runtime}
                        if (!ref($xml->{Series}->{Runtime}));
                    $self->{itemsList}[$self->{itemIdx}]->{url}  = "local://www.thetvdb.com/?tab=episode&seriesid=".$episode->{seriesid}."&seasonid=".$episode->{seasonid}."&id=".$episode->{id}."&lid=".$self->siteLanguageCode();
                }
            }
            elsif ($self->{pass} != 2)
            {
                # Process a given url
                $xml = $xs->XMLin(
                    $page,
                    ForceArray => ['Episode'],
                    KeyAttr    => [],
                );

                # Need to grab the generic series info too
                my $response = $self->loadPage('https://www.thetvdb.com/api/A8CC4AF70D0385F3/series/'.$xml->{Episode}[0]->{seriesid}.'/'.$self->siteLanguage().'.xml');
                my $seriesxml = $xs->XMLin(
                    $response,
                    ForceArray => ['Series'],
                    KeyAttr    => [],
                );
                my $episode = $xml->{Episode}[0];
                if ($self->{episodeid})
                {
                    foreach my $ep (@{$xml->{Episode}})
                    {
                        next if ($ep->{id} != $self->{episodeid});
                        $episode = $ep;
                    }
                }
                $self->{curInfo}->{season} = $episode->{SeasonNumber};
                $self->{curInfo}->{episode} = $episode->{EpisodeNumber};
                $self->{curInfo}->{name} = $episode->{EpisodeName};
                $self->{curInfo}->{director} = $episode->{Director}
                        if (!ref($episode->{Director}));
                $self->{curInfo}->{title} = $self->{curInfo}->{name};
                $self->{curInfo}->{series} = $seriesxml->{Series}[0]->{SeriesName};
                $self->{curInfo}->{director} = $episode->{Director}
                    if (!ref($episode->{Director}));
                $self->{curInfo}->{director} =~ s/^\|//;
                $self->{curInfo}->{director} =~ s/\|$//;
                $self->{curInfo}->{firstaired} = $episode->{FirstAired}
                    if (!ref($episode->{FirstAired}));
                $self->{curInfo}->{firstaired} =~ s/(.*)-(.*)-(.*)/$3\/$2\/$1/;
                $self->{curInfo}->{writer} = $episode->{Writer}
                    if (!ref($episode->{Writer}));
                $self->{curInfo}->{writer} =~ s/^\|//;
                $self->{curInfo}->{writer} =~ s/\|$//;

                if (!ref($seriesxml->{Series}[0]->{Actors}))
                {
                    my $actorString = $seriesxml->{Series}[0]->{Actors};
                    $actorString =~ s/^\|//;
                    $actorString =~ s/\|$//;
                    for my $actor (split(/\|/, $actorString))
                    {
                        push @{$self->{curInfo}->{actors}}, [$actor];
                    }
                }

                if (!ref($seriesxml->{Series}[0]->{Genre}))
                {
                    my $genreString = $seriesxml->{Series}[0]->{Genre};
                    $genreString =~ s/^\|//;
                    $genreString =~ s/\|$//;
                    for my $genre (split(/\|/, $genreString))
                    {
                        push @{$self->{curInfo}->{genre}}, [$genre];
                    }
                }

                $self->{curInfo}->{time} =  $seriesxml->{Series}[0]->{Runtime};
                $self->{curInfo}->{image} = "https://thetvdb.com/banners/".$episode->{filename}
                        if (!ref($episode->{filename}));
                $self->{curInfo}->{synopsis} = $episode->{Overview}
                    if (!ref($episode->{Overview}));
                $self->{curInfo}->{webPage}  = "https://www.thetvdb.com/?tab=episode&seriesid=".$episode->{seriesid}."&seasonid=".$episode->{seasonid}."&id=".$episode->{id}."&lid=".$self->siteLanguageCode();
            }
            else
            {
                $self->{curInfo}->{season} = $self->{itemsList}[$self->{wantedIdx}]->{season};
                $self->{curInfo}->{episode} = $self->{itemsList}[$self->{wantedIdx}]->{episode};
                $self->{curInfo}->{name} = $self->{itemsList}[$self->{wantedIdx}]->{name};
                $self->{curInfo}->{series} = $self->{itemsList}[$self->{wantedIdx}]->{series};
                $self->{curInfo}->{synopsis} = $self->{itemsList}[$self->{wantedIdx}]->{synopsis};
                $self->{curInfo}->{director} = $self->{itemsList}[$self->{wantedIdx}]->{director};
                $self->{curInfo}->{director} =~ s/^\|//;
                $self->{curInfo}->{director} =~ s/\|$//;
                $self->{curInfo}->{firstaired} = $self->{itemsList}[$self->{wantedIdx}]->{firstaired};
                $self->{curInfo}->{firstaired} =~ s/(.*)-(.*)-(.*)/$3\/$2\/$1/;
                $self->{curInfo}->{writer} = $self->{itemsList}[$self->{wantedIdx}]->{writer};
                $self->{curInfo}->{writer} =~ s/^\|//;
                $self->{curInfo}->{writer} =~ s/\|$//;

                my $actorString = $self->{itemsList}[$self->{wantedIdx}]->{actors};
                $actorString =~ s/^\|//;
                $actorString =~ s/\|$//;
                for my $actor (split(/\|/, $actorString))
                {
                    push @{$self->{curInfo}->{actors}}, [$actor];
                }

                my $genreString = $self->{itemsList}[$self->{wantedIdx}]->{genre};
                $genreString =~ s/^\|//;
                $genreString =~ s/\|$//;
                for my $genre (split(/\|/, $genreString))
                {
                    push @{$self->{curInfo}->{genre}}, [$genre];
                }
                $self->{curInfo}->{time} = $self->{itemsList}[$self->{wantedIdx}]->{runtime};
                $self->{curInfo}->{image} = $self->{itemsList}[$self->{wantedIdx}]->{image};
                $self->{curInfo}->{synopsis} .= "\n"
                    if ($self->{curInfo}->{synopsis} && $self->{itemsList}[$self->{wantedIdx}]->{overview});
                $self->{curInfo}->{synopsis} .= "\n".$self->{model}->{lang}->{Episode}." :\n".$self->{itemsList}[$self->{wantedIdx}]->{overview}
                    if ($self->{itemsList}[$self->{wantedIdx}]->{overview});
                $self->{curInfo}->{webPage} = $self->{itemsList}[$self->{wantedIdx}]->{url};
            }
        }
    }

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();
        bless ($self, $class);

        $self->{curName} = undef;
        $self->{curUrl} = undef;

        return $self;
    }

    sub preProcess
    {
        my ($self, $html) = @_;

        return $html;
    }

    sub getSearchUrl
    {
    my ($self, $word) = @_;
        return "https://www.thetvdb.com/api/GetSeries.php?seriesname=$word&language=".$self->siteLanguage();
    }

    sub getItemUrl
    {
        my ($self, $url) = @_;
        if (!$url)
        {
            # If we're not passed a url, return a hint so that gcstar knows what type
            # of addresses this plugin handles
            $url = "https://www.thetvdb.com";
        }
        elsif (index($url, "api") < 0)
        {
            # Url isn't for the tvdb api, so we need to find the episode id
            # and return a url corresponding to the api page for this movie

            if ($url =~ /\/episodes\/(\d+)/)
            {
                $self->{episodeid} = $1;
            }
        }
        return $url;
    }

    sub changeUrl
    {
        my ($self, $url) = @_;
        # Make sure the url is for the api, not the main movie page
        return $self->getItemUrl($url);
    }

    sub getNumberPasses
    {
        return 2;
    }

    sub getName
    {
        return "Tvdb (EN)";
    }

    sub needsLanguageTest
    {
        return 1;
    }

    sub testURL
    {
        my ($self, $url) = @_;
        if ($url =~ /[\?&]lid=([0-9]+)*/)
        {
            my $id = $1;
            return ($id == $self->siteLanguageCode());
        }
        else
        {
            return ($self->siteLanguageCode() eq 7);
        }

    }

    sub getReturnedFields
    {
        my $self = shift;

        if ($self->{pass} == 1)
        {
            $self->{hasField} = {
                name => 1,
                firstaired => 1,
            };
        }
        else
        {
            $self->{hasField} = {
                name => 1,
                season => 1,
                episode => 1,
            };
        }
    }

    sub getAuthor
    {
        return 'Zombiepig';
    }

    sub getLang
    {
        return 'EN';
    }

    sub isPreferred
    {
        return 1;
    }

    sub getCharset
    {
        my $self = shift;

        return "UTF-8";
    }

    sub decodeEntitiesWanted
    {
        return 0;
    }

    sub siteLanguage
    {
        my $self = shift;

        return 'en';
    }

    sub siteLanguageCode
    {
        my $self = shift;

        return 7;
    }

}

1;
