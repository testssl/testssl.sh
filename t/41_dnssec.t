#!/usr/bin/env perl

# short check for DNSSEC

use strict;
use warnings;
use Test::More;
use Data::Dumper;
use Text::Diff;

my $tests = 0;
my $prg="./testssl.sh";
# --fast --ssl-native is quick and dirty which is appropriate here
my $check2run="-q -4 -p --fast --ssl-native --color 0";
my $uri="";
my $diff="";
my $output="";
my $os="$^O";


if ( $os eq "darwin" ){
     plan skip_all => 'No checks on MacOS: delv has no crypto';
}

die "Unable to open $prg" unless -f $prg;


#1 run
$uri="bsi.bund.de";
printf "\n%s\n", "Unit test for DNSSEC against \"$uri\"";
$output = `$prg $check2run $uri 2>&1`;
like($output, qr/DNSSEC .*fully validated/, "A record of \"$uri\" should be fully validated");
$tests++;


#2 run
$uri="dev.testssl.sh";
printf "\n%s\n", "Unit test for DNSSEC against \"$uri\"";
$output = `$prg $check2run $uri 2>&1`;
like($output, qr/DNSSEC .*not signed/, "A record of \"$uri\" should be not signed");
$tests++;


#3 run
$uri="rhybar.cz";
printf "\n%s\n", "Unit test for DNSSEC against \"$uri\"";
$output = `$prg $check2run $uri 2>&1`;
like($output, qr/DNSSEC .*DNSKEY: no valid signature found/, "A record of \"$uri\" should be 'DNSKEY: no valid signature found'");
$tests++;


#4 run
$uri="badsig.go.dnscheck.tools";
$output = `$prg $check2run $uri 2>&1`;
printf "\n%s\n", "Unit test for DNSSEC against \"$uri\"";

# the 2nd pattern is more a backup as the host seems to throttle DNSSEC requests
my $re = qr/DNSSEC .*resolution failed: RRSIG failed to verify/;
my $rebak = qr/DNSSEC .*DNS(?:\(SEC\))? queries throttled, try later/;

like($output, qr/$re|$rebak/, "A record of \"$uri\" should be 'RRSIG failed to verify' or 'DNS(SEC) queries throttled, try later'");
$tests++;

# broken trust chain resolving, this seems a problem for general DNS lookups, when your DNS setup
# is @  a validating DNSSEC resolver. E.g. with bare "host" and DNSSEC configured bind it gives more
# or less long timeouts. Example when running "delv dnssec-failed.org A"
#  - DNSSEC env. :   just ";;resolution failed: timed out" (after 5-20 sec)
#  - no DNSSEC env:  5 lines with hints for the problem
#
# So there might be a bigger delay @ GH when using these guineapigs:
# - dnssec-failed.org
# - rhybar.cz
# - badsig.go.dnscheck.tools
#
# we can always 1) check externally which returns immediately (dig rhybar.cz @8.8.8.8) or use
# 2) "delv +cdflag  rhybar.cz A"


printf "\n";
done_testing($tests);


# vim:ts=5:sw=5:expandtab

