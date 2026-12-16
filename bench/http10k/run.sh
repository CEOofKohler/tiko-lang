#!/usr/bin/env bash
# bench/http10k/run.sh -- the 10k-connection bench (decision record 0022, P6).
#
# Builds server.tiko and client.tiko (-mt -O2) with this tree's compiler, then for server loops
# 1, 2, 4, ... and one per hardware thread runs the server and the client -- CONNS connections (10000)
# from CLOOPS client loops (4), WARM-UP 2 s, then SECS measured (10) -- and appends one row per
# run to RESULTS.md. Git Bash on Windows, Linux (WSL too), macOS.
#
#     bash bench/http10k/run.sh            TIKO=..., BENCH_LIBPATH=..., CONNS, SECS, CLOOPS, PORT
#
# THE RUNTIME IS THIS TREE'S (build/test.sh's overlay; run build/test.sh once to make it), not an
# inherited TIKO_LIBPATH: a shell set up for another checkout links that checkout's runtime.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$HERE/../.." && pwd)
EXE=
case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*) TGT=windows-x86_64; OSN="Windows 11"; EXE=.exe
                          CPU=$(powershell -NoProfile -Command "(Get-CimInstance Win32_Processor).Name" 2>/dev/null | tr -d '\r' | sed 's/ *$//') ;;
    Linux)  TGT=linux-$( [ "$(uname -m)" = aarch64 ] && echo arm64 || echo x86_64 )
            OSN=$( grep -qi microsoft /proc/version 2>/dev/null && echo "Linux (WSL2)" || echo Linux )
            CPU=$(grep -m1 "model name" /proc/cpuinfo | sed 's/.*: //') ;;
    Darwin) TGT=macos-arm64; OSN=macOS; CPU=$(sysctl -n machdep.cpu.brand_string) ;;
    *) echo "run.sh: unknown OS $(uname -s)" >&2; exit 2 ;;
esac
TIKO=${TIKO:-$ROOT/bin/tiko$EXE}
export TIKO_LIBPATH=${BENCH_LIBPATH:-$ROOT/build/obj/rtlib/$TGT}
[ -d "$TIKO_LIBPATH" ] || { echo "run.sh: no runtime at $TIKO_LIBPATH (run build/test.sh once)" >&2; exit 3; }
CONNS=${CONNS:-10000}; SECS=${SECS:-10}; CLOOPS=${CLOOPS:-4}; PORT=${PORT:-19100}
OUT=$HERE/out; mkdir -p "$OUT"
for f in server client; do
    "$TIKO" -target $TGT -mt -O2 "$HERE/$f.tiko" -o "$OUT/$f$EXE" || { echo "run.sh: $f did not build" >&2; exit 3; }
done
ulimit -n 65536 2>/dev/null || ulimit -n "$(ulimit -Hn)" 2>/dev/null
# timeout(1), or perl's alarm where there is none (macOS without coreutils)
Timeout() { if command -v timeout >/dev/null; then timeout "$@"; else perl -e 'alarm shift; exec @ARGV' "$@"; fi; }
N=$(nproc 2>/dev/null || sysctl -n hw.ncpu)
COMMIT=$(git -C "$ROOT" rev-parse --short HEAD 2>/dev/null || echo ?)
DATE=$(date +%Y-%m-%d)
[ -f "$HERE/RESULTS.md" ] || printf '%s\n' "# http10k results" "" \
    "| Date | OS | CPU | Commit | Server loops | Client loops | Connections | Req/s | p50 ms | p99 ms | Server peak MB |" \
    "| --- | --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |" > "$HERE/RESULTS.md"
LOOPS=; L=1; while [ $L -lt "$N" ]; do LOOPS="$LOOPS $L"; L=$((L * 2)); done; LOOPS="$LOOPS $N"   # 1 2 4 ... N
for L in $LOOPS; do
    P=$((PORT + L))
    "$OUT/server$EXE" $L $P > "$OUT/server-$L.log" 2>&1 &
    SP=$!
    sleep 1
    Timeout $((SECS + 120)) "$OUT/client$EXE" $CONNS $SECS $CLOOPS $P > "$OUT/client-$L.log" 2>&1
    for t in $(seq 1 30); do kill -0 $SP 2>/dev/null || break; sleep 1; done
    kill $SP 2>/dev/null && echo "run.sh: loops $L: the server did not quit; killed" >&2
    wait $SP 2>/dev/null
    C="$OUT/client-$L.log"; S="$OUT/server-$L.log"
    got=$(sed -n 's/.*connected= *\([0-9]*\).*/\1/p' "$C")
    err=$(sed -n 's/.*errors= *\([0-9]*\).*/\1/p' "$C")
    rps=$(sed -n 's/.*rps= *\([0-9]*\).*/\1/p' "$C")
    p50=$(sed -n 's/.*p50_ms= *\([0-9.]*\).*/\1/p' "$C")
    p99=$(sed -n 's/.*p99_ms= *\([0-9.]*\).*/\1/p' "$C")
    peak=$(sed -n 's/.*peak_mb= *\([0-9.]*\).*/\1/p' "$S")
    row="| $DATE | $OSN | $CPU | $COMMIT | $L | $CLOOPS | $got | $rps | $p50 | $p99 | $peak |"
    echo "$row"; [ "${err:-1}" = 0 ] || echo "run.sh: loops $L: $err connection errors ($C)" >&2
    echo "$row" >> "$HERE/RESULTS.md"
done
