#!/usr/bin/env bash
# the lowered form of the programs whose golden files change
export TIKO_LIBPATH=build/obj/rtlib/linux-x86_64
for f in macro-header-continuation; do echo "=== GOLDEN $f"; ./bin/tiko -target windows-x86_64 --dump-ir tests/mir/src/$f.bas; echo "=== END"; ./bin/tiko -target linux-x86_64 tests/mir/src/$f.bas -o /tmp/$f && /tmp/$f; echo "=== RAN"; done
