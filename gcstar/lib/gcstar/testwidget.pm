# Sloppiest coded thing ever, solely used as a quick way to test rating widget, then blast it away asap


use GCWidgets;
use Gtk2 -init;

my $window = Gtk2::Window->new;
$window->set_title ('Rating widget test');
$window->set_border_width (6);
$window->signal_connect (delete_event => sub { Gtk2->main_quit; 1 });


my $notebook = Gtk2::Notebook->new;
$window->add ($notebook);
my $vbox = Gtk2::VBox->new;
$notebook->add ($vbox);

my $pig = GCRatingWidget->new (maxStars=>10,rating=>5);
$vbox->pack_start ($pig, 1, 1, 0);
my $pig2 = GCRatingWidget->new (maxStars=>10,rating=>1,direction=>'RTL');

$vbox->pack_start ($pig2, 1, 1, 0);

$window->show_all;
$pig2->set_rating(3);

Gtk2->main;
