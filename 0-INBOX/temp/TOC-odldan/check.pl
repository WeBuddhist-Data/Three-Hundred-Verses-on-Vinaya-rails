use strict; use warnings; use utf8; binmode STDOUT,':utf8';
open my $h,'<:utf8','source-snapshot.md'; my @L=<$h>; s/\s+\z// for @L;
my $k=shift; open $h,'<:utf8',"out-$k.tsv" or die "no out-$k.tsv\n"; my ($n,$err,$prev,$pl)=(0,0,1,0); my %c;
while(<$h>){ s/\s+\z// unless /\t\z/; s/[\r\n]+\z//; next unless /\S/; my($lv,$title,$beg,$st,$ev,$conf)=split /\t/; $n++;
  my $bad=sub { print "row $n: $_[0]\n"; $err++ };
  my ($b)=($beg//'')=~/^L(\d+)$/; my ($s)=($st//'')=~/^L(\d+)$/;
  unless ($lv=~/^\d+$/ && length($title//'') && $b && $s && length($ev//'')) { $bad->("bad row"); next }
  $bad->("level jumps from $prev to $lv") if $lv>$prev+1; $prev=$lv;
  $bad->("evidence not in L$s") if index($L[$s-1]//'',$ev)<0; $bad->("title not in evidence") if index($ev,$title)<0;
  $bad->("title ends with shad or space") if $title=~/[\x{f0d}-\x{f14}\s]$/; $bad->("goes backwards") if $b<$pl; $pl=$b; $c{$conf//'?'}++ }
print "rows $n, errors $err, ",join(' ',map {"$_=$c{$_}"} sort keys %c),"\n";
