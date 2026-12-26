use strict; use warnings; use utf8; binmode STDOUT,':utf8';
require './lib.pl'; our (@C,@U);
my $name='འདུལ་བ་སུམ་བརྒྱ་པ་འགྲེལ་བ་འོད་ལྡན་བོད་02'; my $root='1-SOURCES/Text/འདུལ་བ་སུམ་བརྒྱ་པ།.md';
my $copy="0-INBOX/$name/འདུལ་བ་སུམ་བརྒྱ་པ། དུམ་བུ།.md";
my @lead=(
 [2,'ད་ནི།'],[3,'ད་ནི་ངེས་པར་འབྱུང་བའི'],[4,'དེ་ལྟར་སྤྱིར་བཏང་བ་རྣམས'],[5,'ད་ནི་གསོད་པའི་ཡན་ལག'],[7,'འདིར་གཞུང་ཡང་།'],[8,'ལྷག་མ་དང་བཅས་པ་བསྟན'],[22,'ཇི་སྟེ་ལུགས་ཀྱིས'],[30,'ཞར་ལ་དེའི་ཕྱོགས'],
 [34,'གཞན་ཡང་།'],[37,'འདིར་ཡང་།'],[38,'འདི་མན་ཆད་ནི'],[58,'འདིའི་རབ་ཏུ་དབྱེ་བ་ནི'],[59,'བཅོལ་བ་རྐུ་བ་ལ'],[65,'དེ་ལྟར་ན།'],[66,'ད་ནི་བདག་པོའི་རབ'],[79,'གང་ཞིག་ཤི་བའི་ཡོ་བྱད'],
 [91,'རྫས་དང་འདྲ་བ་ཅི་ཞིག'],[103,'ཡིད་གཅུགས་པའི་ཡུལ་བསྟན'],[106,'ད་ནི་མ་བྱིན་ལེན་པའི'],[107,'གཞན་ཡང་།'],[109,'ད་ནི་མཚན་ཉིད་ལྷག་མ'],[110,'ད་ནི་དངོས་གཞིའི་ཡན'],[111,'འོ་ན་བུ་གར'],[113,'འོ་ན་རྣམ་པར་འབྱེད'],
 [114,'ད་ནི་ལྟུང་བའི་རྣམ་པར'],[115,'ད་ནི་ཕྱོགས་དང་མཐུན'],[120,'བུད་མེད་རྣམས་དང་ལྷན་ཅིག་ཏུ'],[122,'མིའི་ཆོས་བླ་མ་དེ་ཡང'],[123,'དེ་དག་གི་དཔེར་བརྗོད'],[125,'དེའི་ཆོས་ཉིད་ཀྱང་།'],[126,'དེ་ཡང་དཔེར་བརྗོད་ན།'],[127,'ཡོངས་སུ་ཉམས་པའི་དབང'],
 [129,'གཞན་ལ་སྙད་བཏགས་ནས་བརྗོད་པའི་དབང'],[130,'དོན་མཐུན་པ་སྟོན་པའི་དབང'],[131,'ཟུར་གྱིས་གླེང་པའི་དབང'],[132,'གཞན་ཡང་།'],[133,'ཕྱི་མ་ཡང་དག་པ་ལ'],[134,'ཅང་མི་སྨྲ་བས་དང་དུ་ལེན་པའི'],[136,'འདི་ལྟར།'],[137,'དེ་དག་གི་མཚན་ཉིད་ཀྱང'],
 [138,'གཞན་ཡང་།'],[145,'གཞན་ཡང་།'],[146,'གལ་ཏེ་མཛའ་བོ་དབྱེ'],[148,'འོ་ན་སྦྱར་བའི་ཆང་དང'],[149,'དེ་ནི་ལྟུང་བའི་རྣམ་པར'],[156,'གཞན་ཡང་།'],[159,'དམིགས་ཀྱིས་བསལ་བ་ནི།'],[161,'གཞན་ཡང་།'],[162,'ཆུ་ལ་འཕྱོ་བའི་དམིགས'],[164,'གཞན་ཡང་།'],
 [165,'དམིགས་ཀྱིས་བསལ་བ་བཤད'],[166,'གཞན་ཡང་།'],[167,'དམིགས་ཀྱིས་བསལ་བ་བཤད'],[168,'འདིའི་དམིགས་ཀྱིས་བསལ'],[171,'དམིགས་ཀྱིས་བསལ་བ་བཤད'],[172,'གཞན་ཡང་།'],[181,'གཞན་ཡང་།'],[183,'བཤད་པ།'],[185,'ཞག་བདུན་པ་བཤད་པ།'],[186,'ཇི་སྲིད་འཚོའི་བར་དུ་བཅང་བའི་དབང'],
 [190,'དམིགས་ཀྱིས་དབྱེ་བ་ནི།'],[201,'དེ་དག་གི་མཚན་ཉིད་ཀྱང'],[208,'གཞན་ཡང་།'],[213,'གཞན་ཡང་།'],[223,'དེའི་འོག་ཏུ།'],[231,'ཇི་སྟེ་དེ་ནི་བཅོམ་ལྡན'],[232,'འདི་ཉིད།'],[234,'གནས་ཞེས་གང་དག་བསྟན'],[235,'གནས་པའི་རང་བཞིན་བཤད'],[243,'དེ་ལྟར་ཡོངས་སུ་རྫོགས་པར་བྱས']);
sub after_shad { my($ln,$p)=@_; my $pre=substr($C[$ln-1],0,$p); my $l=$ln-1; while ($pre!~/\S/ && $l>0) { $l--; $pre=$C[$l] } return 1 if $pre=~/[\x{f0d}-\x{f14}]\s*$/; return 1 if $pre=~/[\x{f40}\x{f42}\x{f64}][\x{f72}\x{f74}\x{f7a}\x{f7c}]?\s*$/ && ($p==0 || $pre=~/\s$/); 0 }
my @G; open my $h,'<:utf8','cuts.tsv' or die; while(<$h>){ chomp; my($ln,$cut,$t,$ids)=split /\t/; push @G,{ln=>$ln,pos=>$cut,ids=>[map {(split /:/)[0]} split / /,$ids]} }
my %lead=map {($_->[0]=>$_->[1])} @lead; die "dup lead" unless keys(%lead)==@lead;
my @bad;
for my $n (sort {$a<=>$b} keys %lead) { my $g=$G[$n-1]; my $s=$lead{$n}; my ($ln,$lim)=($g->{ln},$g->{pos}); my $found;
  for my $back (0..6) { my $l=$ln-$back; my $seg = $back ? $C[$l-1] : substr($C[$l-1],0,$lim); next unless $seg=~/\S/; my $i=rindex($seg,$s); if ($i>=0) { if (after_shad($l,$i)) { $g->{ln}=$l; $g->{pos}=$i; $found=1 } else { push @bad,"row $n: not after shad L$l" ; $found=1 } last } last if $back && !$found && length($seg)>0 && $back>=4 }
  push @bad,"row $n: lead not found" unless $found }
# single-line root units
my %have=map { my $x=$_; map {(my $b=$_)=~s/[a-z]$//; ($b=>1)} @{$x->{ids}} } @G;
my @colo=([442,'1-38'],[1040,'2-69'],[1214,'3-14'],[1353,'4-22'],[1413,'5-9'],[1448,'6-7'],[1485,'7-8'],[1550,'8-10'],[1719,'9-17'],[1759,'10-7'],[1831,'11-10'],[1885,'12-11'],[1965,'13-13'],[2081,'14-14']);
for (@colo) { my($ln,$id)=@$_; my $i=rindex($C[$ln-1],'དགེ་ཚུལ་གྱི་ཚིག་ལེའུར་བྱས་པའི་འགྲེལ་པ་ལས'); die "colo $ln" unless $i>=0 && after_shad($ln,$i); push @G,{ln=>$ln,pos=>$i,ids=>[$id]} }
my $i=index($C[9],'ཐམས་ཅད་མཁྱེན་པ་ལ་ཕྱག'); die "homage" unless $i>0 && after_shad(10,$i); push @G,{ln=>10,pos=>$i,ids=>['0-1']};
die "L2145" unless $C[2144]=~/^གང་གི་མན་ངག/; push @G,{ln=>2145,pos=>0,ids=>['15-4']};
die "L2169" unless $C[2168]=~/^འཕགས་པ་གཞི/; push @G,{ln=>2169,pos=>0,ids=>['15-5']};
# order by root
my @order; for my $u (@U) { my $id=$u->{id}; my @p=grep {(my $b=$_)=~s/[a-z]$//; $b eq $id} map {@{$_->{ids}}} @G; die "missing $id" unless @p; push @order, sort @p }
my %at; for my $g (@G) { $at{$_}=[$g->{ln},$g->{pos}] for @{$g->{ids}} }
my @prev=(0,0); for my $id (@order) { my($l,$p)=@{$at{$id}}; push @bad,"order $id L$l:$p before L$prev[0]:$prev[1]" if $l<$prev[0] || ($l==$prev[0] && $p<$prev[1]); push @bad,"shad $id L$l" unless after_shad($l,$p); @prev=($l,$p) }
die join("\n",@bad),"\n" if @bad;
# compose
{ open my $o,">:utf8","at.tsv" or die; print $o "$_\t$at{$_}[0]\t$at{$_}[1]\n" for @order; }
my %split; for (@order) { if (/^(.*?)([a-z])$/) { push @{$split{$1}},$_ } }
my %cut; for my $id (@order) { my($l,$p)=@{$at{$id}}; push @{$cut{$l}{$p}},$id }
sub link_of { my $id=shift; $id=~/[a-z]$/ ? "![[$copy#^$id]]" : "![[$root#^$id]]" }
my @out; my $fm=0;
my $blank=sub { push @out,'' if @out && $out[-1] ne '' };
for my $ln (1..@C) { my $l=$C[$ln-1]; if (!$cut{$ln}) { push @out,$l unless $l eq '' && @out && $out[-1] eq ''; next }
  my $from=0; for my $p (sort {$a<=>$b} keys %{$cut{$ln}}) { if ($p>$from) { my $s=substr($l,$from,$p-$from); $s=~s/\s+$//; if ($s ne '') { push @out,$s } } $blank->(); push @out,map {link_of($_)} @{$cut{$ln}{$p}}; push @out,''; $from=$p }
  push @out,substr($l,$from) }
sub enc { my $p=shift; utf8::encode($p); $p }
my $dir="0-INBOX/$name"; chdir '../../..' or die; mkdir enc($dir) unless -d enc($dir);
sub wr { my($f,$s)=@_; die "exists $f\n" if -e enc($f) && !$ENV{OVER}; $s=~s/\n/\r\n/g; utf8::encode($s); open my $o,'>:raw',enc($f) or die "$f $!"; print $o $s }
wr("$dir/$name-transcluded.md", join("\n",@out)."\n");
my $c="---\ntitle: འདུལ་བ་སུམ་བརྒྱ་པ། དུམ་བུ།\nsource_file: \"$root\"\nstage: split-root\nstatus: draft\n---\n\n";
for my $u (@U) { my $id=$u->{id}; next unless $split{$id}; my @parts=@{$split{$id}};
  my %len=('2-17'=>[3,1],'2-32'=>[1,1,2],'2-57'=>[1,3],'2-61'=>[1,3],'4-3'=>[1,1,2]); my $L=$len{$id}||[2,2]; die "parts $id" unless @$L==@parts; my $k=0;
  for my $j (0..$#parts) { my @l=@{$u->{l}}[$k..$k+$L->[$j]-1]; $k+=$L->[$j]; $l[-1].=" ^$parts[$j]"; $c.=join("\n",@l)."\n\n" } die "lines $id" unless $k==@{$u->{l}} }
wr($copy,$c);
# verify
open my $r,'<:utf8',enc("$dir/$name-transcluded.md") or die; my $t=do {local $/; <$r>}; my $e=()=$t=~/^!\[\[/mg; $t=~s/^!\[\[.*\n//mg;
my $a=join("\n",@C); s/\s+//g for $a,$t; print $a eq $t ? "COMMENTARY TEXT UNCHANGED\n" : "TEXT DIFFERS\n";
print "embeds $e, root units ",scalar(@U),", split units ",scalar(keys %split),", parts ",scalar(grep {/[a-z]$/} @order),"\n";
