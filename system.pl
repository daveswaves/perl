#!/usr/bin/perl -w
# ./system.pl

use strict;

my $var = 89;

print $var, "\n";

my ($v1, $v2, $v3);

if (undef == $v1) {
	print "\$v1 = undef\n";
}

exit;

# system("ls -al ~"); # display home dir contents
system("clear");
system("cat ~/.bash_aliases\n");


# Running Perl on command line - no script:
# perl -e 'print "Hello\n";'
# perl -e 'system("cat ~/.bash_aliases\n");'

# Demystifying Variables in PERL: Understanding Data Storage and Manipulation
# https://youtu.be/VJruJl_r07g?t=1152

# https://www.youtube.com/watch?v=oalAIHf7u0M
# https://www.youtube.com/watch?v=9iielD_VFJ0
# https://www.youtube.com/watch?v=LxEOKdnILSM
# https://www.youtube.com/watch?v=S4CkI4pKWwg
# https://www.youtube.com/watch?v=E-DFD6bm_Gs&pp=0gcJCfsJAYcqIYzv
# https://www.youtube.com/watch?v=qEfrfuahEu0
# https://www.youtube.com/watch?v=upAdi8EK-lY
# https://www.youtube.com/watch?v=b4M_7N17ieo

# More Than Matching - Regular Expressions - Daina Pettit - The Perl and Raku Conference 2023
# https://youtu.be/PoATg9ii-j0