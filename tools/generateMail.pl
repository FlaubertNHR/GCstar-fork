#!/usr/bin/perl

use strict;
use Net::SMTP;

my $useNetSMTP = 1;

my $from = 'tian@gcstar.org';
my $to = 'gcstar-release@gna.org';
my $smtpServer = 'smtp.free.fr';

my $sendmail = '/usr/bin/sendmail';

my $version = $ARGV[0];
my $subject = "GCstar $version";

open CHANGELOG, "../gcstar/CHANGELOG";
my $changelog_en = '';
my $in = 0;
while (<CHANGELOG>)
{
    last if m/^\-\-/;
    $changelog_en .= $_ if $in;
    $in = 1 if m/^[0-9]/;
}
close CHANGELOG;

open CHANGELOG, "../gcstar/CHANGELOG.fr";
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

if ($useNetSMTP)
{
    my $smtp = Net::SMTP->new($smtpServer);
    $smtp->mail($from);
    $smtp->to($to);
    $smtp->data;
    $smtp->datasend($mail);
    $smtp->dataend;
    $smtp->quit;    
}
else
{
    $! = '';
    if (open(MAILER, "| $sendmail -t -ba"))
    {
        open PIPO, ">pipo.txt";
        print PIPO "MAIL : ",$mail,"\n";
        print MAILER "$mail\r\n.\r\n";
        close MAILER;
    }
    else
    {
        print "Fatal error sending mail\n";
        exit 1;
    }
}
exit 0;