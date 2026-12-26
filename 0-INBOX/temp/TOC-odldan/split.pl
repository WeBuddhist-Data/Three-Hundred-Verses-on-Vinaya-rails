use strict; use warnings; use utf8; binmode STDOUT,':utf8';
open my $h,'<:utf8','source-snapshot.md'; my @L=<$h>; s/\s+\z// for @L;
for (['A',1,442],['B',443,1040],['C',1041,1550],['D',1551,scalar @L]) { my($k,$a,$b)=@$_; my $c=0; open my $o,'>:utf8',"$k-text.txt"; for my $n ($a..$b) { next unless $L[$n-1]=~/\S/; print $o "L$n\t$L[$n-1]\n"; $c+=length $L[$n-1] } print "$k L$a-$b chars $c\n" }
