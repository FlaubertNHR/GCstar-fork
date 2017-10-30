
GCSTAR_DIR="."

test_books_site() {
  echo ===================== $1 $2 $3
  
  perlw "$GCSTAR_DIR/gcstar" -x -w "$2" --collection GCbooks -o Test_Books_$1.gcs --download "$3"
  cp ~/AppData/Roaming/gcstar.log Test_Books_$1_$RANDOM.log
  perlw "$GCSTAR_DIR/gcstar" -x --collection GCbooks  -o Test_Books_$1_bis.gcs Test_Books_$1.gcs
  perlw "$GCSTAR_DIR/gcstar" -x --collection GCbooks -e HTML --exportprefs "template=>Shelf,title=>My Books" -o Test_Books_$1.html Test_Books_$1.gcs
  perlw "$GCSTAR_DIR/gcstar" -x --collection GCbooks -e HTML --exportprefs "collection=>tmp.gcs" -o Test_Books_$1_bis.html --download "$3"
  perlw "$GCSTAR_DIR/gcstar" -x -e External  --exportprefs "zip=>1"  -o Test_Books_$1.gcz  Test_Books_$1.gcs
  perlw "$GCSTAR_DIR/gcstar" -x -e CSV -o Test_Books_$1.csv Test_Books_$1.gcs
  perlw "$GCSTAR_DIR/gcstar" -x -e Tellico -o Test_Books_$1.tc Test_Books_$1.gcs
  perlw "$GCSTAR_DIR/gcstar" -x -i Tellico -o Test_Books_$1_Tellico.gcs Test_Books_$1.tc
  echo "________________________________________" 
  wc Test_Books_$1.csv
  grep -i "$3" Test_Books_$1.csv | wc
  echo "________________________________________" 
  echo ""
  echo ""
}

test_books_site "AmazonUS" "Amazon (US)" "Est of Eden"
test_books_site "FnacFR" "Fnac (FR)" "A la recherche du temps perdu"
test_books_site "AmazonFR" "Amazon (FR)" "A la recherche du temps perdu"
test_books_site "AmazonUK" "Amazon (UK)" "David Copperfield"
test_books_site "Bdphile" "Bdphile" "Aquablue"
