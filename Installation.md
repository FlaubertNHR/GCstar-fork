# GCstar installation

GCstar is based on the Perl language and the GTK2 library.

## Linux

On some Linux distributions, GCstar is available as a package and can be installed using the application manager or with a command line. 

### Manual installation with *apt*

In the target directory for GCstar, execute the following commands

````
sudo apt-get install perl
sudo apt-get install libgtk2-perl
cpan install XML::Simple
cpan install DateTime::Format::Strptime
wget -O - https://gitlab.com/Kerenoc/GCstar/repository/Test/archive.tar.gz | tar xzf -
mv GCstar-Test-* GCstar
cd GCstar/gcstar/bin
perl gcstar
````


## Windows 

### Manual installation using *ActivePerl*

- Install Perl from the ActivePerl website
- Install the GTK2 library :  ````ppm install gtk2````
- Extract an archive of the current dev version ````https://gitlab.com/Kerenoc/GCstar/repository/Test/archive.zip````
- In the newly created directory go in the ````gcstar\bin```` sub-directory
- Execute ````perl gcstar````

