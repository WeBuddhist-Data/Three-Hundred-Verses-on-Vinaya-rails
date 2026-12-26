use strict; use warnings; use utf8; binmode STDOUT,':utf8';
do './lib.pl' or die $@||$!; our (@C,@U);
# commentary syllable stream
my @S; for my $i (0..$#C) { my $l=$C[$i]; while ($l=~/([^\x{f0b}\x{f0c}\x{f0d}-\x{f14}\s]+)/g) { push @S,[$1,$i+1,$-[1]] } }
my %m; open my $h,'<:utf8','match.tsv' or die; while(<$h>){ chomp; my($id,$n,$s)=split /\t/; $m{$id}=[split / /,$s] }
my @id=map {$_->{id}} @U;
sub lns { my $id=shift; map {/^(\d+)/?$1:()} @{$m{$id}} }
for my $u (0..$#U) { my $id=$id[$u]; next unless grep {$_ eq '-'} @{$m{$id}}; next if @{$U[$u]{l}}==1;
  my $lo=1; for (my $v=$u-1;$v>=0;$v--){ my @x=lns($id[$v]); if(@x){$lo=$x[-1];last} }
  my $hi=scalar @C; for my $v ($u+1..$#U){ my @x=lns($id[$v]); if(@x){$hi=$x[0];last} }
  my @o=lns($id); if (@o) { $lo=$o[0]-40 if $o[0]-40>$lo; }
  my @W=grep { $_->[1]>=$lo && $_->[1]<=$hi } @S; print "== $id  range $lo-$hi\n";
  for my $k (0..$#{$U[$u]{l}}) { next unless $m{$id}[$k] eq '-'; my $a=syl($U[$u]{l}[$k]); my $n=@$a; my @best=(0);
    for my $st (0..@W-1) { for my $len ($n-1,$n,$n+1) { next if $len<2 || $st+$len>@W; next unless grep {$_ eq $W[$st][0]} @$a; my $x=sim($a,[map {$_->[0]} @W[$st..$st+$len-1]]); @best=($x,$st,$len) if $x>$best[0] } }
    if ($best[0]>=0.6) { my ($x,$st,$len)=@best; my $ln=$W[$st][1]; my $p=$W[$st][2]; my $l=$C[$ln-1]; printf "  k%d %.2f L%d pos %d/%d  [%s] << %s\n",$k,$x,$ln,$p,length $l,substr($l,$p>25?$p-25:0,75), $U[$u]{l}[$k] } else { print "  k$k not found << $U[$u]{l}[$k]\n" } } }
