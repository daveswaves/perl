#!/usr/bin/perl
# ./grep.pl

@words = (
	'book',
	'look',
	'yes',
	'boat',
	'32nums',
	'num9',
	'fgd465',
	'345',
	'982',
	'Rg345io'
);

@res = grep(/[a-z]$/, @words);
print "All words: @res\n";

@res = grep(/^[a-z]/, @words);
print "Only words ending with letters: @res\n";

@res = grep(/^[a-z]+$/, @words);
print "Letter only words: @res\n";
@res = grep(/\A[a-z]+\z/, @words); # \z anchor not quite the same as $ anchor
print "Letter only words: @res\n";

@res = grep(/^bo/, @words);
print "Words that start with 'bo': @res\n";

@res = grep(/ok$/, @words);
print "Words that end with 'ok': @res\n";

@res = grep(!/^bo/, @words);
print "All words that don't start with 'bo': @res\n";

@res = grep(/^[a-z]+\d+$/, @words);
print "Words starting with letters & ending with integers: @res\n";

@res = grep(/^[A-Za-z]{2}\d{3}[a-z]{2}$/, @words);
print "Words starting with 2 letters (uppercase or lowercase), 3 integers in the middle and ending with 2 letters (lowercase only): @res\n";

# ######################################

$line = 'this is a sentence';
@words = split(/ /, $line);

print "@words[1]\n"; # $words[1] also works

# ######################################

$str = "Perl tutorial for beginners by beginners.";
$str =~ m/ial/;
print "'$`' | '$&' | '$''\n"; #> 'Perl tutor' | 'ial' | ' for beginners.'

$replace = $str;
$replace =~ s/beginners/experts/;
print "$str\n";
print "$replace\n"; # Perl tutorial for experts by beginners.

$replaceAll = $str;
$replaceAll =~ s/beginners/experts/g;
print "$str\n";
print "$replaceAll\n"; # Perl tutorial for experts by experts.
