use strict; use warnings; use utf8; binmode STDOUT,':utf8';
require './lib.pl'; our (@C,@U);
my %P; open my $h,'<','pos.tsv' or die; while(<$h>){ chomp; my($id,$s)=split /\t/; $P{$id}=[map {$_ eq '-'?undef:[split /:/]} split / /,$s] }
$P{'2-24'}[0]=[698,index($C[697],'བསྐྱིས་དང་གཏམས་དང་བརྙས'),'i']; die if $P{'2-24'}[0][1]<0;
my %split=('2-17'=>[3,1],'2-32'=>[1,1,2],'2-57'=>[1,3],'2-61'=>[1,3],'4-3'=>[1,1,2], map {$_=>[2,2]} qw(2-24 2-27 2-30 2-39 2-51 3-6 4-4 4-9 4-21 5-5 5-6 5-7 9-7 9-10 9-11 10-4 11-3 11-4));
sub aftershad { my($ln,$p)=@_; my $l=$C[$ln-1]; while ($p>0) { my $pre=substr($l,0,$p); last if $pre=~/[\x{f0d}-\x{f14}]\s*$/ || $pre=~/[\x{f40}\x{f42}\x{f64}][\x{f72}\x{f74}\x{f7a}\x{f7c}]?\s+$/ ; $p-- } $p }
my @G; my ($lastq,$lastgrp);
for my $U (@U) { my $id=$U->{id}; my @p=@{$P{$id}}; next unless grep {$_} @p;
  my $parts=$split{$id}||[scalar @p]; my $k=0; my $n=0;
  for my $len (@$parts) { my @x=grep {$_} @p[$k..$k+$len-1]; die "no pos $id part" unless @x; my($ln,$off,$t)=@{$x[0]};
    my $lid=@$parts>1 ? $id.chr(ord('a')+$n) : $id; my $last=$x[-1];
    my $cut = $t eq 'q' ? 0 : aftershad($ln,$off);
    my $merge=0; if ($t eq 'q' && defined $lastq && !grep {/\S/} @C[$lastq..$ln-2]) { $merge=1 }
    if ($merge) { push @{$lastgrp->{ids}},[$lid,$id,$k,$len] } elsif (@G && $G[-1]{ln}==$ln && $G[-1]{cut}==$cut) { push @{$G[-1]{ids}},[$lid,$id,$k,$len] } else { $lastgrp={ln=>$ln,cut=>$cut,t=>$t,ids=>[[$lid,$id,$k,$len]]}; push @G,$lastgrp }
    $lastq = ($last->[2] eq 'q') ? $last->[0] : undef; $k+=$len; $n++ } }
open my $o,'>:utf8','cuts.tsv'; print $o join("\t",$_->{ln},$_->{cut},$_->{t},join(' ',map {"$_->[0]:$_->[2]:$_->[3]"} @{$_->{ids}})),"\n" for @G;
my @off=(0); push @off,$off[-1]+length($_)+1 for @C; my $all=join("\n",@C)."\n"; my $i=0;
open my $r,'>:utf8','review.txt';
for (@G) { $i++; my $p=$off[$_->{ln}-1]+$_->{cut}; my $pre=substr($all,$p>110?$p-110:0,$p>110?110:$p); my $post=substr($all,$p,28); s/\s*\n+\s*/ ¶ /g for $pre,$post;
  my @i=map {$_->[0]} @{$_->{ids}}; printf $r "%d L%d:%d %s%s [%s] %s ⟦⟧ %s\n",$i,$_->{ln},$_->{cut},$_->{t},'',(@i>1?"$i[0]…$i[-1]":$i[0]),$pre,$post }
print "cuts ",scalar(@G),"\n";
