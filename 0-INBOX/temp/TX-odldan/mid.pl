use strict; use warnings; use utf8; binmode STDOUT,':utf8';
require './lib.pl'; our (@C,@U);
my %P; open my $h,'<','pos.tsv' or die; while(<$h>){ chomp; my($id,$s)=split /\t/; $P{$id}=[map {$_ eq '-'?undef:[split /:/]} split / /,$s] }
$P{'2-24'}[0]=[698,500,'i'];
my %split=map {$_=>1} qw(2-17 2-24 2-27 2-30 2-32 2-39 2-51 2-59 2-61 3-6 4-3 4-4 4-9 5-5 5-6 9-7 9-10 9-11 10-4 11-3 11-4);
for my $U (@U) { my $id=$U->{id}; next if $split{$id}; my @p=grep {$_} @{$P{$id}};
  for my $i (1..$#p) { my($a,$b)=($p[$i-1],$p[$i]); next if $a->[0]==$b->[0]; my $t=''; $t.=$C[$_-1] for $a->[0]+1..$b->[0]-1; my $len=length($t)+length($C[$b->[0]-1]=~/^(.{0,$b->[1]})/s?$1:'');
    print "$id L$a->[0]->L$b->[0] between $len: ",substr($t,0,80),"\n" if $len>60 } }
