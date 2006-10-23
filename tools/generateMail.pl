#!/usr/bin/perl

use strict;

my $version = $ARGV[0];

my $from = 'tian@gcstar.org';
my $to = 'gcstar-release@gna.org';

my $subject = "GCstar $version";

open CHANGELOG, "gcstar/CHANGELOG";
my $changelog_en = '';
my $in = 0;
while (<CHANGELOG>)
{
    last if m/^\-\-/;
    $changelog_en .= $_ if $in;
    $in = 1 if m/^[0-9]/;
}
close CHANGELOG;

open CHANGELOG, "gcstar/CHANGELOG.fr";
binmode( CHANGELOG, ':utf8' );
my $changelog_fr = '';
$in = 0;
while (<CHANGELOG>)
{
    last if m/^\-\-/;
    $changelog_fr .= $_ if $in;
    $in = 1 if m/^[0-9]/;
}
close CHANGELOG;

open MAIL, "mail.template";
my $holdTerminator = $/;
undef $/;
my $mail = <MAIL>;
$mail =~ s/XXX/$version/g;
$mail =~ s/CHANGELOG.fr/$changelog_fr/;
$mail =~ s/CHANGELOG.en/$changelog_en/;


$mail = "From: $from\r\nTo: $to\r\nSubject: $subject\r\n\r\n$mail";

$! = '';
if (open(MAILER, "| sendmail -t -ba"))
{
    print MAILER "$mail\r\n.\r\n";
    close MAILER;
}
else
{
    print "Fatal error sending mail\n";
    exit 1;
}
exit 0;