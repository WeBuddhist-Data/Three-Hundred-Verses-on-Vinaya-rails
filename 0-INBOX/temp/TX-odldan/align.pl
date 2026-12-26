use strict; use warnings; use utf8; binmode STDOUT,':utf8';
sub rd { open my $h,'<:utf8',$_[0] or die; my @l=<$h>; s/[\r\n]+\z// for @l; @l }
my @C=rd('comm-snapshot.md'); my @Rl=rd('root-snapshot.md');
# root units
my @U; my @cur; my $on=0; my $f=0;
for (@Rl) { if (/^---\s*$/) { $f++; next } next if $f<2;
  if (/^#/ || !/\S/) { @cur=() if /^#/; next }
  push @cur,$_; if (s/\s*\^(\d+-\d+)\s*$//) { my $id=$1; $cur[-1]=~s/\s*\^\d+-\d+\s*$//; push @U,{id=>$id,l=>[@cur]}; @cur=() } }
sub syl { my $s=shift; [ grep { length } split /[\x{f0b}\x{f0c}\x{f0d}-\x{f14}\s]+/, $s ] }
sub sim { my ($a,$b)=@_; my ($n,$m)=(scalar @$a,scalar @$b); return 0 unless $n && $m; return 0 if $m>2*$n+2 || $n>2*$m+2;
  my @p=(0)x($m+1); for my $i (1..$n) { my @q=(0); for my $j (1..$m) { $q[$j]= $a->[$i-1] eq $b->[$j-1] ? $p[$j-1]+1 : ($p[$j]>$q[$j-1]?$p[$j]:$q[$j-1]) } @p=@q } 2*$p[$m]/($n+$m) }
my @R; for my $u (0..$#U) { push @R,{u=>$u,k=>$_,s=>syl($U[$u]{l}[$_])} for 0..$#{$U[$u]{l}} }
my @V; for my $i (0..$#C) { next unless $C[$i]=~/\S/; my $s=syl($C[$i]); push @V,{ln=>$i+1,s=>$s} if @$s<=22 && @$s>=3 }
my (@D,@B); my @prev=(0)x(@V+1);
for my $i (1..@R) { my @row=(0); for my $j (1..@V) { my $best=$prev[$j]; my $bk=1; if ($row[$j-1]>$best) { $best=$row[$j-1]; $bk=2 }
  my $x=sim($R[$i-1]{s},$V[$j-1]{s}); if ($x>=0.55) { my $v=$prev[$j-1]+$x-0.45; if ($v>$best) { $best=$v; $bk=3 } } $row[$j]=$best; $B[$i][$j]=$bk } @prev=@row }
my ($i,$j)=(scalar @R,scalar @V); my %m;
while ($i>0 && $j>0) { my $k=$B[$i][$j]; if ($k==3) { $m{$i-1}=$j-1; $i--; $j-- } elsif ($k==1) { $i-- } else { $j-- } }
open my $o,'>:utf8','match.tsv'; my %st=(full=>0,part=>0,none=>0);
my $x=0; for my $u (0..$#U) { my @hit; my $n=@{$U[$u]{l}}; for my $k (0..$n-1) { my $j2=$m{$x+$k}; push @hit, defined $j2 ? "$V[$j2]{ln}:".sprintf('%.2f',sim($R[$x+$k]{s},$V[$j2]{s})) : '-' } $x+=$n;
  my $c=grep {$_ ne '-'} @hit; $st{$c==$n?'full':$c?'part':'none'}++; print $o join("\t",$U[$u]{id},$n,join(' ',@hit)),"\n" }
print "units ",scalar(@U),"; ",join(' ',map{"$_=$st{$_}"}sort keys %st),"\n";
