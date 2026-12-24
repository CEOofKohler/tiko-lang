#!/usr/bin/env bash
# tkwin.sh : Release compiler, then tkEdit with it, on the last release's libraries and this tree's packages
set -e
bash build/build.sh Release --no-dll
T=toolchains/tiko-windows; ls $T $T/lib | tr '\n' ' '; echo
cp -f bin/tiko.exe $T/tiko.exe
for d in pkg/std pkg/sys inc; do cp -rf $d/. $T/$d/; done
for d in pkg/vendor/*/; do cp -rf "$d". "$T/$d"; done
for d in $T/lib/*/; do n=$(basename $d); [ -d build/obj/rtlib/$n ] && { cp -f build/obj/rtlib/$n/* $d/ 2>/dev/null || true; echo "runtime $n"; }; done
MSYS_NO_PATHCONV=1 cmd /c "tkedit\\build.bat toolchains\\tiko-windows" 2>&1 | tail -60
ls -la tkedit/bin/; test -f tkedit/bin/tkedit.exe && echo "=== TKEDIT BUILT"
