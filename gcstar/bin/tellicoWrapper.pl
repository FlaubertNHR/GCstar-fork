#!/usr/bin/perl

use strict;
use utf8;

my $tmpFile = '/tmp/gcstar2tellico';

use FindBin qw($RealBin);
$ENV{GCS_BIN_DIR} = $RealBin;
($ENV{GCS_LIB_DIR} = $ENV{GCS_BIN_DIR}) =~ s/bin\/?$/lib\/gcstar/;
($ENV{GCS_SHARE_DIR} = $ENV{GCS_BIN_DIR}) =~ s/bin\/?$/share\/gcstar/;
use lib File::Spec->canonpath("$RealBin/../lib/gcstar");
$ENV{XDG_CONFIG_HOME} = $ENV{'HOME'}.'/.config' if ! exists $ENV{XDG_CONFIG_HOME};
$ENV{GCS_CONFIG_HOME} = $ENV{XDG_CONFIG_HOME}.'/gcstar';
$ENV{GCS_CONFIG_FILE} = $ENV{GCS_CONFIG_HOME}.'/GCstar.conf';


use GCData;
use GCDisplay;
use GCExport;
use GCPlugins;
use GCModel;
use GCOptions;
my $options = new GCOptionLoader($ENV{GCS_CONFIG_FILE}, 1);

#my $modelName = $ARGV[0];
#my $pluginName = $ARGV[1];
#my $exportName = $ARGV[2];
#my $title = $ARGV[3];

my $modelName = 'GCfilms';
my $pluginName = 'DVDFr.com';
my $exportName = 'Tellico';
my $title = $ARGV[0];

my $parent = 
{
    options => $options
};

my $modelFactory = new GCModelsCache($parent);
my $model = $modelFactory->getModel($modelName);
my @data;
GCPlugins::loadPlugins;
GCExport::loadExporters;
my $plugin = $pluginsMap{$modelName}->{$pluginName};
$plugin->{title} = $title;
$plugin->{type} = 'load';
$plugin->{urlField} = $model->{commonFields}->{url};
$plugin->load;
my $itemNumber = $plugin->getItemsNumber();
$plugin->{type} = 'info';
for (my $i = 0;
        $i < $itemNumber;
        $i++)
{
    $plugin->{wantedIdx} = $i;
    push @data, $plugin->getItemInfo;
}

my $exporter;
foreach (@exportersArray)
{
    if ($_->getName eq $exportName)
    {
        $exporter = $_;
        last;
    }
}
$exporter->setModel($model);
my $exportOptions = {};
$exportOptions->{file} = $tmpFile;
$exportOptions->{collection} = $tmpFile;
$exportOptions->{items} = \@data;
$exportOptions->{defaultImage} = $ENV{GCS_SHARE_DIR}.'/no.jpg';

$exporter->process($exportOptions);

open OUT, $tmpFile;
print $_ while (<OUT>);
close $tmpFile;
#unlink $tmpFile;
