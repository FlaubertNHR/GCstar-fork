#! bash
#
# testPlugins.sh
#
# script to execute some GCstar commands to check that some plugins are still working
#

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

test_books_site() {
  echo '==================================================' $1 $3

  # collection type
  C=GCbooks
  # root for test files
  T=Test_Books

  rm -r ${T}_$1*
  
  # test download from web site
  perl "$GCSTAR" -x --collection $C -w "$2" -o ${T}_$1.gcs --download "$3"
  cp $GCSTAR_LOG/gcstar.log ${T}_$1_$RANDOM.log

  wc  ${T}_$1.gcs

  # test saving a gcs fiile
  perl "$GCSTAR" -x --collection $C \
       -o ${T}_$1_new.gcs ${T}_$1.gcs
  wc  ${T}_$1_new.gcs

  # test export
  perl "$GCSTAR" -x --collection $C -e HTML \
       --exportprefs "template=>Shelf,title=>My Books" \
       -o ${T}_$1.html ${T}_$1.gcs
  perl "$GCSTAR" -x -e External  --exportprefs "zip=>1" \
       -o ${T}_$1.gcz  ${T}_$1.gcs
  perl "$GCSTAR" -x -e CSV \
       -o ${T}_$1.csv ${T}_$1.gcs
  perl "$GCSTAR" -x -e Tellico \
       -o ${T}_$1.tc ${T}_$1.gcs

  # test download and export
  perl "$GCSTAR" -x --collection $C -w "$2" -e HTML \
       --exportprefs "template=>Shelf,title=>My Books,collection=>tmp.gcs" \
       -o ${T}_$1_new.html --download "$3"

  # test import
  perl "$GCSTAR" -x --collection $C -i Tellico \
       -o ${T}_$1_Tellico.gcs ${T}_$1.tc
  wc ${T}_$1_Tellico.gcs

  echo "______________________________________________________________________________" 
  echo "GCS files"
  grep 'title=' ${T}_$1.gcs | wc
  grep 'title=' ${T}_$1_new.gcs | wc
  grep 'title=' ${T}_$1_Tellico.gcs | wc
  echo "______________________________________________________________________________"
  echo "HTML files" 
  grep '<h2>' ${T}_$1.html | wc
  grep '<h2>' ${T}_$1_new.html | wc
  echo "______________________________________________________________________________"
  echo "CSV file" 
  cat ${T}_$1.csv | wc
  grep -i "$3" ${T}_$1.csv | wc
  echo "________________________________________"
  echo "Tellico file" 
  grep '<entry>' ${T}_$1.tc | wc
  echo ""
  echo ""
}

test_books_site "AmazonCA" "Amazon (CA)" "Harry Potter"
test_books_site "AmazonDE" "Amazon (DE)" "Das Jesus Video"
test_books_site "AmazonFR" "Amazon (FR)" "A la recherche du temps perdu"
test_books_site "AmazonUK" "Amazon (UK)" "David Copperfield"
test_books_site "AmazonUS" "Amazon (US)" "East of Eden"
test_books_site "Bdphile"  "Bdphile"     "Aquablue"
test_books_site "FnacFR"   "Fnac (FR)"   "A la recherche du temps perdu"
test_books_site "nooSFere" "nooSFere"    "Harry Potter"

# plugins to check
test_books_site "BibliotekaNarodowa" "Biblioteka Narodowa" "Harry Potter" # http://alpha.bn.org.pl/search*pol
test_books_site "Bokkilden" "Bokkilden" "Harry Potter" # https://www.bokkilden.no/enkeltSok.do?enkeltsok=harry+potter&search=&rom=MP
test_books_site "Chapitre.com" "Chapitre.com" "Harry Potter"
test_books_site "Le-Livre" "Le-Livre" "Harry Potter"
# test_books_site "DoubanBook" "Douban Book" "Harry Potter" # require a change in plugin name

# plugins that don't work
#test_books_site "Adlibris (FI)" "Adlibris (FI)" "xxx" https://www.adlibris.com/fi/haku?q=harry+potter
#test_books_site "Adlibris (SV)" "Adlibris (SV)" "xxx" https://www.adlibris.com/se/sok?q=harry+potter
#test_books_site "Alapage" "Alapage" "xxx" 
#test_books_site "Bol" "#" "Harry Potter" http://www.mondadoristore.it/search/?g=Harry+potter&crc=600&bld=15&swe=N&escal=S&accum=N
#test_books_site "#Buscape" "#Buscape" "Harry Potter" http://www.buscape.com.br/livros/harry-potter
#test_books_site "#Casadelibro" "#Casadelibro" "Harry Potter" https://www.casadellibro.com/libros-harry-potter/151
#test_books_site "#Fnac (PT)" "# Fnac (PT)" "Harry Potter" https://www.fnac.pt/SearchResult/ResultList.aspx?SCat=0%211&Search=harry+potter&sft=1&sa=0
#test_books_site "#ISBNdb" "#ISBNdb" "9789544464912" http://isbndb.com/search/all?query=9789544464912

#test_books_site "#InternetBokHandeln" "#InternetBokHandeln" "Harry Potter"
#test_books_site "#InternetBookShop" "#InternetBookShop" "Harry Potter"
#test_books_site "#LiberOnWeb" "#LiberOnWeb" "Harry Potter"
#test_books_site "Mareno" "Mareno" "Harry Potter"
#test_books_site "#Mediabooks" "#Mediabooks" "Harry Potter"
#test_books_site "#Merlin" "#Merlin" "Harry Potter"
#test_books_site "#NUKat" "#NUKat" "Harry Potter"
#test_books_site "#Saraiva" "#Saraiva" "Harry Potter"
