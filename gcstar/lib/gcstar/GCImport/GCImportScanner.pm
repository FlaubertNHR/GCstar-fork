package GCImport::GCImportScanner;

###################################################
#
#  Copyright 2005-2010 Christian Jodar
#  Copyright 2016-2018 Kerenoc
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
use threads;
use threads::shared;

use GCImport::GCImportBase;

{
    package GCScannerDialog;

    use base 'GCModalDialog';

    use XML::Simple;
    use HTML::Entities;
    use IO::Socket::INET;

    # variables shared between threads used on Windows
    my $scanned :shared;       # input from scanning app
    my $scanResult :shared;    # result title to send to app
    my $scanLocation :shared;  # location set by the app
    my $scanTags :shared;      # tags set by the app
    my $apiVersion :shared;    # version of the API, 0 for legacy

    sub new
    {
        my ($proto, $parent, $lang, $model, $serverSocket, $port, $options) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($parent,
                                       $lang->{Waiting},
                                       'gtk-cancel' => 'cancel');
        bless($self, $class);

        $scanned = '';
        $scanResult = '_EMPTY_';
        $scanLocation = '';
        $scanTags = '';
        $apiVersion = '0';

        $self->{thr} = undef;
        $self->{timer} = undef;
        $self->{socket} = undef;

        $self->{lang} = $lang;
        $self->{model} = $model;
        $self->{options} = $options;
        $self->{accepted} = 0;

        my $table = new Gtk3::Grid();
        $table->set_row_spacing($GCUtils::halfMargin);
        $table->set_column_spacing($GCUtils::margin);
        $table->set_border_width($GCUtils::margin);
        $self->{previousLabel} = new GCLabel('');
        $self->{promptLabel} = new GCLabel($lang->{ScanPrompt});
        $table->attach($self->{previousLabel}, 0, 0, 1, 1);
        $table->attach($self->{promptLabel}, 0, 1, 1, 1);
        my $eanLabel = new GCLabel($lang->{EAN});
        $self->{ean} = new GCShortText;
        if ($serverSocket)
        {
            my $tmpSocket = IO::Socket::INET->new(
                Proto       => 'udp',
                PeerAddr    => '198.41.0.4', # a.root-servers.net
                PeerPort    => '53', # DNS
            );
            my $local_ip_address = $tmpSocket->sockhost;
            my $waitingMsg = '_ '.$local_ip_address." / ".$port.' _';
            $self->{ean}->setValue($waitingMsg);
            $self->{network} = 1;
            $self->{serverSocket} = $serverSocket;
        }
        else
        {
            $self->{ean}->signal_connect('activate' => sub {$self->response('apply')} );
        }
        $table->attach($eanLabel, 0, 2, 1, 1);
        $table->attach($self->{ean}, 1, 2, 1, 1);
        $self->get_content_area->pack_start($table, 1, 1, 0);
        $table->show_all;
        $self->setCancelLabel($lang->{Terminate});
        # $self->setOkLabel($lang->{Terminate});
        $self->get_action_area->remove(($self->get_action_area->get_children)[$self->{okPosition}]);

        return $self;
    }

    sub setPrevious
    {
        my ($self, $previous) = @_;
        my $label;

        return if $previous eq '_FIRST_';
        if ($previous)
        {
            $previous =~ s/\&/\&amp;/g;
            $previous =~ s/;/\&semi;/g;
            ($label = $self->{lang}->{Previous}) =~ s|%s|<b>$previous</b>|;
        }
        else
        {
            my $previous = $self->{previousCode};
            ($label = $self->{lang}->{NothingFound}) =~ s|%s|<b>$previous</b>|;
        }
        $self->{previousLabel}->set_markup($label);
        $self->{promptLabel}->set_label($self->{lang}->{ScanOtherPrompt});
    }

    sub readSocket
    {
        my ($self) = @_;
        my $result = $scanResult;

        Glib::Source->remove($self->{socketWatch}) if $self->{socketWatch};

        my $socket = $self->{socket};
        my $line = <$socket>;

        $scanned = '';
        return if ! $line;
        # $self->response('cancel') if !$line;

        my $xs = XML::Simple->new;
        my $scan = $xs->XMLin($line);
        my $code = $scan->{scan}->{content};

        $self->{ean}->setValue($code);
        $self->{previousCode} = $code;
        $scanned = $code if ($^O =~ /win32/i && $scanned ne '_STOP_'); #GTK3
        $apiVersion = '1' if defined $scan->{location};
        $scan->{location} = '' if ! $scan->{location} || ref($scan->{location}) eq 'HASH';
        $scanLocation = $scan->{location};
        $scan->{tags} = '' if ! $scan->{tags} || ref($scan->{tags}) eq 'HASH';
        $scanTags = $scan->{tags};

        $self->response('apply') if ($^O !~ /win32/i); #GTK3
        if ($^O =~ /win32/i)
        {
            lock($scanResult);
            threads::shared::cond_wait($scanResult) until $scanResult ne '_EMPTY_';
            $self->{socket}->write("<result><title>$scanResult</title></result>");
            $scanResult = '_EMPTY_';
        };
    }

    # processResult
    #
    #     send back the result of the GCstar search
    #
    sub processResult
    {
        my ($self, $previous) = @_;

        if ($^O =~ /win32/i)
        {
            lock($scanResult);
            $scanResult = $previous;
            threads::shared::cond_signal($scanResult);
        }
        else
        {
            $self->{socket}->write("<result><title>$previous</title></result>");
        }
    }

    sub waitForCode
    {
        my $self = shift;

        if ($^O !~ /win32/i)
        {
            # add_watch not working on Win32
            $self->{socketWatch} = Glib::IO->add_watch($self->{socket}->fileno,
            'in',
            sub {
                  $self->readSocket;
            });
        }
        else
        {
            $SIG{'KILL'} = sub {
                $self->{socket}->close if $self->{socket};
                threads->exit();
            };
            $self->{socket} = $self->{serverSocket}->accept
                if (! $self->{socket});

            my $loop = 100000;
            while ($loop && $scanned ne '_STOP_')
            {
                $self->readSocket;
                $loop--;
            }
        }
    }

    sub clock {
        my $self = shift;

        if ($scanned && $scanned ne '')
        {
            $self->{ean}->setValue($scanned);
            $scanned = '';
            $self->response('apply');
            return 0;
        }
        return 1;
    }

    sub eanToIsbn
    {
        my ($self, $code) = @_;
        return $code if $code !~ /978(\d{9})/;
        my $sub = $1;
        my $multiplier = 1;
        my $checkSum = 0;
        foreach (split(//, $sub))
        {
            $checkSum += $_ * $multiplier++;
        }
        $checkSum %= 11;
        $checkSum = 'X' if $checkSum == 10;
        print "\nScanner ISBN ".$sub.$checkSum;
        return $sub.$checkSum;
    }

    sub show
    {
        my $self = shift;
        my $thr = shift;

        $self->SUPER::show();
        $self->show_all;
        $self->showMe;
        if ($self->{network})
        {
            if (!$self->{accepted})
            {
                if ($^O =~ /win32/i)
                {
                    Glib::Object->set_threadsafe (1);
                    $self->{thr} = threads::async(\&waitForCode, $self)
                        if (! $self->{thr});
                    $self->{thr}->set_thread_exit_only(1);
                    $self->{timer} = Glib::Timeout->add (1000,\&clock, $self, $self->{thr});
                }
                else
                {
                    $self->{serverWatch} = Glib::IO->add_watch($self->{serverSocket}->fileno,
                        'in',
                        sub {
                            return if $self->{socket}; # connexion may trigger twice
                            $self->{socket} = $self->{serverSocket}->accept;
                            $self->{accepted} = 1;
                            $self->waitForCode;
                        });
                }
            }
            else
            {
                $self->waitForCode if ($^O !~ /win32/i);
            }
        }
        else
        {
            $self->{ean}->setValue('');
            $self->{ean}->grab_focus;
        }

        my $code = $self->run;
        $self->hide;

        my $location = $scanLocation;
        my $tags = $scanTags;
        my $value = $self->{ean}->getValue;
        return "$value|$location|$tags" if $code eq 'apply';

        Glib::Source->remove($self->{timer}) if ($self->{timer});
        $self->{socket}->close if ($self->{socket});
        $self->{serverSocket}->close if ($self->{serverSocket});
        $self->{socket} = undef;
        $self->{serverSocket} = undef;
        $scanned = '_STOP_';
        return undef;
    }
}

{
    package GCImport::GCImporterScanner;

    use base qw(GCImport::GCImportBaseClass);

    use IO::Socket;
    use GCPlugins;

    sub new
    {
        my $proto = shift;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new();

        bless ($self, $class);
        return $self;
    }

    sub wantsFieldsSelection
    {
        return 0;
    }

    sub wantsFileSelection
    {
        return 0;
    }

    sub hideFileSelection
    {
        return 1;
    }

    sub getFilePatterns
    {
       return ();
    }

    sub checkPortField
    {
        my ($self, $data) = @_;
        my ($parent, $list) = @{$data};
        my $model = $list->getValue ;
        $parent->{options}->{port}->set_sensitive($model eq 'Network') if $parent->{options}->{port};
    }

    sub getOptions
    {
        my $self = shift;

        my $pluginsList = '';
        my $nameEAN;
        foreach (@{$self->{model}->getPluginsNames})
        {
            my $plugin = $GCPlugins::pluginsMap{$self->{model}->getName}->{$_};
            if ($plugin->getEanField)
            {
                $pluginsList .= $plugin->getName . ',';
                $nameEAN = $plugin->getEanField;
            }
        }

        return [
            {
                name => 'type',
                type => 'options',
                label => 'Type',
                valuesList => 'Local,Network',
                default => 'Network',
                changedCallback => sub {shift; $self->checkPortField(@_)},
            },
            {
                name => 'port',
                type => 'number',
                label => 'Port',
                default => 50007,
                min => 1024,
                max => 65536,
            },
            {
                name => 'plugin',
                type => 'options',
                label => 'Plugin',
                valuesList => $pluginsList
            },
            {
                name => 'first',
                type => 'yesno',
                label => 'UseFirst',
                default => '1'
            },
            {
                name => 'overwriteItems',
                type => 'yesno',
                label => $self->{model}->{parent}->{lang}->{ImportOverwriteItems}." (".$nameEAN.")",
                default => '1'
            },
            {
                name => 'location',
                type => 'short text',
                label => 'PanelLocation',
                tooltip => 'LocationTooltip',
                default => '',
            },
            {
                name => 'tags',
                type => 'short text',
                label => 'PanelTags',
                tooltip => 'TagsTooltip',
                default => '',
            },
         ];
    }

    sub getModelName
    {
        my $self = shift;
        return $self->{model}->getName;
    }

    sub getBarCode
    {
        my ($self, $previous) = @_;

        $self->{dialog}->setPrevious($previous);
        return $self->{dialog}->show;
    }

    sub getItemsArray
    {
        my ($self, $file) = @_;
        my @result;

        #First we try to get the correct plugin
        my $plugin = $GCPlugins::pluginsMap{$self->{model}->getName}->{$self->{options}->{plugin}};

        my $titleField = $self->{model}->{commonFields}->{title};
        my $pass = 1; # currently only one pass supported

        my $i = 0;

        my $resultsDialog;
        if (!$self->{options}->{first})
        {
            $resultsDialog = $self->{options}->{parent}->getDialog('Results');
            $resultsDialog->setModel($self->{model}, $self->{model}->{fieldsInfo});
            $resultsDialog->setMultipleSelection(0);
        }

        my $socket;
        if ($self->{options}->{type} eq 'Network')
        {
            $socket = new IO::Socket::INET(
                LocalPort => $self->{options}->{port},
                Proto => 'tcp',
                Listen => 1,
                Reuse => 1
            );
        }

        $self->{dialog} = new GCScannerDialog($self->{options}->{parent},
                                              $self->getLang,
                                              $self->{model}->getName,
                                              $socket,
                                              $self->{options}->{port},
                                              $self->{options});
        my $previous = '_FIRST_';
        my $info;
        my $result;
        my $realModel = $self->getModelName;
        my $overwriteName = 'ean';
        $overwriteName = 'isbn' if ($realModel eq 'GCbooks' || $realModel eq 'GCcomics');

        while ($result = $self->getBarCode($previous))
        {
            $info = {};
            my ($search, $location, $tags) = split /\|/, $result, 3;

            $location = $self->{options}->{location} if ! $location;
            $tags = $self->{options}->{tags} if ! $tags;
            chomp $search;
            next if ! $search;
            $info->{$overwriteName} = $search;
            my $itemExists = 0;
            if ($self->{options}->{overwriteItems} && ! $self->{options}->{newList})
            {
                # search if the item is already in the current ollection
                my $allItems = $self->{model}->{parent}->{items}->{itemArray};
                my $nbItems = scalar @{$allItems};

                for (my $i=0; $i < $nbItems && ! $itemExists; $i++) {
                    if ($search eq @{$allItems}[$i]->{$overwriteName})
                    {
                        $itemExists = 1;
                        $info = @{$allItems}[$i];
                    }
                }
            }
            if (! $itemExists)
            {
              if ($plugin)
              {
                my $searchField = $plugin->getEanField;
                $plugin->{bigPics} = $self->{options}->{parent}->{options}->bigPics;

                # prepare the plugin
                $plugin->setProxy($self->{options}->{parent}->{options}->proxy);
                $plugin->setCookieJar($self->{options}->{parent}->{options}->cookieJar);
                # $_ contains the title to search
                $plugin->{title} = $search;
                $plugin->{pass} = $pass;
                $plugin->{type} = 'load';
                $plugin->{urlField} = $self->{model}->{commonFields}->{url};
                $plugin->setCacheWeb($self->{options}->{parent}->{options}->cacheWeb);
                $plugin->{searchField} = $searchField;
                $plugin->{nextUrl} = "" if ($pass == 1);

                #Initialize what will be pushed in the array
                $info = {$searchField => $search};

                $self->{options}->{parent}->setWaitCursor($self->{options}->{lang}->{StatusSearch}.' ('.$search.')');
                $plugin->load;

                my $itemNumber = $plugin->getItemsNumber;

                if ($itemNumber != 0)
                {
                    $plugin->{type} = 'info';
                    if (($itemNumber == 1) || ($self->{options}->{first}))
                    {
                        $plugin->{wantedIdx} = 0;
                    }
                    else
                    {
                        my $withNext = 0;
                        my @items = $plugin->getItems;
                        $resultsDialog->setWithNext(0);
                        $resultsDialog->setSearchPlugin($plugin);
                        $resultsDialog->setList($search, @items);
                        $resultsDialog->show;
                        if ($resultsDialog->{validated})
                        {
                            $plugin->{wantedIdx} = $resultsDialog->getItemsIndexes->[0];
                        }
                    }
                    $info = $plugin->getItemInfo;
                    $info->{$plugin->getEanField} = $search if (! $info->{$plugin->getEanField});
                    $self->{options}->{parent}->{defaultPictureSuffix} = $plugin->getDefaultPictureSuffix;
                    my $title = $info->{$titleField};

                    foreach my $field(@{$self->{model}->{managedImages}})
                    {
                        $info->{$field} = '' if $info->{field} && $info->{$field} eq 'empty';
                        next if !$info->{$field};
                        ($info->{$field}) = $self->{options}->{parent}->downloadPicture($info->{$field}, $title);
                    }
                }
              }
            }
            # Add the default values
            my $defaultInfo = $self->{model}->getDefaultValues;
            $info->{$titleField} = $info->{$overwriteName} if ! defined $defaultInfo->{$overwriteName};
            # $info->{name} = '' if ($realModel eq 'GCcomics');
            foreach my $field(keys %$defaultInfo)
            {
                next if exists $info->{$field};
                $info->{$field} = $defaultInfo->{$field};
            }
            $previous = ($realModel eq 'GCcomics')
                ? $info->{series}." ".$info->{volume}." ".$info->{title}
                : $info->{$titleField};
            # set location from scanner
            if ($location)
            {
                $info->{location} = $location;
                $info->{place} = $location if ($self->{model}->{collection}->{name} eq 'GCfilms');
                # $self->getModelName yields an error, replaced by the full path to the name
            }
            # set tags for scanner
            $info->{tags} = () if ($info->{tags} eq "");
            if (ref($info->{tags}) ne 'ARRAY')
            {
                my $tag = $info->{tags};
                $info->{tags} = ();
                if ($tag)
                {
                    my @array1 = ( $tag );
                    my @array2 = ( \@array1 );
                    $info->{tags} = \@array2;
                }
            }
            if ($tags)
            {
                foreach my $tag (split /;/, $tags)
                {
                    my $found = 0;
                    foreach my $item(@{$info->{tags}})
                    {
                        if (ref($item) eq 'ARRAY')
                        {
                            $found = 1 if grep ( /^$tag$/, @{$item});
                        }
                        else
                        {
                            $found = 1 if ($item =~ /$tag/);
                        }
                    }
                    push @{$info->{tags}}, [$tag] if ! $found;
                }
            }
            $self->{dialog}->processResult($previous) if $socket;
            push @result, $info;
            $self->{options}->{parent}->restoreCursor;
        }
        $socket->close if $socket;
        return \@result;
    }

    sub getEndInfo
    {
        my $self = shift;
        my $message;
        return $message;
    }
}

1;
