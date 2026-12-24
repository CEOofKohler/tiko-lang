#!/usr/bin/env bash
# tkwin.sh HOST : Release compiler, then tkEdit with it, on this tree's packages; then the control programs, with SDL there to link
set -e
H=$1; T=toolchains/tiko-$H; X=""; [ $H = windows ] && X=.exe
bash build/build.sh Release --no-dll
if [ $H = linux ]; then for m in SDL3 tkControls sqlite3 compression zint; do sh build/vendorfetch.sh --module $m 2>&1 | grep -v 'Broken pipe' | tail -4; done; fi
B=$T; [ -d $T/bin ] && B=$T/bin; cp -f bin/tiko$X $B/tiko$X
for d in pkg/std pkg/sys inc; do cp -rf $d/. $T/$d/; done
for d in pkg/vendor/*/; do cp -rf "$d". "$T/$d"; done
for d in $T/lib/*/; do n=$(basename $d); [ -d build/obj/rtlib/$n ] && { cp -f build/obj/rtlib/$n/* $d/ 2>/dev/null || true; echo "runtime $n"; }; done
if [ $H = windows ]; then MSYS_NO_PATHCONV=1 cmd /c "tkedit\\build.bat toolchains\\tiko-windows" 2>&1 | tail -60; else sh tkedit/build.sh $T 2>&1 | tail -60; fi
test -f tkedit/bin/tkedit$X && echo "=== TKEDIT BUILT"
