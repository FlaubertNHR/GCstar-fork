{
    package GCLang::NL::GCImport::GCImportCSV;

    use utf8;
###################################################
#
#  Auteursrecht 2005-2009 Tian
#
#  Dit bestand is onderdeel van GCstar.
#
#  GCstar is gratis software; je kan het verspreiden en/ of wijzigen
#  onder de voorwaarden van de GNU General Public License zoals gepubliceerd door
#  de Free Software Foundation; ofwel versie 2 van de licentie, of
#  (op uw keuze) een latere versie.
#
#  GCstar wordt verspreid in de hoop dat het nuttig zal zijn
#  maar ZONDER ENIGE GARANTIE, zelfs zonder de impliciete garantie van
#  Verkoopbaarheid of geschiktheid voor een bepaald doel. Zie de
#  GNU General Public License voor meer details.
#
#  Je zou een kopie van de GNU General Public License moeten ontvangen hebben
#  samen met GCstar; zo niet, schrijf naar de Free Software
#  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA
#
###################################################
    
    use strict;
    use base 'Exporter';

    our @EXPORT = qw(%lang);

    our %lang = (
        'Charset' => 'Tekenset',
        'Header' => 'Negeer eerste lijn',
        'LabelsFirstLine' => 'Veldnamen op de eerste regel',
        'FieldsWithQuotes' => 'Velden tussen aanhalingstekens',
        'Separator' => 'Separator',
        'Plugin' => 'Webpagina te gebruiken',
        'UseFirst' => 'Selecteer de eerste bij een groot aantal resultaten',
        'SearchField' => 'Search for items using',
     );
}

1;
