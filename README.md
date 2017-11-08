# GCstar
Management of collections (films, music, games, books, etc...)

(version française ci-dessous)

## Software

The application is written in Perl with Gtk modules : it runs on Linux, Windows and MacOS.

## Project

The upstream project is [GCstar](http://www.gcstar.org/index.en.php) by Tian. The source was available under GPL licence on the [SVN repository](http://gna.org/projects/gcstar). There is also a [discussion forum](http://forums.gcstar.org/).

GCstar used a plugin system to gather information on collection items by scrapping various web sites. The developpement of these plugins is currently very distributed : some appear in forums ( https://forum.ubuntu-fr.org/viewtopic.php?id=1919911 , http://forums.gcstar.org/ ), others is open sources repositories.

This repository was created directly from the SVN using **git-svn**, trying to preserve tags and authors (some emails must be wrong though). The [master](https://gitlab.com/Kerenoc/GCstar/tree/master) branch is intended to be pulled directly from upstream "trunk" (**latest synchronisation 2017/05/15**). All modifications should go in branches, waiting to be integrated in the SVN. The [Test](https://gitlab.com/Kerenoc/GCstar/tree/Test) branch is there to merge all current changes. Currently, to facilitate the possible contribution to the SVN version, each proposal has a separate branch (starting with Fix_ for bug fixing, Evolution_ for enhancement proposals, Plugin_ for modifications on the web scrapping functions). As the original SVN repository is unavailable, this GIT repository can be used to access the source code of GCstar.


# GCstar
Gestionnaire de collection (films, musiques, livres, jeux, ...)

## Logiciel

GCstar est écrit en Perl avec des extension Gtk : il tourne sur Linux, Windows et MacOS.

## Projet

Le projet d'origine créé par Tian est [GCstar](http://www.gcstar.org/). Le code source en license GPL était disponible sur un [dépôt SVN](http://gna.org/projects/gcstar). Il existe aussi un [forum de discussion](http://forums.gcstar.org/).

GCstar utilise un système de plugins pour collecter de l'information sur des sites web. Les développements de ces plugins sont actuellement très répartis et connus via des forums ( https://forum.ubuntu-fr.org/viewtopic.php?id=1919911 , http://forums.gcstar.org/ ) ou sur des forges.

Ce dépôt a été créé à partir de la source SVN en utilisant **git-svn**, en essayant de préserver les tags et les auteurs (sans doute des erreurs dans les adresses mail). La branche [master](https://gitlab.com/Kerenoc/GCstar/tree/master) est destinée à rester synchronisée avec le "trunk" de SVN (**dernière synchro 2017/05/15**). Les développements doivent se faire dans des branches spécifiques en attendant leur intégration dans SVN. La branche [Test](https://gitlab.com/Kerenoc/GCstar/tree/Test) permet de fusionner toutes les modifications et avoir une version à jour pour tests et utilisation. Pour faciliter leur intégration "upstream", les propositions doivent se faire dans des branches séparée (nom commençant par Fix_ pour les corrections de bugs identifiés, Evolution_ pour les améliorations proposées, Plugin_ pour les aspirateurs web). Le dépôt SVN n'étant plus accessible (serveur fermé), ce dépôt GIT peut servir à accéder aux sources de GCstar. 


# Plugins

Plugins à jour sur SVN - Up-to-date plugins in SVN

* Brickset (Tian) [branch Master]

Plugins mis à jour en avance sur SVN - Plugins with newer versions than SVN

* Allocine (Tian) (2 passes) [branche Plugin_Allocine](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Allocine)
* Allmovie (Zombiepig) (2 passes) [branche Plugin_Allmovie](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Allmovie)
* Amazon FR et DE livres (Ubuntu-FR/Varkolak - Kerenoc) [branche Plugin_Books_Amazon](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Books_Amazon)
* Amazon FR et US films (Kerenoc) [branche Plugin_Films_Amazon](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Films_Amazon)
* Chapitre (Kerenoc) [branche Plugin_Chapitre](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Chapitre)
* Bdphile (Jonas/jojotux) [branche Plugin_Bdphile](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Bdphile)
* Bedetheque (jpa31) [branche Plugin_Bedetheque](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Bedetheque)
* BibliotekaNarodowa (MW) [branche Plugin_BibliotekaNarodowa](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Bedetheque/Plugin_BibliotekaNarodowa)
* BoardGamegeek (Zombiepig) [branche Plugin_BoardGameGeek](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_BoardGameGeek)
* Bokkilden (Tian) [branche Plugin_Bokkilden](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Bokkilden)
* FilmWeb (Tian) [branche Plugin_FilmWeb](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_FilmWeb)
* Fnac (Kerenoc) [branche Plugin_FNAC](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_FNAC)
* GameSpot (Kerenoc) [branche Plugin_Gamespot](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Gamespot)
* Imdb (snaporaz) [branche Plugin_Imdb](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Imdb)
* LeLivre (Varkolak) [branche Plugin_Le-Livre](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Le-Livre)
* MusicBrainz (Tian) [branche Plugin_MusicBrainz](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_MusicBrainz)
* Moviecovers (2emeagauche) [branche Plugin_Moviecovers](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_Moviecovers)
* MovieMeter (MaTiZ) [branche Plugin_MovieMeter](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_MovieMeter)
* NooSFere (Varkolak) [branche Plugin_NooSFere](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_NooSFere)
* ReservoirJeux (correction deprecated) [branche Plugin_ReservoirJeux](https://gitlab.com/Kerenoc/GCstar/tree/Plugin_ReservoirJeux)

Plugins modifiés à vérifier et intégrer - Plugins to check and integrate

* Google Books (MW)
* Discogs (Ilpiero)
* Bonito (WG)
* Merlin (WG)

Plugins à faire évoluer - Plugins to fix

* TheMovieDB : new version of API and new key to generate?

Plugins à retirer - Plugins to remove

* Alapage
* Mareno




