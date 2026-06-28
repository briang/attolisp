#!/usr/bin/env perl

use v5.36;
use utf8;
use open ':std', ':encoding(UTF-8)';

use strict;  use warnings;

use Test2::V0 -no_srand => 1;

use AttoLisp;

my $env = {};

ok evaluate('', $env), q(can eval an empty string);
is keys %$env, 0, q(empty string doesn't change environment);

done_testing;
