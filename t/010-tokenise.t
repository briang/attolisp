#!/usr/bin/env perl

use v5.36;
use utf8;
use open ':std', ':encoding(UTF-8)';

use strict;  use warnings;

use Test2::V0 -no_srand => 1;

use AttoLisp;

is tokenise(q[   (   abc    1    23  "string"  )   ]), undef, 'initialise';

is tokenise(), Tok::LPAREN, "found '('";

is tokenise(), Tok::IDENT, "found identifier";
is $tok_val, 'abc', "identifier is 'abc'";

is tokenise(), Tok::NUM, "found number";
is $tok_val, 1, "number is 1";

is tokenise(), Tok::NUM, "found number";
is $tok_val, 23, "number is 23";

is tokenise(), Tok::STR, "found string";
is $tok_val, 'string', "string is 'string'";

is tokenise(), Tok::RPAREN, "found ')'";

is tokenise(), Tok::EOS, "end of string";
is tokenise(), Tok::EOS, "still end of string";

done_testing;
