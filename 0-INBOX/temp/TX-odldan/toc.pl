use strict; use warnings; use utf8; binmode STDOUT,':utf8';
open my $h,'<:utf8','at.tsv' or die; my @A; while(<$h>){ chomp; push @A,[split /\t/] }
my @R; for my $f (sort glob '../TOC-odldan/out-*.tsv') { open my $t,'<:utf8',$f or die; while(<$t>){ chomp; my @c=split /\t/; next unless @c>4 && $c[2]=~/(\d+)/; my $b=$1; my $s=$c[3]=~/(\d+)/?$1:$b; push @R,[$c[0],$c[1],$b,$s] } }
for my $r (sort {$a->[2]<=>$b->[2]} @R) { my ($lv,$ti,$b,$s)=@$r; my ($p,$n); for (@A) { if ($_->[1]<$b) {$p=$_} elsif (!$n) {$n=$_} } printf "%s | L%d/%d | prev %s@%d | next %s@%d | %s\n",$lv,$b,$s,$p?@$p[0,1]:('-',0),$n?@$n[0,1]:('-',0),substr($ti,0,40) }
