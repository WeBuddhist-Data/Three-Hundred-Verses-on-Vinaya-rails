use strict; use warnings; use utf8;
our (@C,@U);
sub rd { open my $h,'<:utf8',$_[0] or die; my @l=<$h>; s/[\r\n]+\z// for @l; @l }
@C=rd('comm-snapshot.md'); my @Rl=rd('root-snapshot.md');
# root units
@U=(); my @cur; my $on=0; my $f=0;
for (@Rl) { if (/^---\s*$/) { $f++; next } next if $f<2;
  if (/^#/ || !/\S/) { @cur=() if /^#/; next }
  push @cur,$_; if (s/\s*\^(\d+-\d+)\s*$//) { my $id=$1; $cur[-1]=~s/\s*\^\d+-\d+\s*$//; push @U,{id=>$id,l=>[@cur]}; @cur=() } }
sub syl { my $s=shift; [ grep { length } split /[\x{f0b}\x{f0c}\x{f0d}-\x{f14}\s]+/, $s ] }
sub sim { my ($a,$b)=@_; my ($n,$m)=(scalar @$a,scalar @$b); return 0 unless $n && $m; return 0 if $m>2*$n+2 || $n>2*$m+2;
  my @p=(0)x($m+1); for my $i (1..$n) { my @q=(0); for my $j (1..$m) { $q[$j]= $a->[$i-1] eq $b->[$j-1] ? $p[$j-1]+1 : ($p[$j]>$q[$j-1]?$p[$j]:$q[$j-1]) } @p=@q } 2*$p[$m]/($n+$m) }
1;
