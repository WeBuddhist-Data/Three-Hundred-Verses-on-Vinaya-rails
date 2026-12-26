use strict; use warnings; use utf8; binmode STDOUT,':utf8';
my $d='0-INBOX/temp/TOC-odldan'; my $name='འདུལ་བ་སུམ་བརྒྱ་པ་འགྲེལ་བ་འོད་ལྡན་བོད་02';
sub enc { my $p=shift; utf8::encode($p); $p }
open my $h,'<:utf8',"$d/source-snapshot.md" or die; my @L=<$h>; s/\s+\z// for @L;
sub shad { my $t=shift; $t=~s/[\x{f0b}\s]+$//; return "$t\x{f0b}\x{f0d}" if $t=~/\x{f44}$/; return $t if $t=~/[\x{f40}\x{f42}\x{f64}][\x{f71}-\x{f84}]*$/; "$t\x{f0d}" }
my (@R,@drop);
for my $k ('A'..'D') { open $h,'<:utf8',"$d/out-$k.tsv" or die; while(<$h>){ s/[\r\n]+\z//; next unless /\S/; my($lv,$t,$beg,$st,$ev,$conf,$note)=split /\t/,$_,-1; my($b)=$beg=~/(\d+)/; my($s)=$st=~/(\d+)/;
  die "not verbatim $k $b\n" if index($L[$s-1],$t)<0;
  if (($note//'')=~/exception marker/ || ($k eq 'A' && ($b==10||$b==224||$b==270))) { push @drop,"$k L$b $t"; next }
  push @R,{lv=>$lv,t=>$t,l=>$b,s=>$s,conf=>$conf,note=>$note//'',k=>$k} } }
my @c; my $md=""; my $prev=0; my %n; my %cf;
for my $r (@R) { my $lv=$r->{lv}; die "level jump $r->{k} L$r->{l}\n" if $lv>$prev+1; $prev=$lv; $n{$lv}++; $cf{$r->{conf}}++;
  splice @c,$lv if @c>$lv; $c[$lv-1]++; $md.=("   " x ($lv-1))."* ".join('.',@c[0..$lv-1])." ".shad($r->{t})."\n" }
my $src="1-SOURCES/Commentaries/$name.md";
die "source changed\n" unless do { open my $a,'<:raw',enc($src) or die; open my $b,'<:raw',"$d/source-snapshot.md" or die; local $/; <$a> eq <$b> };
my $dir="0-INBOX/$name"; mkdir enc($dir) unless -d enc($dir); my $f="$dir/$name TOC Tree.md"; die "exists\n" if -e enc($f) && !$ENV{OVER};
open my $o,'>:raw',enc($f) or die "$!"; my $out="---\nsource_file: \"$src\"\nstage: toc-tree\ndate: 2026-12-26\nstatus: draft\n---\n\n## དཀར་ཆག\n\n$md"; utf8::encode($out); print $o $out;
print "entries ",scalar(@R),"; levels ",join(' ',map{"$_=$n{$_}"}sort keys %n),"; conf ",join(' ',map{"$_=$cf{$_}"}sort keys %cf),"; dropped ",scalar(@drop),"\n$md";
