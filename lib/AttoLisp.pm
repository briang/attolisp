package AttoLisp;

use v5.42;
use autodie ':all';
use utf8;
use open ':std', ':encoding(UTF-8)';

use Data::Dump; # FIXME
################################################################################
use parent 'Exporter';

our @EXPORT = qw(
    $tok_val
    evaluate
    extract_str_literal
    tokenise
);

use constant { # Tok::EOS => 'EOS' # etc
    map { 'Tok::' . $_ => $_ } qw( EOS IDENT LPAREN NUM RPAREN STR )
};

sub tokenise {
    state $str;
    if (@_ == 1) {
        $str = shift . ' ';
        return;
    }

    $str =~ s/^\s+//;
    return Tok::EOS unless $str;

    my $tok;
    our $tok_val;

    if ($str =~ s/^\(//) {
        $tok = Tok::LPAREN;

    } elsif ($str =~ s/^\)//) {
        $tok = Tok::RPAREN;

    } elsif ($str =~ s/^(\d+)( |\))//) {
        $tok = Tok::NUM;
        $tok_val = $1;

    } elsif ($str =~ s/^"([^"]*)"//) {
        $tok = Tok::STR;
        $tok_val = $1;

    } elsif ($str =~ s/^([^\s)(]+)//) {
        $tok = Tok::IDENT;
        $tok_val = $1;
    }

    else {
        die qq(cannot parse "$str");
    }

    return $tok;
}

sub extract_str_literal($str) {
    # $str starts with a quote
    my $p = 1;
    my $s = '';
    my $quote = substr $str, 0, 1;
    while (1) {
        my $c = substr $str, $p, 1;
        if ($c eq $quote) {
            substr $str, 0, $p, '';
            return $s, substr $str, 1;
        }
        elsif ($c eq '\\') {
            $c = substr $str, $p+1, 1;
            $p += 1;
        }
        elsif ($c eq '') {
            die # no closing quote found
        }

        $s .= $c;
        $p += 1;
    }
}

sub evaluate($str, $env) {
    tokenise($str);

    while (tokenise() ne Tok::EOS) {
    }

    return $env;
}

1;
