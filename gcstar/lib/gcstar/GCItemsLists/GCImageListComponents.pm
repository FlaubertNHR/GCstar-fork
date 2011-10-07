package GCImageListComponents;

###################################################
#
#  Copyright 2005-2011 Christian Jodar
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

{
    package GCImageBox;
    
    use GCUtils;
    use GCStyle;
    use base "Gtk2::EventBox";
    use File::Temp qw/ tempfile /;
    
    @GCImageBox::ISA = ('Gtk2::EventBox');
    
    sub new
    {
        my ($proto, $container, $info) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new;
        bless ($self, $class);
        
        $self->{info} = $info;
        $self->{container} = $container;
        $self->{style} = $container->{style};
        $self->{model} = $container->{parent}->{model};
        
        $self->can_focus(1);
        # We store the index of the displayed data
        my $image = new Gtk2::Image;
        my $displayedImage = GCUtils::getDisplayedImage($info->{picture},
                                                        undef,
                                                        $container->{parent}->{options}->file,
                                                        $container->{collectionDir});

        my $pixbuf = $self->createPixbuf($displayedImage, $info->{borrower}, $info->{favourite}, $info->{idx}, 0);

        #$self->{tooltips}->set_tip($eventBox, $info->{title}, '');

        if (! $self->{style}->{withImage})
        {
            $self->modify_bg('normal', $self->{style}->{inactiveBg});
        }

        $image->set_from_pixbuf($pixbuf);
        # ONLY FOR DEBUG
        $self->{picture} = $displayedImage;
        $self->add($image);
        $self->set_size_request($container->{style}->{vboxWidth}, $container->{style}->{vboxHeight});
        $self->show_all;
        
        return $self;
    }
    
    sub refreshInfo
    {
        my ($self, $info) = @_;
        my $displayedImage = GCUtils::getDisplayedImage($info->{picture},
                                                        undef,
                                                        $self->{container}->{parent}->{options}->file,
                                                        $self->{container}->{collectionDir});

        my $pixbuf = $self->createPixbuf($displayedImage, $info->{borrower}, $info->{favourite}, $info->{idx}, 0);
        $self->{previousPixbuf} = $pixbuf->copy;
        $self->child->set_from_pixbuf($pixbuf);
        
    }
    
    sub setInfo
    {
        my ($self, $idx, $info) = @_;
        $self->{idx} = $idx;
        $self->{info} = $info;
        
        $self->signal_handler_disconnect($self->{mouseHandler})
            if $self->{mouseHandler};
        $self->{mouseHandler} = $self->signal_connect('button_press_event' => sub {
            my ($widget, $event) = @_;

            if (($event->type ne '2button-press') && !(($event->button eq 3) && ($widget->{selected})))
            {
                my $state = $event->get_state;
                my $keepPrevious = 0;
                if ($state =~ /control-mask/)
                {
                    $widget->{container}->select($widget->{idx}, 0, 1);
                }
                elsif ($state =~ /shift-mask/)
                {
                    $widget->{container}->restorePrevious;
                    $widget->{container}->selectMany($widget->{idx});
                }
                else
                {
                    $widget->{container}->select($widget->{idx});
                }
                $widget->{container}->setPreviousSelectedDisplayed($widget->{idx});
        
                #$self->{parent}->display($widget->{idx}) unless $event->type eq '2button-press';
                $widget->{container}->{parent}->display(keys %{$widget->{container}->{selectedIndexes}});
            }
            
            $widget->{container}->{parent}->displayInWindow if $event->type eq '2button-press';
            $widget->{container}->{parent}->{context}->popup(undef, undef, undef, undef, $event->button, $event->time) if ($event->button eq 3);
            $widget->grab_focus;
            $widget->{container}->{container}->setCurrentList($widget->{container});
        });

        $self->signal_handler_disconnect($self->{keyHandler})
            if $self->{keyHandler};

        $self->{keyHandler} = $self->signal_connect('key-press-event' => sub {
            my ($widget, $event) = @_;
            my $displayed = $self->{container}->{idxToDisplayed}->{$widget->{idx}};
            my $key = Gtk2::Gdk->keyval_name($event->keyval);
            if ($key eq 'Delete')
            {
                $widget->{container}->{parent}->deleteCurrentItem;
                return 1;
            }
            if (($key eq 'Return') || ($key eq 'space'))
            {
                $widget->{container}->{parent}->displayInWindow;
                return 1;
            }
            my $unicode = Gtk2::Gdk->keyval_to_unicode($event->keyval);
            if ($unicode)
            {
                $self->{container}->showSearch(pack('U',$unicode));
                $self->{container}->{searchTimeOut} = Glib::Timeout->add(4000, sub {
                    $self->hideSearch;
                    $self->{container}->{searchTimeOut} = 0;
                    return 0;
                });
            }
            else
            {
                ($key eq 'Right')      ? $displayed++ :
                ($key eq 'Left')       ? $displayed-- :
                ($key eq 'Down')       ? $displayed += $widget->{container}->{columns} : 
                ($key eq 'Up')         ? $displayed -= $widget->{container}->{columns} :
                ($key eq 'Page_Down')  ? $displayed += ($widget->{style}->{pageCount} * $widget->{container}->{columns}):
                ($key eq 'Page_Up')    ? $displayed -= ($widget->{style}->{pageCount} * $widget->{container}->{columns}):
                ($key eq 'Home')       ? $displayed = 0 :
                ($key eq 'End')        ? $displayed = $widget->{container}->{displayedNumber} - 1 :
                                         return 1;

                return 1 if ($displayed < 0) || ($displayed >= scalar @{$widget->{container}->{boxes}});
                my $column = $displayed % $widget->{container}->{container}->{columns};                
                my $valueIdx = $widget->{container}->{displayedToIdx}->{$displayed};
#                my $keepPrevious = 0;
                my $state = $event->get_state;
                if ($state =~ /control-mask/)
                {
                    $widget->{container}->select($self->{idx}, 0, 1);
                    delete $widget->{container}->{previousSelectedDisplayed};
                }
                elsif ($state =~ /shift-mask/)
                {
                    $widget->{container}->{previousSelectedDisplayed} = $widget->{container}->{idxToDisplayed}->{$widget->{idx}}
                        if !exists $widget->{container}->{previousSelectedDisplayed};
                    $widget->{container}->restorePrevious;
                    $widget->{container}->selectMany($widget->{idx});
                }
                else
                {
                    $widget->{container}->select($valueIdx);
                    delete $widget->{container}->{previousSelectedDisplayed};
                }
                
                $widget->{container}->{parent}->display($valueIdx);
                $widget->{container}->{container}->setCurrentList($self);
                $widget->{container}->{boxes}->[$displayed]->grab_focus;
                $widget->{container}->showCurrent unless (($key eq 'Left')  && ($column != ($self->{columns} - 1)))
                                       || (($key eq 'Right') && ($column != 0));
            }
            return 1;
            
        });
        
    }
    
    sub highlight
    {
        my ($self, $keepPrevious) = @_;
        return if $self->{selected};
        $self->{selected} = 1;
        if (! $self->{style}->{withImage})
        {
            $self->modify_bg('normal', $self->{style}->{activeBg});
        }
        my $pixbuf = $self->child->get_pixbuf;
        #$self->{previousPixbuf} = undef unless $keepPrevious;
        $self->{previousPixbuf} = $pixbuf->copy unless $keepPrevious;;
        $pixbuf->saturate_and_pixelate($pixbuf, 1.8, 0);
        $pixbuf = $pixbuf->composite_color_simple ($pixbuf->get_width, $pixbuf->get_height, 'nearest',220, 128, $self->{style}->{activeBgValue}, $self->{style}->{activeBgValue});
        $self->child->set_from_pixbuf($pixbuf);
    }
    
    sub unhighlight
    {
        my ($self) = @_;

        $self->modify_bg('normal', $self->{style}->{inactiveBg})
            if (! $self->{style}->{withImage});
        $self->child->set_from_pixbuf($self->{previousPixbuf})
            if $self->{previousPixbuf};
        $self->{selected} = 0;
    }
    
    sub createPixbuf
    {
        my ($self, $displayedImage, $borrower, $favourite, $fileIdx, $isReplace, $forceEnhancement) = @_;
        my $pixbuf = undef;
        
        my $gcsautoid = $self->{info}->{autoid};
        my $title = $self->{info}->{title};
        
        $title =~ s/[^a-zA-Z0-9]*//g;
        $self->{fileIdx} = $fileIdx;
        
        # Item has a picture assigned
        if ($displayedImage)
        {
            my $cacheFilename = $self->{container}->{imagesDir}.$gcsautoid.".".$title.".cache.".$self->{container}->{parent}->{options}->listImgSize;
            $cacheFilename .= ".overlay"
                if $self->{style}->{useOverlays};
          
            # Does cached image file exist? 
            if (!(-e $cacheFilename) || $isReplace)
            {
                # Need to generate the cached images, if original picture exists
                $self->createImageCache($displayedImage, $self->{style}->{useOverlays})
                    if (-e $displayedImage);
            }
            
            # Grab cached image
            eval {
                $pixbuf = Gtk2::Gdk::Pixbuf->new_from_file($cacheFilename);
            };
        }

        # No picture assigned or using assigned picture failed, so use collection default
        if ($@ || !$pixbuf)
        {
            my $cacheFilename = $self->{container}->{imagesDir}.$gcsautoid.".".$title.".cache.".$self->{container}->{parent}->{options}->listImgSize;
                        $cacheFilename .= ".overlay"
                if $self->{style}->{useOverlays};

            # Does cached image file exist? 
            if (!(-e $cacheFilename) || $isReplace)
            {
                # Need to generate the cached images
                $self->createImageCache($self->{container}->{parent}->{defaultImage}, $self->{style}->{useOverlays})
                    if (-e $self->{container}->{parent}->{defaultImage});
            }            
            $pixbuf = Gtk2::Gdk::Pixbuf->new_from_file($cacheFilename);
        }

        my $width;
        my $height;
        my $boxWidth = $self->{style}->{imgWidth};
        my $boxHeight = $self->{style}->{imgHeight};

        my $overlay;
        my $imgWidth;
        my $imgHeight;
        my $targetOverlayHeight;
        my $targetOverlayWidth;
        my $pixbufTempHeight;
        my $pixbufTempWidth;
        my $alpha = 1;

        if ($self->{style}->{useOverlays})
        {
            # Need to call this to get the overlay padding        
            ($imgWidth, $imgHeight, $overlay) = $self->getDestinationImgSize(1, 2,
                                                                    $pixbuf->get_width,
                                                                    $pixbuf->get_height);                    
        }
        $width = $pixbuf->get_width;
        $height = $pixbuf->get_height;
        
        # Do the composition

        if ($self->{style}->{useOverlays})
        {
            if ($self->{style}->{withImage})
            {
                # Using background, so center accordingly
                my $offsetX = 5 * $self->{style}->{factor} + (($boxWidth - ($width + $overlay->{paddingLeft} + $overlay->{paddingRight})) / 2);
                my $offsetY = 15 * $self->{style}->{factor} + ($boxHeight - ($height + $overlay->{paddingTop} + $overlay->{paddingBottom}));

                # Make an empty pixbuf to work within
                my $tempPixbuf =Gtk2::Gdk::Pixbuf->new('rgb', 1, 8,
                                                $self->{style}->{backgroundPixbuf}->get_width,
                                                $self->{style}->{backgroundPixbuf}->get_height);
                $tempPixbuf->fill(0x00000000);

                # Place cover in pixbuf
                $pixbuf->composite($tempPixbuf,
                                      $offsetX + $overlay->{paddingLeft}, $offsetY + $overlay->{paddingTop}, 
                                      $width , $height,
                                      $offsetX + $overlay->{paddingLeft}, $offsetY + $overlay->{paddingTop}, 
                                      1, 1, 
                                      'nearest', 255);
                $pixbuf = $tempPixbuf;
 
                # Composite overlay picture
                $self->{style}->{overlayPixbuf}->composite($pixbuf,
                                                  $offsetX, $offsetY,
                                                  $width + $overlay->{paddingLeft} + $overlay->{paddingRight},
                                                  $height + $overlay->{paddingTop} + $overlay->{paddingBottom},
                                                  $offsetX, $offsetY,
                                                  ($width + $overlay->{paddingLeft} + $overlay->{paddingRight}) / $self->{style}->{overlayPixbuf}->get_width,
                                                  ($height + $overlay->{paddingTop} + $overlay->{paddingBottom}) / $self->{style}->{overlayPixbuf}->get_height, 
                                                  'nearest', 255);

                # Overlay borrower image if required
                if ($borrower && ($borrower ne 'none'))
                {
                   # De-saturate borrowed items
                   $pixbuf->saturate_and_pixelate($pixbuf, .1, 0);
                   $self->{style}->{lendPixbuf}->composite($pixbuf,
                                                  $pixbuf->get_width - $self->{style}->{lendPixbuf}->get_width - $offsetX,
                                                  $offsetY + $height + $overlay->{paddingTop} + $overlay->{paddingBottom} - $self->{style}->{lendPixbuf}->get_height,
                                                  $self->{style}->{lendPixbuf}->get_width, $self->{style}->{lendPixbuf}->get_height,
                                                  $pixbuf->get_width - $self->{style}->{lendPixbuf}->get_width - $offsetX,
                                                  $offsetY + $height + $overlay->{paddingTop} + $overlay->{paddingBottom} - $self->{style}->{lendPixbuf}->get_height,
                                                  1, 1, 
                                                  'nearest', 255);
                }

                # Overlay favourite image if required
                if ($favourite)
                {
                   $self->{style}->{favPixbuf}->composite($pixbuf,
                                                  $pixbuf->get_width - $self->{style}->{favPixbuf}->get_width - $offsetX,
                                                  $offsetY,
                                                  $self->{style}->{favPixbuf}->get_width, $self->{style}->{favPixbuf}->get_height,
                                                  $pixbuf->get_width - $self->{style}->{favPixbuf}->get_width - $offsetX,
                                                  $offsetY,
                                                  1, 1, 
                                                  'nearest', 255);
                }

                # Create and apply reflection if required
                if ($self->{style}->{withReflect})
                {
                    my $reflect;
                    $reflect = $pixbuf->flip(0);
                    $reflect->composite(
                        $pixbuf,
                        0, 2 * ($offsetY + $height + $overlay->{paddingTop} + $overlay->{paddingBottom}) - $pixbuf->get_height,
                        $pixbuf->get_width,
                        2 * ($pixbuf->get_height - $height - $offsetY - $overlay->{paddingTop} - $overlay->{paddingBottom}) - (10 * $self->{style}->{factor}),
                        0, 2 * ($offsetY + $height + $overlay->{paddingTop} + $overlay->{paddingBottom}) - $pixbuf->get_height,
                        1, 1,
                        'nearest', 100
                    );

                    # Apply foreground fading
                    $self->{style}->{foregroundPixbuf}->composite(
                        $pixbuf,
                        0, 0,
                        $pixbuf->get_width, $pixbuf->get_height,
                        0, 0,
                        1, 1,
                        'nearest', 255
                    );
                }

                # Heft created pixbuf onto background
                my $bgPixbuf = $self->{style}->{backgroundPixbuf}->copy;
                $pixbuf->composite($bgPixbuf,
                                      0,0,
                                      $pixbuf->get_width , $pixbuf->get_height,
                                      0,0,
                                      1, 1, 
                                      'nearest', 255);
                $pixbuf = $bgPixbuf;

            }
            else
            {
                # Not using background, so we need to make an empty pixbuf which is right size for overlay first
                my $tempPixbuf =Gtk2::Gdk::Pixbuf->new('rgb', 1, 8,
                                                $width + $overlay->{paddingLeft} + $overlay->{paddingRight},
                                                $height + $overlay->{paddingTop} + $overlay->{paddingBottom});
                $tempPixbuf->fill(0x00000000);
                            
                # Now, place list image inside empty pixbuf
                $pixbuf->composite($tempPixbuf,
                                      $overlay->{paddingLeft}, $overlay->{paddingTop}, 
                                      $width , $height,
                                      $overlay->{paddingLeft}, $overlay->{paddingTop}, 
                                      1, 1, 
                                      'nearest', 255 * $alpha);
                $pixbuf = $tempPixbuf;

                # Place overlay on top of pixbuf
                $self->{style}->{overlayPixbuf}->composite($pixbuf,
                                                  0, 0,
                                                  $width + $overlay->{paddingLeft} + $overlay->{paddingRight},
                                                  $height + $overlay->{paddingTop} + $overlay->{paddingBottom},
                                                  0, 0,
                                                  ($width + $overlay->{paddingLeft} + $overlay->{paddingRight}) / $self->{style}->{overlayPixbuf}->get_width,
                                                  ($height + $overlay->{paddingTop} + $overlay->{paddingBottom}) / $self->{style}->{overlayPixbuf}->get_height, 
                                                  'nearest', 255 * $alpha);

                # Overlay borrower image if required
                if ($borrower && ($borrower ne 'none'))
                {
                   # De-saturate borrowed items
                   $pixbuf->saturate_and_pixelate($pixbuf, .1, 0);

                   $self->{style}->{lendPixbuf}->composite($pixbuf,
                                                  $pixbuf->get_width - $self->{style}->{lendPixbuf}->get_width,
                                                  $pixbuf->get_height - $self->{style}->{lendPixbuf}->get_height,
                                                  $self->{style}->{lendPixbuf}->get_width, $self->{style}->{lendPixbuf}->get_height,
                                                  $pixbuf->get_width - $self->{style}->{lendPixbuf}->get_width,
                                                  $pixbuf->get_height - $self->{style}->{lendPixbuf}->get_height,
                                                  1, 1, 
                                                  'nearest', 255);
                }

                # Overlay favourite image if required
                if ($favourite)
                {
                   $self->{style}->{favPixbuf}->composite($pixbuf,
                                                  $pixbuf->get_width - $self->{style}->{favPixbuf}->get_width,
                                                  0,
                                                  $self->{style}->{favPixbuf}->get_width, $self->{style}->{favPixbuf}->get_height,
                                                  $pixbuf->get_width - $self->{style}->{favPixbuf}->get_width,
                                                  0,
                                                  1, 1, 
                                                  'nearest', 255);
                }

            }
        }
        else
        {
            # No overlays, nice and simple

            # Overlay borrower image if required
            if ($borrower && ($borrower ne 'none'))
            {
               # De-saturate borrowed items
               $pixbuf->saturate_and_pixelate($pixbuf, .1, 0);
               $self->{style}->{lendPixbuf}->composite($pixbuf,
                                              $width - $self->{style}->{lendPixbuf}->get_width - $self->{style}->{factor},
                                              $height - $self->{style}->{lendPixbuf}->get_height - $self->{style}->{factor},
                                              $self->{style}->{lendPixbuf}->get_width, $self->{style}->{lendPixbuf}->get_height,
                                              $width - $self->{style}->{lendPixbuf}->get_width - $self->{style}->{factor},
                                              $height - $self->{style}->{lendPixbuf}->get_height - $self->{style}->{factor},
                                              1, 1, 
                                              'nearest', 255);
            }

            # Overlay favourite image if required
            if ($favourite)
            {
               $self->{style}->{favPixbuf}->composite($pixbuf,
                                              $width - $self->{style}->{favPixbuf}->get_width - $self->{style}->{factor},
                                              $self->{style}->{factor},
                                              $self->{style}->{favPixbuf}->get_width, $self->{style}->{favPixbuf}->get_height,
                                              $width - $self->{style}->{favPixbuf}->get_width - $self->{style}->{factor},
                                              $self->{style}->{factor},
                                              1, 1, 
                                              'nearest', 255);
            }

            my $reflect;
            $reflect = $pixbuf->flip(0)
                if $self->{style}->{withReflect};

            my $offsetX = 5 * $self->{style}->{factor} + (($boxWidth - $width) / 2);
            my $offsetY = 15 * $self->{style}->{factor} + ($boxHeight - $height);
            if ($self->{style}->{withImage})
            {
                my $bgPixbuf = $self->{style}->{backgroundPixbuf}->copy;
                $pixbuf->composite($bgPixbuf,
                                   $offsetX, $offsetY, 
                                   $width, $height,
                                   $offsetX, $offsetY,
                                   1, 1, 
                                   'nearest', 255);
                $pixbuf = $bgPixbuf;
            }

            if ($self->{style}->{withReflect})
            {
                $reflect->composite(
                    $pixbuf,
                    $offsetX, $height + $offsetY,
                    $width, $pixbuf->get_height - $height - $offsetY - (10 * $self->{style}->{factor}),
                    $offsetX, $height + $offsetY,
                    1, 1,
                    'nearest', 100
                );

                # Apply foreground fading
                $self->{style}->{foregroundPixbuf}->composite(
                    $pixbuf,
                    0, 0,
                    $pixbuf->get_width, $pixbuf->get_height,
                    0, 0,
                    1, 1,
                    'nearest', 255
                );
            }
        }
        return $pixbuf;
    }
    
    # Resizes artwork to required sizes and saves copies of the images, for fast loading
    sub createImageCache
    {
        my ($self, $srcImage, $useOverlays) = @_;

        # Load in the original source image
        my $origPixbuf = Gtk2::Gdk::Pixbuf->new_from_file($srcImage);
        
        my $gcsautoid = $self->{info}->{autoid};
        my $title = $self->{info}->{title};
        $title =~ s/[^a-zA-Z0-9]*//g;
        
        # Make sure destination directory exists
        if ( ! -e $self->{container}->{imagesDir})
        {
            mkdir($self->{container}->{imagesDir});
        }

        # Get original picture format
        my ($picFormat, $picWidth, $picHeight) = Gtk2::Gdk::Pixbuf->get_file_info($srcImage);

        # Loop through possible sizes
        for (my $size = 0; $size < 5; $size++) {
            my $imgWidth;
            my $imgHeight;
            my $overlay;
            
            my $cacheFilename = $self->{container}->{imagesDir}.$gcsautoid.".".$title.".cache.".$size;
            $cacheFilename .= ".overlay"
                if $useOverlays;

            # Get size for cached image
            ($imgWidth, $imgHeight, $overlay) = $self->getDestinationImgSize($useOverlays, $size,
                                                                            $picWidth,
                                                                            $picHeight);                    
            
            # Scale pixbuf and save
            my $scaledPixbuf = GCUtils::scaleMaxPixbuf($origPixbuf, $imgWidth, $imgHeight, 0, 0);
            if ($picFormat->{name} eq 'jpeg')
            {
                $scaledPixbuf->save ($cacheFilename, 'jpeg', quality => '99');        
            }
            else
            {
                $scaledPixbuf->save ($cacheFilename, 'png');                    
            }
        }
    }

    # Calculates height and width of list image
    sub getDestinationImgSize
    {
        my ($self, $useOverlays, $size, $origWidth, $origHeight) = @_;
        
        my $imgWidth;
        my $imgHeight;
        my $overlay;
        
        # No overlays
        $imgWidth = (exists $self->{container}->{parent}->{model}->{collection}->{options}->{defaults}->{listImageWidth})
              ? $self->{container}->{parent}->{model}->{collection}->{options}->{defaults}->{listImageWidth}
              : 120;
        $imgHeight = (exists $self->{container}->{parent}->{model}->{collection}->{options}->{defaults}->{listImageHeight})
                           ? $self->{container}->{parent}->{model}->{collection}->{options}->{defaults}->{listImageHeight}
                           : 160;
                               
        if ($useOverlays)
        {
            # Overlays
            
            # Calculate size of list image with proportional size of overlay padding added
            my $pixbufTempHeight = (($self->{style}->{overlayPaddingTop} + $self->{style}->{overlayPaddingBottom})/$self->{style}->{overlayPixbuf}->get_height + 1) * $origHeight;
            my $pixbufTempWidth = (($self->{style}->{overlayPaddingLeft} + $self->{style}->{overlayPaddingRight})/$self->{style}->{overlayPixbuf}->get_width + 1) * $origWidth;

            # Find out target size of overlay, keeping the same ratio as the size calculated above (ie, list image + relative padding)
            my $ratio = $pixbufTempHeight / $pixbufTempWidth;
            my $targetOverlayHeight;
            my $targetOverlayWidth;
            if (($pixbufTempWidth > $imgWidth) || ($pixbufTempHeight > $imgHeight))
            {
                if (($pixbufTempWidth * $imgHeight/$pixbufTempHeight) < $imgHeight )
                {
                    $targetOverlayHeight = $imgHeight;
                    $targetOverlayWidth = int($imgHeight / $ratio);
                }
                else
                {
                    $targetOverlayHeight = int( $imgWidth * $ratio);
                    $targetOverlayWidth =  $imgWidth;
                }
            }
            else
            {
                # Special case when image is small enough and doesn't need to be resized
                $targetOverlayHeight = $pixbufTempHeight;
                $targetOverlayWidth = $pixbufTempWidth;
            }

            # Calculate final offset amounts for target size of overlay
            $overlay->{paddingLeft} = int($self->{style}->{overlayPaddingLeft} * $targetOverlayWidth / $self->{style}->{overlayPixbuf}->get_width);
            $overlay->{paddingRight} = int($self->{style}->{overlayPaddingRight} * $targetOverlayWidth / $self->{style}->{overlayPixbuf}->get_width);
            $overlay->{paddingTop} = int($self->{style}->{overlayPaddingTop} * $targetOverlayHeight / $self->{style}->{overlayPixbuf}->get_height);
            $overlay->{paddingBottom} = int($self->{style}->{overlayPaddingBottom} * $targetOverlayHeight / $self->{style}->{overlayPixbuf}->get_height);

            $imgWidth = $imgWidth - $overlay->{paddingLeft} - $overlay->{paddingRight};
            $imgHeight = $imgHeight - $overlay->{paddingTop} - $overlay->{paddingBottom};
        }   

        my $factor = ($size == 0) ? 0.5
                        : ($size == 1) ? 0.8
                        : ($size == 3) ? 1.5
                        : ($size == 4) ? 2
                        : 1;                        
        $imgWidth *= $factor;
        $imgHeight *= $factor;
        
        return ($imgWidth, $imgHeight, $overlay);
    }
    
}

1;
