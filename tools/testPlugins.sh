#! bash
#
# testPlugins.sh
#
# script to execute some GCstar commands to check that some plugins are still working
#

if [ -x ${GCSTAR+x} ]
then
    echo "Environment variables to set : GCSTAR GCSTAR_LOG TEMP"
    exit
fi

# location of GCstar main program
#GCSTAR=
# directory for GCstar log
#GCSTAR_LOG=
# direction for temporay files and cached files
#TEMP=
# normal test => 1, debug of the test script => 3
GCS_DEBUG_PLUGIN_PHASE=3

alias perl="$PERL_BIN"
alias

test_site() {
  echo "=============================================================================="
  echo '=====     ' $3 $5
  echo ''

  # collection type
  C=$2
  # root for test files
  T=Test_$1

  rm -r ${T}_$3_*
  
  # test download from web site
  perl "$GCSTAR" -x --collection $C -w "$4" -o ${T}_$3.gcs --download "$5"
  cp $GCSTAR_LOG/gcstar.log ${T}_$3_$RANDOM.log
  
  wc  ${T}_$3.gcs
  
  # test saving a gcs file
  perl "$GCSTAR" -x --collection $C \
       -o ${T}_$3_new.gcs ${T}_$3.gcs
  wc  ${T}_$3_new.gcs

  # test export
  perl "$GCSTAR" -x --collection $C -e HTML \
       --exportprefs "template=>Shelf,title=>$1" \
       -o ${T}_$3.html ${T}_$3.gcs
  perl "$GCSTAR" -x -e External  --exportprefs "zip=>1" \
       -o ${T}_$3.gcz  ${T}_$3.gcs
  perl "$GCSTAR" -x -e CSV \
       -o ${T}_$3.csv ${T}_$3.gcs
  perl "$GCSTAR" -x -e Tellico \
       -o ${T}_$3.tc ${T}_$3.gcs

  # test download and export
  perl "$GCSTAR" -x --collection $C -w "$4" -e HTML \
       --exportprefs "template=>Shelf,title=>My Collection,collection=>tmp.gcs" \
       -o ${T}_$3_new.html --download "$5"

  # test import from Tellico
  perl "$GCSTAR" -x --collection $C -i Tellico \
       -o ${T}_$3_Tellico.gcs ${T}_$3.tc
  wc ${T}_$3_Tellico.gcs

  echo "______________________________________________________________________________" 
  echo "GCS files"
  echo $(grep -E 'title=|name=' ${T}_$3.gcs | wc) ${T}_$3.gcs
  echo $(grep -E 'title=|name=' ${T}_$3_new.gcs | wc) ${T}_$3_new.gcs
  echo $(grep -E 'title=|name=' ${T}_$3_Tellico.gcs | wc) ${T}_$3_Tellico.gcs
  echo "______________________________________________________________________________"
  echo "HTML files" 
  echo $(grep '<h2>' ${T}_$3.html | wc) ${T}_$3.html
  echo $(grep '<h2>' ${T}_$3_new.html | wc) ${T}_$3_new.html
  echo "______________________________________________________________________________"
  echo "CSV file" 
  echo $(cat ${T}_$3.csv | wc) ${T}_$3.csv
  echo $(grep -i "$5" ${T}_$3.csv | wc) ${T}_$3.csv
  echo "________________________________________"
  echo "Tellico file" 
  echo $(grep '<entry>' ${T}_$3.tc | wc) ${T}_$3.tc
  echo ""
  echo ""
}

collection_header() {
    echo "=============================================================================="
    echo "=====  $1  ====="
    echo "=============================================================================="
    echo ""
}

test_Books() {
    collection_header "BOOKS                                                           "
    test_site Books GCbooks "AmazonCA" "Amazon (CA)" "Harry Potter"
    test_site Books GCbooks "AmazonDE" "Amazon (DE)" "Das Jesus Video"
    test_site Books GCbooks "AmazonFR" "Amazon (FR)" "A la recherche du temps perdu"
    test_site Books GCbooks "AmazonUK" "Amazon (UK)" "David Copperfield"
    test_site Books GCbooks "AmazonUS" "Amazon (US)" "East of Eden"
    test_site Books GCbooks "Bdphile"  "Bdphile"     "Aquablue"
    test_site Books GCbooks "FnacFR"   "Fnac (FR)"   "A la recherche du temps perdu"
    test_site Books GCbooks "GBooks"   "Google Books" "Harry Potter"
    test_site Books GCbooks "nooSFere" "nooSFere"    "Harry Potter"

    # plugins to check
    test_site Books GCbooks "BibliotekaNarodowa" "Biblioteka Narodowa" "Harry Potter" # http://alpha.bn.org.pl/search*pol
    test_site Books GCbooks "Bokkilden" "Bokkilden" "Harry Potter" # https://www.bokkilden.no/enkeltSok.do?enkeltsok=harry+potter&search=&rom=MP
    test_site Books GCbooks "Chapitre.com" "Chapitre.com" "Harry Potter"
    test_site Books GCbooks "Le-Livre" "Le-Livre" "Harry Potter"
    # test_site Books GCbooks "DoubanBook" "Douban Book" "Harry Potter" # require a change in plugin name

    # plugins that don't work but may be fixed (website available)
    #test_site Books GCbooks "Adlibris (FI)" "Adlibris (FI)" "xxx" https://www.adlibris.com/fi/haku?q=harry+potter
    #test_site Books GCbooks "Adlibris (SV)" "Adlibris (SV)" "xxx" https://www.adlibris.com/se/sok?q=harry+potter
    #test_site Books GCbooks "Bol" "#" "Harry Potter" http://www.mondadoristore.it/search/?g=Harry+potter&crc=600&bld=15&swe=N&escal=S&accum=N
    #test_site Books GCbooks "Buscape" "#Buscape" "Harry Potter" http://www.buscape.com.br/livros/harry-potter
    #test_site Books GCbooks "Casadelibro" "#Casadelibro" "Harry Potter" https://www.casadellibro.com/libros-harry-potter/151
    #test_site Books GCbooks "Fnac (PT)" "# Fnac (PT)" "Harry Potter" https://www.fnac.pt/SearchResult/ResultList.aspx?SCat=0%211&Search=harry+potter&sft=1&sa=0
    #test_site Books GCbooks "InternetBookShop" "#InternetBookShop" "Harry Potter"
    #test_site Books GCbooks "ISBNdb" "#ISBNdb" "9789544464912" http://isbndb.com/search/all?query=9789544464912
    #test_site Books GCbooks "Mediabooks" "#Mediabooks" "Harry Potter"
    #test_site Books GCbooks "Merlin" "#Merlin" "Harry Potter"
    #test_site Books GCbooks "NUKat" "#NUKat" "Harry Potter"
    #test_site Books GCbooks "Saraiva" "#Saraiva" "Harry Potter"

    # plugin for sites that closed
    # Alapage InternetBokHandeln LiberOnWeb Mareno
}

test_Films() {
    collection_header "FILMS                                                           "
    test_site Films GCfilms Allmovie          "Allmovie"                "Avatar"
    test_site Films GCfilms Allocine          "Allocine.fr"             "Avatar"
    test_site Films GCfilms AmazonDE          "Amazon (DE)"             "Avatar"
    test_site Films GCfilms AmazonFR          "Amazon (FR)"             "Avatar"
    test_site Films GCfilms AmazonUK          "Amazon (UK)"             "Avatar"
    test_site Films GCfilms AmazonUS          "Amazon (US)"             "Avatar"
    test_site Films GCfilms Animator          "Animator"                "Avatar"
    test_site Films GCfilms AnimatorEN        "AnimatorEN"              "PEK" 
    test_site Films GCfilms Animeka           "Animeka.com"             "Avatar"
    test_site Films GCfilms CSFD              "CSFD.cz"                 "Avatar"
    test_site Films GCfilms Douban            "豆瓣 - Douban"            "Avatar"
    test_site Films GCfilms DVDEmpire         "DVDEmpire (EN)"          "Avatar"
    test_site Films GCfilms DVDPost           "DVDPost.be"              "Avatar"   
    test_site Films GCfilms FilmAffinityEN    "Film affinity (EN)"      "Avatar"
    test_site Films GCfilms FilmAffinityES    "Film affinity (ES)"      "Avatar"
    test_site Films GCfilms FilmUP            "FilmUP"                  "Avatar"
    test_site Films GCfilms FilmWeb           "FilmWeb"                 "Avatar"
    test_site Films GCfilms InternetBooksop   "IBS - Internet Bookshop" "Avatar" 
    test_site Films GCfilms IMDb              "IMDb"                    "Avatar"
    test_site Films GCfilms MovieCovers       "MovieCovers.com"         "Avatar"
    test_site Films GCfilms MovieMeter        "MovieMeter.nl"           "Avatar"
    test_site Films GCfilms OdeonHU           "odeon.hu"                "Avatar"
    test_site Films GCfilms OFDd              "OFDb.de"                 "Avatar"

    # plugins that don't work but may be fixed (website available)
    #test_site Films GCfilms AniDB "AniDB" "Avatar"
    #test_site Films GCfilms AnimeNfo "AnimeNfo Anime" "Avatar"
    #test_site Films GCfilms BeyazPerde "Beyaz Perde" "Avatar"
    #test_site Films GCfilms CinemaClock "CinemaClock.com" "Avatar"
    #test_site Films GCfilms Cinemotions "Cinemotions.com" "Avatar"
    #test_site Films GCfilms Dicshop "Discshop.se" "Avatar"
    #test_site Films GCfilms Kinopoisk "Kinopoisk" "Avatar"
    #test_site Films GCfilms NasheKino "NasheKino" "Avatar"
    #test_site Films GCfilms Onet "Onet" "Avatar"
    #test_site Films GCfilms PortHU "port.hu" "Avatar"
    #test_site Films GCfilms Stopklatka "Stopklatka" "Avatar"
    #test_site Films GCfilms TheMovieDB "The Movie DB" "Avatar"
    #test_site Films GCfilms TheMovieDBDE "The Movie DB (DE)" "Avatar"
    #test_site Films GCfilms TheMovieDBES "The Movie DB (ES)" "Avatar"
    #test_site Films GCfilms TheMovieDBFR "The Movie DB (FR)" "Avatar"

    # plugin for sites that closed
    # Alapage Alpacine CartelesMetropoliGlobal CartelesPeliculas CulturaliaNet Mediadis MonsieurCinema 
}

test_Comics() {
    collection_header "COMICS                                     "
    test_site Comics GCcomics Bedetheque     "Bedetheque"      "Aquablue"
    test_site Comics GCcomics ComicBookDB    "Comic Book DB"   "Before Watchmen"
    test_site Comics GCcomics MangaSanctuary "Manga-Sanctuary" "Mushishi"
}

test_BuildingToys() {
    collection_header "BUILDING TOYS                                                   "
    test_site BuildingToys GCbuildingtoys Brickset "Brickset" "Skywalker"
}

test_Musics() {
    collection_header "MUSICS                                                          "
    test_site Music GCmusics MusicBrainz "MusicBrainz" "Eliminator"
    #test_site Music GCmusics DoubanMusic "Doubanmusic" "Eliminator" # requires a patch to GCDoubanmusic.pm
    #test_site Music GCmusics Discogs "Discogs" "Eliminator" # not working
}

test_VideoGames() {
    collection_header "VIDEO GAMES                                                     "
    test_site VideoGames GCgames AmazonCA     "Amazon (CA)"   "Uncharted"
    test_site VideoGames GCgames AmazonDE     "Amazon (DE)"   "Uncharted"
    test_site VideoGames GCgames AmazonFR     "Amazon (FR)"   "Uncharted"
    test_site VideoGames GCgames AmazonCA     "Amazon (CA)"   "Uncharted"
    test_site VideoGames GCgames AmazonJP     "Amazon (JP)"   "Uncharted"
    test_site VideoGames GCgames AmazonUK     "Amazon (UK)"   "Uncharted"
    test_site VideoGames GCgames AmazonUS     "Amazon (US)"   "Uncharted"
    test_site VideoGames GCgames Gamespot     "GameSpot"      "Ultima"
    test_site VideoGames GCgames JeuxVideoCom "jeuxvideo.com" "Uncharted"
    test_site VideoGames GCgames MobyGames    "MobyGames"     "Uncharted"
    test_site ViedoGames GCgames TheLegacy    "TheLegacy"     "Keen"
    
    # plugins that don't work but may be fixed (website available)
    # test_site VideoGames GCgames JeuxVideoFR  "jeuxvideo.fr"  "Uncharted"
    # test_site VideoGames GCgames NextGame     "NextGame"      "Uncharted"

    # plugin for sites that closed
    # Alapage, DicoDuNet, Ludus
}

test_BoardGames() {
    collection_header "BOARD GAMES                                                     "
    test_site BoardGames GCboardgames BoardGameGeek "Board Game Geek" "Carcassonne"
    test_site BoardGames GCboardgames ReservoirJeux "Reservoir Jeux"  "Carcassonne"
    test_site BoardGames GCboardgames TricTrac      "Tric Trac"       "Carcassonne"
}

test_Coins() {
    # manual tests
    #     Hercule, 10 Escudos, Mont Saint Michel, Mickey, Napoleon, 300 Euros, 277 Euros
    #     jeton touristique monnaie de paris, doudou, Obama, 10 Euros, 25 Euros, Taiwan
    #     grande muraille de chine, tricentenaire connecticut, napoleon III tete nue, comte de toulouse
    #     afghani Amanullah, thai national bank, Muhammad al Amin, vatican, salva, grosso, lirot
    #     holstein, prince regent, albert II effigie, louisiane, krugerrand
    collection_header "COINS"
    rm Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "Hercule" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "10 Escudos" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "Mont Saint Michel" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "Mickey" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "Napoleon" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "300 Euros" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "277 Euros" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "jeton touristique monnaie de paris" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "doudou" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "Obama" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "10 Euros" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "25 Euros" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "Taiwan" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "grande muraille de chine" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "tricentenaire connecticut" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "napoleon III tete nue" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "comte de toulouse" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "afghani Amanullah" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "thai national bank" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "Muhammad al Amin" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "vatican" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "salva" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "grosso" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "lirot" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "holstein" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "prince regent" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "albert II effigie" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "louisiane" ; cat Test_Coins.gcs >> Tests_Coins.gcs
    perl "$GCSTAR" -x --collection GCcoins -w "fr.numista" -o Test_Coins.gcs --download "krugerrand" ; cat Test_Coins.gcs >> Tests_Coins.gcs


}

test_export () {
    extension="${2,,}"
    perl "$GCSTAR" -x -c $1 -e $2 -o Test_$3.$extension Test_$3.gcs    
}

test_Exports () {
    test_export TVseries Series_Dvdb
    
    test_export TVseries CSV Series_Dvdb
    test_export TVepisodes CSV Episodes_Dvdb
    test_export Buildingtoys CSV Construction
    test_export Wines CSV Wines
    test_export Software CSV Software
    test_export Minicars CSV Minicars
    test_export Periodicals CSV Periodicals
    test_export Coins CSV Coins
}

# test a web site
 if  [ $# -eq 5 ]
 then
        test_site $1 $2 $3 "$4" "$5"
        exit
 fi
 
 # test for a collection type
 if  [ $# -eq 1 ]
 then
        test_$1
        exit
 fi

# test everything
test_BoardGames
test_BuildingToys
test_Books
test_Comics
test_Films
test_Musics
test_VideoGames
test_Exports
test_Coins
