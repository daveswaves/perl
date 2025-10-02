#!/usr/bin/perl

@array = (1..10);
# map {$_ = $_ * 2} @array;
map {$_ *= 2} @array;
print "@array\n";

@fruit = qw(apple orange banana plum);
map {$_ = uc($_)} @fruit; # convert to uppercase
print "@fruit\n";

@array = (1..10);
@greater_than_5 = grep {$_ > 5} @array;
print "@greater_than_5\n";

@fruit_containing_letter_n = grep { /n/i } @fruit;
print "@fruit_containing_letter_n\n";
