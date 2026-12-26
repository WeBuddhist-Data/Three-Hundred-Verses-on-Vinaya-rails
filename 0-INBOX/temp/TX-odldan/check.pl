use strict; use warnings; use utf8; binmode STDOUT,':utf8';
chdir '../../..';
sub enc { my $p=shift; utf8::encode($p); $p }
sub rd { open my $h,'<:utf8',enc(shift) or die; local $/; my $t=<$h>; $t=~s/\r//g; $t }
my $name='འདུལ་བ་སུམ་བརྒྱ་པ་འགྲེལ་བ་འོད་ལྡན་བོད་02'; my %V;
for my $f ('1-SOURCES/Text/འདུལ་བ་སུམ་བརྒྱ་པ།.md',"0-INBOX/$name/འདུལ་བ་སུམ་བརྒྱ་པ། དུམ་བུ།.md") {
  for my $b (split /\n\s*\n/, rd($f)) { next unless $b=~/\s\^([0-9]+-[0-9]+[a-z]?)\s*$/; my $id=$1; next if $id=~/-0$/; $b=~s/\s\^\S+\s*$//; $V{$id}=[grep {/\S/ && !/^#/} split /\n/,$b] } }
my $t=rd("0-INBOX/$name/$name-transcluded.md");
my @parts=split /((?:^!\[\[[^\n]*\]\]\n)+)/m,$t; shift @parts; my @G;
while (@parts) { my $e=shift @parts; my $s=shift(@parts)//''; push @G,{ids=>[$e=~/#\^([^\]]+)\]\]/g],seg=>$s} }
sub sy { grep {length} split /[་།༌\s༄༅༎༏༐༑༔]+/, shift }
my @low; my $lines=0;
for my $g (0..$#G) { my @s=sy($G[$g]{seg}); my %bg; $bg{"$s[$_] $s[$_+1]"}=1 for 0..$#s-1;
  for my $id (@{$G[$g]{ids}}) { die "no verse $id" unless $V{$id}; for my $l (@{$V{$id}}) { my @w=sy($l); next if @w<3; $lines++; my $hit=grep {$bg{"$w[$_] $w[$_+1]"}} 0..$#w-1; my $r=$hit/(@w-1); push @low,[$g,$id,$r,$l,length $G[$g]{seg}] if $r<0.5 } } }
print "groups ",scalar(@G),", lines checked $lines, low ",scalar(@low),"\n";
printf "g%d [%s] %.2f seg=%d %s\n",$_->[0],$_->[1],$_->[2],$_->[4],$_->[3] for @low;
print "--- closest commentary reading\n";
open my $h,'<:utf8',enc("0-INBOX/temp/TX-odldan/comm-snapshot.md") or die; my @cl; my $ln=0; while(<$h>){ $ln++; push @cl,map {[$ln,$_]} grep {/\S/} split /(?<=[།༑])\s*/, $_ }
for my $x (@low) { next if $x->[3]=~/བསླབ་པའི་གཞི|བཅོ་ལྔ/; my @w=sy($x->[3]); my %c; $c{$_}++ for @w; my ($best,$bs)=(undef,0); for my $c (@cl) { my @s=sy($c->[1]); next if @s>2*@w; my %d=%c; my $n=grep { $d{$_} && $d{$_}-- } @s; my $sc=$n/(@w>@s?@w:@s); ($best,$bs)=($c,$sc) if $sc>$bs } print "$x->[1] R: $x->[3]\n      C(L$best->[0]): $best->[1]\n" if $best }
