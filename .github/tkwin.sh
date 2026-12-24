#!/usr/bin/env bash
# tkwin.sh HOST : Release compiler, the tree's runtime and graphics library, then tkEdit on this tree's packages
set -e
H=$1; T=toolchains/tiko-$H; A=$H-x86_64; X=""; [ $H = windows ] && X=.exe; R=$PWD
bash build/build.sh Release --no-dll
if [ $H = linux ]; then for m in SDL3 tkControls sqlite3 compression zint; do sh build/vendorfetch.sh --module $m 2>&1 | grep -v 'Broken pipe' | tail -4; done; fi
mkdir -p build/obj/rtlib; rm -rf build/obj/rtlib/$A; cp -r $T/lib/$A build/obj/rtlib/$A
TKORT_TIKO=$R/bin/tiko$X bash lib/rt/build/build.sh Release $A > build/obj/rt.log 2>&1 || { tail -20 build/obj/rt.log; exit 4; }
for a in lib/rt/lib/$A/libfb*.a lib/rt/lib/$A/fbrt0*.o; do [ -f $a ] && cp -f $a build/obj/rtlib/$A/; done
TKOGFX_TIKO=$R/bin/tiko$X sh lib/gfx/build/build.sh Release $A > build/obj/gfx.log 2>&1 || { tail -20 build/obj/gfx.log; exit 4; }
cp -f lib/gfx/lib/$A/libtkogfx.a build/obj/rtlib/$A/; echo "runtime and graphics library built"
B=$T; [ -d $T/bin ] && B=$T/bin; cp -f bin/tiko$X $B/tiko$X
for d in pkg/std pkg/sys inc; do cp -rf $d/. $T/$d/; done
for d in pkg/vendor/*/; do cp -rf "$d". "$T/$d"; done
cp -f build/obj/rtlib/$A/* $T/lib/$A/ 2>/dev/null || true
if [ $H = windows ]; then MSYS_NO_PATHCONV=1 cmd /c "tkedit\\build.bat toolchains\\tiko-windows" 2>&1 | tail -60; else sh tkedit/build.sh $T 2>&1 | tail -60; fi
test -f tkedit/bin/tkedit$X && echo "=== TKEDIT BUILT"
