#!/usr/bin/perl
# ./avg_sub.pl

sub avg
{
	my $total_args = scalar(@_);
	
	my $sum = 0;
	foreach $item (@_) {
		$sum += $item;
	}
	
	my $avg = $sum / $total_args;
	
	return $avg != int($avg) ? sprintf("%.2f", $avg) : $avg;
}

$avg = avg(1,2,31);
print "$avg\n";

$avg = avg(1,2,30);
print "$avg\n";
