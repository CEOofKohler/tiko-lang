# every new or changed test whose program is plain BASIC, compiled and run by FreeBASIC itself, against what the test expects of tiko
use strict; my $fbc=$ENV{FBC}; my (%n); mkdir "/tmp/f";
sub slurp { open my $f,"<:raw",$_[0] or return ""; local $/; my $t=<$f>; $t=~s/\r//g; $t }
for my $x (glob ".github/fbc/*.bas"){ my $o=`timeout 60 $fbc -lang fb -w all $x -x /tmp/f/x 2>&1`; print "=== EXTRA $x rc=$?\n$o"; print `timeout 10 /tmp/f/x 2>&1` if $?==0; unlink "/tmp/f/x" }
open my $l,"<",".github/newtests.txt" or die; while(my $t=<$l>){ $t=~s/\s+//g; my $c=slurp($t); my ($a)=$c=~/^'' ARGS: (.*)$/m; next unless defined $a; my ($src)=$a=~/(\S+\.bas)/; next unless $src && -f $src;
 my @run=$c=~/^'' EXPECT-RUN-OUT: (.*)$/mg; my @err=$c=~/^'' EXPECT-OUT: \S*?\((\d+),\d+\): error/mg; my $mt=$a=~/-mt\b/?"-mt":""; my $ex=$a=~/-exx/?"-exx":$a=~/-ex\b/?"-ex":"";
 unlink "/tmp/f/x"; my $o=`timeout 60 $fbc -lang fb $mt $ex -maxerr inf $src -x /tmp/f/x 2>&1`; my $ok=-x "/tmp/f/x"; my @fe; while($o=~/\((\d+)\) error (\d+): ([^\n]*)/g){ push @fe,[$1,$2,$3] }
 if(@err){ my %f=map {$_->[0]=>1} @fe; my %e=map {$_=>1} @err; my @only=grep {!$f{$_}} sort {$a<=>$b} keys %e; my @more=grep {!$e{$_->[0]}} @fe; my $w=(@only||@more)?"DIFFERS":"SAME LINES"; $n{"diag $w"}++;
  print "=== DIAG $t $w\n"; print "   tiko refuses, fbc does not: @only\n" if @only; print "   fbc refuses, tiko does not: $_->[0]: $_->[1] $_->[2]\n" for @more; next }
 unless($ok){ $n{"fbc cannot compile"}++; print "=== FBC-NO $t ",(@fe?"line $fe[0][0]: $fe[0][1] $fe[0][2]":substr($o,0,200)),"\n"; next }
 next unless @run; my $r=`timeout 15 /tmp/f/x </dev/null 2>&1`; $r=~s/\r//g; my $p=0; my $bad; for my $e (@run){ my $i=index($r,$e,$p); if($i<0){ $bad=$e; last } $p=$i+length $e }
 if(defined $bad){ $n{"run DIFFERS"}++; print "=== RUN $t DIFFERS: not in fbc's output (after the match before it): $bad\n--- fbc printed:\n",substr($r,0,2500),"\n" } else { $n{"run same"}++; print "=== RUN $t SAME\n" } }
print "TOTAL ",join(", ",map {"$_ $n{$_}"} sort keys %n),"\n";
