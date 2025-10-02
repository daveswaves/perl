#!/usr/bin/perl
# ./advanced_regex.pl

# Greedy Quantifiers & Lazy Quantifiers
# #####################################
$str = "Hello, world! This is a test.";
# Greedy Quantifier
if ($str =~ /(.*),(.*)/) {
    print "Greedy Match: '$1' and '$2'\n";  # 'Hello, world! This is a test.' and ''
}

# Lazy Quantifier
if ($str =~ /(.*?),(.*)/) {
    print "Lazy Match: '$1' and '$2'\n";  # 'Hello' and ' world! This is a test.'
}


# Back reference
# #####################################
$str = 'My hello fives to you and hello to you fives back';

# matches the first 5 letter word that appears more than once.
if ($str =~ /(\w{5}).*\1/) {
    print"$1\n"; # hello
}

$str = 'The cat sat on the mat.';
if ($str =~ /cats?/) {
    print"$str\n"; # hello
}

$url = 'https://www.google.com/page';

$re = qr{://(.+)/(.+)};

if ($url =~ $re) { # or $url =~ m{://(.+)/(.+)}
	print "Domain: $1\n";
	print "Path: $2\n";
}

$data = "line1_item1:line1_item2:line1_item3
line2_item1:line2_item2:line2_item3
line3_item1:line3_item2:line3_item3";

@second_items = ($data =~ /^.*:(.*):/gm);

print "$_\n" for @second_items;

# The above line is shorthand for the more verbose:
foreach $item (@second_items) {
	print "$item\n";
}

# evaluating expressions with substitution
# #####################################
$str = "Perl tutorial for beginners.";
$str =~ s/(perl|beginners)/uc $1/ige; # ignore case, global, evaluate expression (uc)
print "$str\n"; # PERL tutorial for BEGINNERS.

# Using named variables instead of $1, $2 etc.
# #####################################
$date = 'Jan 31, 2023';
if ($date =~ /(?<mon>\w+) (?<day>\d+), (?<year>\d{4})/) {
    print "$+{year}-$+{mon}-$+{day}\n"; # 2023-Jan-31
}

# positive/negative lookahead assertions
# #####################################
$text = "apple banana cherry";

# positive lookahead assertion
if ($text =~ /apple(?= banana)/) {
    print "Matched: 'apple' is followed by ' banana'.\n";
}
# negative lookahead assertion
if ($text =~ /apple(?! cherry)/) {
    print "Matched: 'apple' is not followed by ' cherry'.\n";
}

# #####################################

# TIPS:
# Use 'split' and 'eq' or 'ne' if you can.
# If just counting occurences of a character or testing if a character or
# group of characters is in a string use tr/// instead  (significantly faster).
