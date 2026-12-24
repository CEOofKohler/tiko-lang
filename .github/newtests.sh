#!/usr/bin/env bash
# newtests.sh : runs every test file listed in .github/newtests.txt, one by one. PASS needs at least one test to have run; none = NOTRUN.
# A failing one's own program is run again to show its output.
W=; [ -n "$WINDIR" ] && W=1
[ -z "$W" ] && ulimit -S -v 10000000   # a runaway compiler fails its test instead of taking the machine down
# the libraries and fonts the control tests need are in the packaged toolchain, not in the tree
[ -n "$W" ] && for d in toolchains/tiko-windows/pkg/vendor/*/; do v=pkg/vendor/$(basename "$d"); [ -d "$v" ] && cp -rn "$d". "$v/" 2>/dev/null; done
ls pkg/vendor/SDL3/lib/SDL3_ttf.dll pkg/vendor/tkControls/fonts/Inter-Regular.ttf pkg/vendor/compression/lib/compression.dll 2>&1 | sed "s/^/needs: /"
while read -r t; do t=${t%$'\r'}; n=${t#tests/}; [ -f "$t" ] || { echo "=== NEWTEST $n NOTRUN (no such file)"; continue; }
  f=$n; [ -n "$W" ] && f=${n//\//\\}
  o=$(bash build/test.sh --no-build --filter "$f" 2>&1); r=$?; s=$(echo "$o" | grep -oE '[0-9]+ passed, [0-9]+ failed, [0-9]+ skipped' | tail -1); p=${s%% passed*}
  case "$s" in *" 0 skipped"|"") k=0;; *) k=1;; esac
  if [ $r -eq 0 ] && [ "${p:-0}" -ge 1 ]; then echo "=== NEWTEST $n PASS $s"
  elif [ $r -eq 0 ] && [ $k = 1 ]; then echo "=== NEWTEST $n SKIP $s"
  elif [ $r -eq 0 ]; then echo "=== NEWTEST $n NOTRUN $s"
  else echo "=== NEWTEST $n FAIL"; echo "$o" | tail -40 | cut -c1-300
    a=$(sed -n "s/^'' ARGS: //p" "$t" | head -1 | tr -d '\r'); src=$(echo "$a" | tr ' ' '\n' | grep -E '\.(tiko|bas)$' | head -1); H=linux; [ -n "$W" ] && H=windows
    if [ -f "$src" ]; then opt=$(echo "$a" | tr ' ' '\n' | grep -E '^-(mt|eoverflow|exx|O)' | tr '\n' ' '); TIKO_LIBPATH=build/obj/rtlib/$H-x86_64 timeout 90 ./bin/tiko -target $H-x86_64 $opt $src -o build/obj/nt.exe 2>&1 | head -30 | cut -c1-200; echo "--- its output here:"; timeout 20 build/obj/nt.exe 2>&1 | head -40 | cut -c1-200; rm -f build/obj/nt.exe; fi; fi
done < .github/newtests.txt
