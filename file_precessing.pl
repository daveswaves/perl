#!/usr/bin/perl
# ./file_processing

use List::Util qw(min max);

open($fh, '<', "leaders.txt");

@prices;
while ($line = <$fh>) {
	chomp($line);
	@data = split("\t", $line);
	
	$name = @data[0];
	$price = @data[-1];
	
	if ('price' ne $price) {
		push(@prices, $price);
		$leaders{$price} = $name;
	}
}
close($fh);

# print "@prices\n";

$maxPrice = max @prices;
print "$leaders{$maxPrice} has the most expensive phone: £$maxPrice\n";