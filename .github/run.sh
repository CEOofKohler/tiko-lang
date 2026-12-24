#!/usr/bin/env bash
# run.sh HOST : compile and run every program under probes/, print its output beside the expected one
H=$1; T=$H-x86_64; export TIKO_LIBPATH=build/obj/rtlib/$T; W=$(mktemp -d); n=0
for f in probes/*/*.tiko; do
  b=${f%.tiko}; [ -f $b.want ] || continue
  a=""; [ -f $b.args ] && a=$(tr -d '\r' < $b.args); grep -qE 'std/(tasks|async|aio|http)' $f && a="$a -mt"
  for o in "" "-O 2"; do
    case "$a" in *-O*) [ -n "$o" ] && continue;; esac
    mkdir -p $W/$n; x=$W/$n/p.exe; n=$((n+1))
    lim=60; case $b in */select-range-int64|*/const-repeated-reference) lim=12; [ $H = linux ] && ulimit -S -v 6000000;; *) ulimit -S -v unlimited 2>/dev/null;; esac
    timeout -k 3 $lim ./bin/tiko -target $T $a $o $f -o $x > $W/c.txt 2>&1; rc=$?
    if [ $rc -ne 0 ] || [ ! -f $x ]; then echo "=== $b [$o] COMPILE rc=$rc"; head -c 500 $W/c.txt; echo; continue; fi
    timeout 25 $x > $W/r.txt 2>$W/e.txt; rc=$?
    if diff -q <(tr -d '\r' < $W/r.txt | sed 's/[ ]*$//') <(tr -d '\r' < $b.want | sed 's/[ ]*$//') >/dev/null && [ $rc -eq 0 ]; then echo "=== $b [$o] AS-WANTED"
    else echo "=== $b [$o] DIFFERS rc=$rc"; diff <(tr -d '\r' < $W/r.txt | sed 's/[ ]*$//') <(tr -d '\r' < $b.want | sed 's/[ ]*$//') | head -40 | cut -c1-200; head -c 300 $W/e.txt; fi
    rm -rf $(dirname $x)
  done
done
