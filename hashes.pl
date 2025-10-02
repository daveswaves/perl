#!/usr/bin/perl
# ./hashes.pl

%leaders = ('Modi',India, 'Trump',USA, 'Putin',Russia);

print "\$leader{'Trump'} = $leaders{'Trump'}\n";

$leaders{'Boris'} = 'United Kingdom';

while (($key, $val) = each %leaders) {
	print "$key: $val\n";
}
