#!/usr/bin/env bash
# newtests.sh : runs every test file listed in .github/newtests.txt, one by one; a failing one's own program is run again to show its output
while read -r t; do [ -f "$t" ] || continue; n=${t#tests/}; o=$(bash build/test.sh --no-build --filter "$n" 2>&1); r=$?
  if [ $r -eq 0 ]; then echo "=== NEWTEST $n PASS $(echo "$o" | grep -oE '[0-9]+ skipped' | tail -1)"; else echo "=== NEWTEST $n FAIL"; echo "$o" | tail -40 | cut -c1-300
    a=$(sed -n "s/^'' ARGS: //p" "$t" | head -1 | tr -d '\r'); src=$(echo "$a" | tr ' ' '\n' | grep -E '\.(tiko|bas)$' | head -1); H=linux; [ -n "$WINDIR" ] && H=windows
    if [ -f "$src" ]; then opt=$(echo "$a" | tr ' ' '\n' | grep -E '^-(mt|eoverflow|exx|O)' | tr '\n' ' '); TIKO_LIBPATH=build/obj/rtlib/$H-x86_64 timeout 90 ./bin/tiko -target $H-x86_64 $opt $src -o build/obj/nt.exe 2>&1 | head -12 | cut -c1-200; echo "--- its output here:"; timeout 20 build/obj/nt.exe 2>&1 | head -40 | cut -c1-200; rm -f build/obj/nt.exe; fi; fi
done < .github/newtests.txt
