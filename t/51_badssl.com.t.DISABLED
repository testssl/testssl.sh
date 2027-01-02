#!/usr/bin/env perl

use strict;
use warnings;
use Test::More;
use File::Temp qw(tempdir);
use Data::Dumper;
use JSON;

my $tests = 0;
my $report_dir = tempdir("testssl-reports.XXXXXX", TMPDIR => 1, CLEANUP => 1);
my $json_file="$report_dir/tmp.json";
my $prg="./testssl.sh";
my $check2run="-S -q --ip=one --fast --ssl-native --color 0";
my $okout;
my $okjson;
my $uri="";
my $os="$^O";

my (
	$out,
	$json,
	$found,
);

die "Unable to open $prg" unless -f $prg;

# Business logic: We assume that we also do not need this on MacOS as we're
# confident LibreSSL/OpenSSL handle almost everything equal. Google's
# badssl service seems lately (2026/11) rather unresponsive which causes
# problems for us. See also the flags here which may help avoiding that.
#
if ( $os eq "darwin" ){
     plan skip_all => 'No checks on MacOS';
} elsif ( $os eq "linux" ) {
     $check2run = $check2run . ' --openssl-timeout=300';
}


# Provide proper start conditions
unlink $json_file;

#1+#2 OK
$uri="badssl.com";
pass("Running testssl.sh against $uri to create a baseline (may take 2-3 minutes)"); $tests++;
$okout = `$prg $check2run --jsonfile "$json_file" $uri`;
$okjson = json($json_file);
unlink $json_file;
cmp_ok(@$okjson,'>',10,"We should have more then 10 findings"); $tests++;

# Try to not have the IP blocked @ expired.badssl.com
sleep 60;

# Expiration #3 - #7
$uri="expired.badssl.com";
pass("Running testssl against $uri"); $tests++;
$out = `$prg $check2run --jsonfile "$json_file" $uri`;
like($out, qr/Chain of trust\s+NOT ok \(expired\)/,"The chain of trust should be expired"); $tests++;
like($out, qr/Certificate Validity \(UTC\)\s+expired/,"The certificate should be expired"); $tests++;
$json = json($json_file);
unlink $json_file;
$found = 0;
foreach my $f ( @$json ) {
	if ( $f->{id} eq "cert_expirationStatus" ) {
		$found = 1;
		like($f->{finding},qr/^expired/,"Finding reads expired."); $tests++;
		is($f->{severity}, "CRITICAL", "Severity should be CRITICAL"); $tests++;
		last;
    }
}
is($found,1,"We should have a finding for this in the JSON output"); $tests++;

# Try to not have the IP blocked @ self-signed.badssl.com
sleep 90;

# Self signed and not-expired: #9
$uri="self-signed.badssl.com";
pass("Running testssl against $uri"); $tests++;
$out = `$prg $check2run --jsonfile "$json_file" $uri`;
unlike($out, qr/Certificate Validity \(UTC\)s+expired/,"The certificate should not be expired"); $tests++;
$json = json($json_file);
unlink $json_file;
$found = 0;
foreach my $f ( @$json ) {
	if ( $f->{id} eq "cert_expirationStatus" ) {
		$found = 1;
		like($f->{finding},qr/days/,"Finding doesn't read expired."); $tests++;
		isnt($f->{severity}, "CRITICAL", "Severity should be OK, MEDIUM or HIGH"); $tests++;
		last;
    }
}
is($found,1,"We should a finding for this in the JSON output"); $tests++;

like($out, qr/Chain of trust.*?NOT ok.*\(self signed\)/,"Chain of trust should fail because of self signed"); $tests++;
$found = 0;
foreach my $f ( @$json ) {
	if ( $f->{id} eq "cert_chain_of_trust" ) {
	$found = 1;
		like($f->{finding},qr/^.*self signed/,"Finding says certificate cannot be trusted."); $tests++;
		is($f->{severity}, "CRITICAL", "Severity should be CRITICAL"); $tests++;
		last;
    }
}
is($found,1,"We should have a finding for this in the JSON output"); $tests++;

like($okout, qr/Chain of trust[^\n]*?Ok/,"Chain of trust should be ok"); $tests++;
$found = 0;
foreach my $f ( @$okjson ) {
	if ( $f->{id} eq "cert_chain_of_trust" ) {
		$found = 1;
		like($f->{finding},qr/passed/,"Finding says certificate can be trusted."); $tests++;
		# is($f->{finding},"^.*passed.*","Finding says certificate can be trusted."); $tests++;
		is($f->{severity}, "OK", "Severity should be OK"); $tests++;
		last;
    }
}
is($found,1,"We should have a finding for this in the JSON output"); $tests++;

# Wrong host
#$uri="wrong.host.badssl.com";
#pass("Running testssl against $uri"); $tests++;
#$out = ``$prg $check2run --jsonfile "$json_file" $uri`;
#unlike($out, qr/Certificate Expiration\s+expired\!/,"The certificate should not be expired"); $tests++;
#$json = json($json_file);
#unlink $json_file;
#$found = 0;
#foreach my $f ( @$json ) {
#	if ( $f->{id} eq "expiration" ) {
#		$found = 1;
#		unlike($f->{finding},qr/^Certificate Expiration.*expired\!/,"Finding should not read expired."); $tests++;
#		is($f->{severity}, "ok", "Severity should be ok"); $tests++;
#		last;
#    }
#}
#is($found,1,"We had a finding for this in the JSON output"); $tests++;

# Try to not have the IP blocked @ self-signed.badssl.com
sleep 90;


# Incomplete chain #22,#23
$uri='incomplete-chain.badssl.com';
pass("Running testssl against $uri"); $tests++;
$out = `$prg $check2run --jsonfile "$json_file" $uri`;
like($out, qr/Chain of trust.*?NOT ok\s+\(chain incomplete\)/,"Chain of trust should fail because of incomplete"); $tests++;
$json = json($json_file);
unlink $json_file;
$found = 0;
foreach my $f ( @$json ) {
	if ( $f->{id} eq "cert_chain_of_trust" ) {
		$found = 1;
		like($f->{finding},qr/^.*chain incomplete/,"Finding says certificate cannot be trusted."); $tests++;
		is($f->{severity}, "CRITICAL", "Severity should be CRITICAL"); $tests++;
		last;
    }
}
is($found,1,"We should have a finding for this in the JSON output"); $tests++;

# Try to not have the IP blocked @ self-signed.badssl.com
sleep 90;


# if we want to uncomment the floowing: see flags above

#$uri='cbc.badssl.com';
#pass("Running testssl against $uri"); $tests++;
#$out = `$prg $check2run --jsonfile "$json_file" $uri`;
#like($out, qr/Chain of trust.*?NOT ok\s+\(chain incomplete\)/,"Chain of trust should fail because of incomplete"); $tests++;
#$json = json($json_file);
#unlink $json_file;
#$found = 0;
#foreach my $f ( @$json ) {
#	if ( $f->{id} eq "cert_chain_of_trust" ) {
#		$found = 1;
#		like($f->{finding},qr/^All certificate trust checks failed.*incomplete/,"Finding says certificate cannot be trusted."); $tests++;
#		is($f->{severity}, "CRITICAL", "Severity should be CRITICAL"); $tests++;
#		last;
#    }
#}
#is($found,1,"We had a finding for this in the JSON output"); $tests++;


done_testing($tests);

sub json {
    my $file = shift;
    open my $fh, "<", $file or die "Unable to open $file: $!";
    local $/;
    my $content = <$fh>;
    close $fh;
    return from_json($content);
}


# vim:ts=5:sw=5:expandtab

