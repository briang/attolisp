#!/usr/bin/env perl

use v5.36;
use utf8;
use open ':std', ':encoding(UTF-8)';

use strict;  use warnings;

use Test2::V0 -no_srand => 1;

use AttoLisp;

my ($s, $str);

($s, $str) = extract_str_literal(q["quote" there]);
is $s, 'quote', q[extracted string literal ("quote")];
is $str, ' there', 'unparsed string okay';

($s, $str) = extract_str_literal(q['quote' there]);
is $s, 'quote', q[extracted string literal ('quote')];
is $str, ' there', 'unparsed string okay';

($s, $str) = extract_str_literal(q['qu\ote' there]);
is $s, 'quote', q[extracted string literal ('quote') with escape];
is $str, ' there', 'unparsed string okay';

($s, $str) = extract_str_literal(q['q\'uote' there]);
is $s, "q'uote", q[extracted string literal ('quote') with escaped quote in middle];
is $str, ' there', 'unparsed string okay';

($s, $str) = extract_str_literal(q['quote\'' there]);
is $s, "quote'", q[extracted string literal ('quote') with escaped quote at end];
is $str, ' there', 'unparsed string okay';

done_testing;
