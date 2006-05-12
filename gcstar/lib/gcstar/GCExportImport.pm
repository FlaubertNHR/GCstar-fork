package GCExportImport;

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

{
    package GCExportImportBase;
    
    sub setLangName
    {
        my ($self, $langName) = @_;
        
        $self->{langName} = $langName;
    }
    
    sub getLang
    {
        my ($self) = @_;
    
        if (! $self->{lang})
        {
            my $langFile = $self->{moduleName};
            my %tmpLang;
            eval "use GCLang::".$self->{langName}."::$langFile\n";
            eval "%tmpLang = %GCLang::".$self->{langName}."::".$langFile."::lang";
            $self->{lang} = \%tmpLang;
        }
        return $self->{lang};
    }

    sub getName
    {
        my $self = shift;
        
        return $self->getLang->{Name};
    }
    
    sub setModel
    {
        my ($self, $model) = @_;
        $self->{model} = $model;
    }
    
    sub new
    {
        my ($proto) = @_;
        my $class = ref($proto) || $proto;
        
        (my $moduleName = $class) =~ s/(GC..port)er/$1/;
        
        my $self = {moduleName => $moduleName};
        bless($self, $class);
        return $self;
    }
}

use Gtk2;

{
    package GCExportImportDialog;
    use base 'Gtk2::Dialog';

    sub selectFile
    {
        my ($widget, $self) = @_;
        
        my $dialog;
        if ($self->{module}->wantsDirectorySelection)
        {
            $dialog = $self->{directoryDialog};
        }
        else
        {
            $dialog = $self->{fileDialog};
        }        
        
        $dialog->set_filename($self->{file}->get_text);
        $dialog->set_pattern_filter($self->{module}->getFilePatterns)
            if ($self->{type} eq 'import');
        
		my $response = $dialog->run;
		if ($response eq 'ok')
		{
	            $self->{file}->set_text($dialog->get_filename);
		}
        $dialog->hide;
    }

    sub showMe
    {
        my $self = shift;

        $self->present;
    }

    sub show
    {
        my $self = shift;
        $self->SUPER::show();
        $self->show_all;
        
        $self->{fileVbox}->hide if ! $self->{module}->wantsFileSelection;
        
        $self->resize(1,1);
        my $ok = 0;
        while (!$ok)
        {
            my $response = $self->run;
            if ($response eq 'ok')
            {
                if (($self->{module}->wantsFieldsSelection)
                    && (scalar @{$self->{fields}} == 0))
                {
                    my $dialog = Gtk2::MessageDialog->new($self,
                                                              [qw/modal destroy-with-parent/],
                                                              'error',
                                                              'ok',
                                                              $self->{parent}->{lang}->{ImportExportFieldsEmpty});

                    $dialog->set_position('center-on-parent');
                    $dialog->run();
                    $dialog->destroy;
                    next;
                }
                my $file = $self->{file}->getValue;
                if ($file || ! $self->{module}->wantsFileSelection)
                {
                    my %options = $self->getOptions;     
                    $self->addOptions(\%options);
                    #$options{model} = $self->{parent}->{model};
                    $options{file} = $file;
                    $options{lang} = $self->{parent}->{lang};
                    $options{fields} = $self->{fields};
                    $options{fieldsInfo} = $self->{parent}->{items}->{fieldsInfo};
                    $options{originalList} = $self->{parent}->{items};
                    $options{parent} = $self->{parent};
                    
                    my $info = $self->{module}->process(\%options);
                    if ($info)
                    {
                        my $dialog = Gtk2::MessageDialog->new($self,
                                                              [qw/modal destroy-with-parent/],
                                                              'info',
                                                              'ok',
                                                              $info);

                        $dialog->set_position('center-on-parent');
                        $dialog->run();
                        $dialog->destroy ;
                    }
                }
                else
                {
                    my $dialog = Gtk2::MessageDialog->new($self,
                                                          [qw/modal destroy-with-parent/],
                                                          'error',
                                                          'ok',
                                                          $self->{parent}->{lang}->{ImportExportFileEmpty});

                    $dialog->set_position('center-on-parent');
                    $dialog->run();
                    $dialog->destroy;
                
                    next;
                }
            }
            $ok = 1;
        }
        $self->hide;
    }

    sub setModule
    {
        my ($self, $module) = @_;

        $self->set_title($self->{title}." [".$module->getName."]");
        
        if ($module->wantsDirectorySelection)
        {
            $self->{file}->setType('select-folder', 0);
        }
        else
        {
            $self->{file}->setType($self->{fileType}, $self->{withFilter});
        }
        $self->{file}->setPatternFilter($module->getFilePatterns)
            if ($self->{type} eq 'import');

        foreach ($self->{optionsVbox}->get_children)
        {
            $self->{optionsVbox}->remove($_);
        }
        
        $module->setModel($self->{parent}->{model});
        #    if $self->{type} eq 'export';
        $self->{module} = $module;
        my %options;
        my $option;
        foreach $option (@{$module->getOptions})
        {
            my $label = $module->getLang->{$option->{label}};
            my $widget;
            my $vExpand = 0;
            my $type = $option->{type};
            my $value = ((exists $module->{options}) ? $module->{options}->{$option->{name}} : $option->{default});
            if ($type eq 'checkBox')
            {
                $widget = new Gtk2::CheckButton($label);
                $widget->set_active($value);
            }
            elsif ( ($type eq 'shortText') || 
                      ($type eq 'longText') ||
                      ($type eq 'number') ||
                      ($type eq 'list') ||
                      ($type eq 'fileSelection'))
            {
                my $hExpand = 0;
                $widget = new Gtk2::HBox(0,0);
                $widget->pack_start(new Gtk2::Label($label), 0,0,0);
                my $in;

                if ($type eq 'shortText')
                {
                    $in = new Gtk2::Entry;
                    $in->set_text($value);
                    $hExpand = 1;
                }
                elsif ($type eq 'longText')
                {
                    my $text = new Gtk2::TextView;
                    $text->set_editable(1);
                    $text->set_wrap_mode('word');
                    $in = new Gtk2::ScrolledWindow;
                    $in->set_border_width(2);
                    $in->set_shadow_type('in');
                    $in->set_policy('automatic', 'automatic');
                    $in->set_size_request(-1,$option->{height});
                    $in->add($text);
                    $hExpand = 1;
                    $vExpand = 1;
                }
                elsif ($type eq 'number')
                {
                    my  $adj = Gtk2::Adjustment->new($value, $option->{min}, $option->{max}, 1, 1, 0) ;
                    $in = new Gtk2::SpinButton($adj, 0, 0);
                }
                elsif ($type eq 'fileSelection')
                {
                    $in = new GCFile($self, $label, 'open');
                }
                elsif ($type eq 'list')
                {
                    $in = new Gtk2::OptionMenu();
                    my $menu = new Gtk2::Menu();
                    my @values = split m/,/, $option->{valuesList};
                    my $i = 0;
                    my $current;
                    foreach (@values)
                    {
                        my $label = $_;
                        $label = $module->getLang->{$_}
                            if ($module->getLang->{$_});
                        my $item = Gtk2::MenuItem->new_with_label($label);
                        $current = $i if ($_ eq $value);
                        $menu->append( $item);
                        $i++;
                    }
                    $menu->set_active($current);
                    $in->set_menu($menu);
                }
                $widget->pack_start($in, $hExpand,$hExpand,5);
                if ($option->{buttonLabel})
                {
                    my $button = Gtk2::Button->new($module->getLang->{$option->{buttonLabel}});
                    $button->signal_connect('clicked' => $option->{buttonCallback}, [$self,$in]);
                    $widget->pack_start($button, 0, 0, 5);
                }
            }
            elsif ($type eq 'colorSelection')
            {
                $widget = new Gtk2::HBox(0,0);
                $widget->pack_start(new Gtk2::Label($label), 0,0,0);
                my $entry = new Gtk2::Entry;
                $entry->set_text($value);
                $widget->pack_start($entry, 1,1,5);

                my $button = Gtk2::Button->new_from_stock('gtk-select-color');
                $button->signal_connect('clicked' => sub {
                    my $dialog = new Gtk2::ColorSelectionDialog($label);
                    my $previous = Gtk2::Gdk::Color->parse($entry->get_text);
                    $dialog->colorsel->set_current_color($previous) if $previous;
                    my $response = $dialog->run;
                    if ($response eq 'ok')
                    {
                        my $color = $dialog->colorsel->get_current_color;
                        my $red = $color->red / 257;
                        my $blue = $color->blue / 257;
                        my $green = $color->green / 257;
                        my $colorString = sprintf ("#%X%X%X", $red, $blue, $green);
                        $entry->set_text($colorString);
                    }
                    $dialog->destroy;
                });
                $widget->pack_start($button, 0,0,0);
            }
            
            $self->{optionsVbox}->pack_start($widget,$vExpand,$vExpand,5);
            $options{$option->{name}} = $widget;
        }
        
        $self->{optionsVbox}->pack_start(new Gtk2::HSeparator, 0, 0, 5)
            if ($module->wantsImagesSelection) || ($module->wantsFieldsSelection);
        
        $options{withPictures} = new Gtk2::CheckButton($self->{parent}->{lang}->{ExportWithPictures});
        if ($module->wantsImagesSelection)
        {
            my $value = ((exists $module->{options}) ? $module->{options}->{withPictures} : 1);
            $options{withPictures}->set_active($value);
            $self->{optionsVbox}->pack_start($options{withPictures},0,0,0);
            $options{withPictures}->show;
        }
        else
        {
            $options{withPictures}->set_active(1);
        }
        
        if ($module->wantsFieldsSelection)
        {
            my $hboxFields = new Gtk2::HBox(0,0);
            $hboxFields->set_border_width(0);
            my $button = new Gtk2::Button($self->{fieldsButtonLabel});
            $self->{parent}->{tooltips}->set_tip($button,
                                     $self->{fieldsTip});
            $hboxFields->pack_start($button,1,1,20);
            my $margin = 0;
            $margin = 5 if ($module->wantsImagesSelection);
            $self->{optionsVbox}->pack_start($hboxFields,0,0,$margin);
            $button->signal_connect('clicked' => sub {
                $self->{fieldsDialog}->show;
            });
        }

        $self->{options} = \%options;
        $self->{optionsVbox}->show_all;
    }
    
    sub getOptions
    {
        my $self = shift;
        my %result;
        
        foreach (keys %{$self->{options}})
        {
            my $value;
            my $widget = $self->{options}->{$_};
            if ($widget->isa('Gtk2::HBox'))
            {
                $widget = ($widget->get_children)[1];
                if ($widget->isa('Gtk2::Entry'))
                {
                    $value = $widget->get_text;
                }
                elsif ($widget->isa('Gtk2::SpinButton'))
                {
                    $value = $widget->get_value;
                }
                elsif ($widget->isa('Gtk2::OptionMenu'))
                {
                    $value = $widget->child->get_label;
                }
                elsif ($widget->isa('Gtk2::ScrolledWindow'))
                {
                    my $buffer = $widget->child->get_buffer;
                    $value = $buffer->get_text($buffer->get_start_iter,
                                               $buffer->get_end_iter, 1);
                }
                elsif ($widget->isa('GCFile'))
                {
                    $value = $widget->getValue;
                }
            }
            elsif ($widget->isa('Gtk2::CheckButton'))
            {
                $value = $widget->get_active
            }
            $result{$_} = $value;
        }
        
        return %result;
    }
    
    sub new
    {
        my ($proto, $parent, $title, $type) = @_;
        my $class = ref($proto) || $proto;
        my $self  = $class->SUPER::new($title,
                              $parent,
                              [qw/modal destroy-with-parent/],
                              @GCDialogs::okCancelButtons
                              );

        $self->{parent} = $parent;
        $self->{title} = $title;
        $self->{lang} = $parent->{lang};
        $self->{fields} = [];
        $self->{type} = $type;
        
        $self->{optionsVbox} = new Gtk2::VBox(0,0);

        $self->{fileVbox} = new Gtk2::VBox(0,0);

        my $sep = new Gtk2::HSeparator;
        my $hbox = new Gtk2::HBox(0,0);
        my $labelFile = new Gtk2::Label($parent->{lang}->{ImportExportFile});
        $hbox->pack_start($labelFile,0,0,5);
        
        $self->{fileType} = ($type eq 'import') ? 'open' : 'save';        
        $self->{withFilter} = ($self->{type} eq 'import') ? 1 : 0;
        $self->{file} = new GCFile($self,
                                   $parent->{lang}->{ImportExportSave},
                                   $self->{fileType},
                                   $self->{withFilter});
#        my $button = Gtk2::Button->new_from_stock('gtk-open');
#        $button->signal_connect('clicked', \&selectFile, $self);
        $hbox->pack_start($self->{file},1,1,5);
#        $hbox->pack_start($button,0,0,5);


        $self->{fileVbox}->pack_start($sep, 0, 0, 2);
        $self->{fileVbox}->pack_start($hbox, 0, 0, 10);

        $self->vbox->set_homogeneous(0);
        $self->vbox->pack_start($self->{optionsVbox},1,1,12);
        $self->vbox->pack_start($self->{fileVbox}, 0, 0, 0);
        

        #$type = ($type eq 'import') ? 'open' : 'save';
#        my $withFilter = ($self->{type} eq 'import') ? 1 : 0;
#        $self->{fileDialog} = new GCFileChooserDialog($parent->{lang}->{ImportExportSave}, $parent, $type, $withFilter);
#        $self->{directoryDialog} = new GCFileChooserDialog($parent->{lang}->{ImportExportSave}, $parent, 'select-folder', 0);

        bless ($self, $class);
        return $self;
    }
    
}

1;
