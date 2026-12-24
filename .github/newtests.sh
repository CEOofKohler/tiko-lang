#!/usr/bin/env bash
# newtests.sh : runs every test file listed in .github/newtests.txt, one by one
while read -r t; do [ -f "$t" ] || continue; n=${t#tests/}; o=$(bash build/test.sh --no-build --filter "$n" 2>&1); r=$?
  if [ $r -eq 0 ]; then echo "=== NEWTEST $n PASS $(echo "$o" | grep -oE '[0-9]+ skipped' | tail -1)"; else echo "=== NEWTEST $n FAIL"; echo "$o" | tail -40 | cut -c1-300; fi
done < .github/newtests.txt
