#!/usr/bin/env bash
# compile each variant with 4 GB and 25 s; where that is not enough, show where the compiler is
export TIKO_LIBPATH=build/obj/rtlib/linux-x86_64
for f in .github/diag/*.bas; do n=$(basename $f .bas); s=$(date +%s.%N)
 ( ulimit -v 4000000; /usr/bin/time -f 'rss %M KB' timeout 25 ./bin/tiko -target linux-x86_64 $f -o /tmp/$n > /tmp/$n.txt 2>&1 ); rc=$?
 echo "=== $n rc=$rc $(echo "$(date +%s.%N) - $s" | bc | cut -c1-5) s $(grep -o 'rss .*' /tmp/$n.txt)"; [ $rc -eq 0 ] && timeout 10 /tmp/$n | head -12 || { head -c 400 /tmp/$n.txt; echo
  ( ulimit -v 4000000; timeout 40 gdb -batch -ex 'set pagination off' -ex 'handle SIGINT stop' -ex run -ex 'bt 14' -ex 'bt -34' --args ./bin/tiko -target linux-x86_64 $f -o /tmp/$n > /tmp/$n.gdb 2>&1 & sleep 9; pkill -INT -x tiko; sleep 14; pkill -9 -x tiko; wait ); grep -E '^#' /tmp/$n.gdb | cut -c1-230 | sed -E 's/\(.*\) (at|from)/ \1/' ; tail -3 /tmp/$n.gdb | cut -c1-200; }
done
