use strict; use warnings; use utf8; binmode STDOUT,':utf8';
require './lib.pl'; our (@C,@U);
my @S; for my $i (0..$#C) { my $l=$C[$i]; while ($l=~/([^\x{f0b}\x{f0c}\x{f0d}-\x{f14}\s]+)/g) { push @S,[$1,$i+1,$-[1]] } }
my %m; open my $h,'<:utf8','match.tsv' or die; while(<$h>){ chomp; my($id,$n,$s)=split /\t/; $m{$id}=[split / /,$s] }
my @off=(0); push @off,$off[-1]+length($_)+1 for @C;
sub lns { map {/^(\d+)/?$1:()} @{$m{$_[0]}} }
my @out;
for my $u (0..$#U) { my $id=$U[$u]{id}; my $n=@{$U[$u]{l}}; my @P=(undef)x$n;
  for my $k (0..$n-1) { $P[$k]=[$1,0,'q'] if $m{$id}[$k]=~/^(\d+)/ }
  if (grep {!$_} @P and $n>1) { my $lo=1; for (my $v=$u-1;$v>=0;$v--){ my @x=lns($U[$v]{id}); if(@x){$lo=$x[-1];last} }
    my $hi=scalar @C; for my $v ($u+1..$#U){ my @x=lns($U[$v]{id}); if(@x){$hi=$x[0];last} }
    my @W=grep { $_->[1]>=$lo && $_->[1]<=$hi } @S;
    for my $k (0..$n-1) { next if $P[$k]; my $a=syl($U[$u]{l}[$k]); my $na=@$a; my @best=(0);
      for my $st (0..@W-1) { for my $len ($na,$na-1,$na+1) { next if $len<2 || $st+$len>@W; next unless grep {$_ eq $W[$st][0]} @$a; my $x=sim($a,[map {$_->[0]} @W[$st..$st+$len-1]]); @best=($x,$st,$len) if $x>$best[0] } }
      $P[$k]=[$W[$best[1]][1],$W[$best[1]][2],'i'] if $best[0]>=0.7 } }
  push @out,[$id,\@P] }
open my $o,'>:utf8','pos.tsv'; my $prev=-1; my (@nf,@back,@gap);
for (@out) { my($id,$P)=@$_; print $o $id,"\t",join(' ',map {$_?"$_->[0]:$_->[1]:$_->[2]":'-'} @$P),"\n";
  my @f=grep {$P->[$_]} 0..$#$P; if (!@f) { push @nf,$id; next }
  my $last;
  for my $k (@f) { my $p=$off[$P->[$k][0]-1]+$P->[$k][1]; push @back,"$id k$k L$P->[$k][0]" if $p<$prev; 
     if (defined $last) { my $g=$p-$last; push @gap,"$id k$k gap $g L$P->[$k][0]" if $g>260 } $prev=$p if $p>$prev; $last=$p } }
print "not located: @nf\n"; print "backwards: @back\n"; print "gaps:\n",map("  $_\n",@gap);
