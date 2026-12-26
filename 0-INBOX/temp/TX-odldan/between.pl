use strict; use warnings; use utf8; binmode STDOUT,':utf8';
require './lib.pl'; our (@C,@U);
my %P; open my $h,'<','pos.tsv' or die; while(<$h>){ chomp; my($id,$s)=split /\t/; $P{$id}=[map {$_ eq '-'?undef:[split /:/]} split / /,$s] }
my @off=(0); push @off,$off[-1]+length($_)+1 for @C; my $all=join("\n",@C)."\n";
my %U=map {$_->{id}=>$_} @U;
for my $id (@ARGV) { print "== $id\n"; my @p=grep {$_} @{$P{$id}}; my @o=map {$off[$_->[0]-1]+$_->[1]} @p; my @s=sort {$a<=>$b}@o;
  my $from=$s[0]; my $to=$s[-1]+60; my $t=substr($all,$from,$to-$from); $t=~s/\n+/ ¶ /g;
  if (length($t)>700) { $t=substr($t,0,330)." ……[".length($t)."]…… ".substr($t,-330) } print "$t\n" }
