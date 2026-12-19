# Benchmarks

Two sets: the ten [Benchmarks Game](https://benchmarksgame-team.pages.debian.net/benchmarksgame/)
programs in tiko, C, Rust, Go and Zig (`game/`), and two older micro-benchmarks in tiko and C
(`sieve`, `mandel`).

## The Benchmarks Game suite

Each program is written to **one algorithm in all five languages**: idiomatic, single-threaded,
with C as the reference the others follow, data structure for data structure and in the same
arithmetic order. Every output is verified before it is timed, against a Python reference
(`oracle.py`) and byte for byte against C's, so a fast wrong answer cannot appear in a table.

### Windows 11 (windows-x86_64)

| Program | tiko | C | Rust | Go | Zig |
| --- | ---: | ---: | ---: | ---: | ---: |
| `binary-trees` | 17.54 (1.05) | 16.65 | 17.55 (1.05) | 11.62 (0.70) | 6.00 (0.36) |
| `fannkuch-redux` | 23.14 (0.99) | 23.39 | 17.73 (0.76) | 21.85 (0.93) | 24.25 (1.04) |
| `fasta` | 2.40 (1.08) | 2.22 | 2.14 (0.96) | 2.33 (1.05) | 2.09 (0.94) |
| `k-nucleotide` | 4.51 (1.20) | 3.75 | 3.00 (0.80) | 9.49 (2.53) | 5.53 (1.48) |
| `mandelbrot` | 10.75 (1.01) | 10.62 | 11.00 (1.04) | 11.79 (1.11) | 11.00 (1.04) |
| `n-body` | 2.05 (0.95) | 2.15 | 1.54 (0.72) | 2.58 (1.20) | 1.48 (0.69) |
| `pidigits` | 0.39 (0.97) | 0.40 | 0.40 (1.00) | 1.00 (2.49) | 0.39 (0.97) |
| `regex-redux` | 1.63 (1.01) | 1.62 | 0.67 (0.41) | 21.11 (13.06) | 1.58 (0.98) |
| `reverse-complement` | 0.50 (1.08) | 0.46 | 0.69 (1.50) | 0.59 (1.29) | 0.46 (1.01) |
| `spectral-norm` | 1.19 (1.05) | 1.14 | 1.16 (1.02) | 1.12 (0.99) | 1.15 (1.01) |

### Ubuntu 22.04 under WSL2 (linux-x86_64)

| Program | tiko | C | Rust | Go | Zig |
| --- | ---: | ---: | ---: | ---: | ---: |
| `binary-trees` | 7.71 (0.91) | 8.45 | 6.69 (0.79) | 10.59 (1.25) | 5.37 (0.64) |
| `fannkuch-redux` | 24.23 (0.99) | 24.53 | 17.85 (0.73) | 20.54 (0.84) | 25.19 (1.03) |
| `fasta` | 2.21 (1.02) | 2.16 | 2.12 (0.98) | 2.28 (1.06) | 2.24 (1.03) |
| `k-nucleotide` | 4.08 (1.19) | 3.42 | 2.80 (0.82) | 8.41 (2.46) | 5.21 (1.52) |
| `mandelbrot` | 10.41 (1.00) | 10.41 | 10.59 (1.02) | 11.34 (1.09) | 10.64 (1.02) |
| `n-body` | 1.96 (0.96) | 2.04 | 1.49 (0.73) | 2.47 (1.21) | 1.34 (0.66) |
| `pidigits` | 0.41 (1.01) | 0.41 | 0.41 (0.99) | 0.92 (2.25) | 0.41 (0.99) |
| `regex-redux` | 0.86 (1.01) | 0.85 | 0.57 (0.67) | 18.50 (21.75) | 0.80 (0.95) |
| `reverse-complement` | 0.43 (1.29) | 0.33 | 0.54 (1.61) | 0.54 (1.63) | 0.37 (1.11) |
| `spectral-norm` | 1.10 (1.03) | 1.07 | 1.07 (1.00) | 1.04 (0.98) | 1.07 (1.00) |

Fastest of three runs, in seconds; the ratio to C is in brackets, so below 1.00 is faster than
C. Measured 2026-12-19 on one desktop (AMD Ryzen 9 7950X3D, 64 GB), each process pinned to one
CPU (under WSL2 the pin fixes a vCPU, not a core). Do not compare these times with the tables
this page had before: those came from a laptop, and their Windows runs were not pinned, because
`run.py`'s pin failed there without saying so.

| Language | Compiler | Flags |
| --- | --- | --- |
| tiko | tiko 0.2.3, the packaged toolchain at `fdd31c1c2` | `-O2` |
| C | clang 23.1.5 on Windows, 18.1.8 on Linux -- the clang tiko itself uses | `-O2` |
| Rust | rustc 1.100.0 | `-C opt-level=3` |
| Go | go 1.27.2 | defaults |
| Zig | zig 0.17.0 | `-O ReleaseFast -mcpu baseline` |

Nothing is built for the native CPU, so every language gets the same baseline x86-64. pidigits
uses GMP from C, tiko, Rust and Zig (6.3.0 on Windows, 6.2.1 on Linux), and Go's `math/big`;
regex-redux uses PCRE2 with its JIT from C, tiko and Zig (10.49 on Windows, 10.39 on Linux),
Rust's `regex` crate 1.13.1, and Go's `regexp`.

### Where tiko stands

tiko and C go through the same clang, so the gap between them is what the language and its
library cost. On eight of the ten programs tiko is within 8% of C on both targets, and faster on
some. The two exceptions are both library, not code generation:

- **k-nucleotide, 1.2x on both.** It counts with `std/containers` `Map`, where C has a small
  table written for this program.
  - Every `m[ k ] += 1` in the hot loop is inlined. The only call left in `CountAll` is the
    map's `InsertBlank`, which runs only when a key is new.
  - So the remaining gap is inside the unit, not across modules. Cross-module inlining does not
    help it: the same objects relinked with ThinLTO (`-flto=thin`) ran about 4% slower
    (tiko 0.1.8, 2026-11-29).
- **reverse-complement on Linux, 1.3x** (1.1x on Windows). tiko's arrays are zero-filled when
  they are dimensioned and `redim preserve` copies, where C's `malloc` leaves memory untouched
  and glibc's `realloc` grows a large block without copying it; switching the two output arrays to
  `allocate` brought the Windows time into C's range when it was tried (2026-10-17). The program
  takes under half a second, and on Linux single runs of it vary widely; eleven runs of each
  gave the same ratio.

### Why some languages beat C

**binary-trees: the allocator, not the compiler.** The program allocates and frees about 600
million 16-byte nodes, so it measures memory management.

- C, tiko and Rust call the system allocator once per node: the Universal CRT's heap on Windows,
  which is slow per call (17-18 s), and glibc's on Linux, whose per-thread cache is fast (7-8 s).
- Zig's default allocator in a release build is its own (`smp_allocator`): per-size pools, no
  locking. Built against the C runtime, where its default becomes `malloc`, the same Zig program
  takes 19.3 s on Windows and 9.4 s on Linux -- slower than C on both.
- Go never frees a node: allocation is a pointer bump and the garbage collector reclaims whole
  dead trees, cheaply, because nearly all of them die young. The tables hold it to one CPU, which
  it shares with its collector: 11-12 s on both systems. Not pinned, the collector runs beside the
  program on other cores and Go takes 5.8-5.9 s on both, for more CPU time in total (14 s against
  11 s on Linux).

**n-body: Rust and Zig vectorize.** Their references promise the optimizer that two bodies never
overlap, and LLVM computes the x, y and z updates two doubles at a time: Rust's executable has
180 packed double-precision arithmetic instructions where C's has 31 (Windows). Marking C's two
body pointers `restrict` changes neither that count nor the time with clang 23.1.5. tiko is
where C is, or slightly faster.

**fannkuch-redux: Rust, by a quarter, on both systems.** Not investigated. Here the runs repeat
within 1%, but the program is sensitive to the shape of the code: on the laptop these tables used
to come from, with rustc 1.98.0, Rust was 5-8% *slower* than C.

**k-nucleotide: the hash tables.** Rust uses std's `HashMap` (a SwissTable) with a cheap
multiplicative hasher in place of the default SipHash, which resists hash flooding and is slow;
Zig its `AutoHashMap`; C a small open-addressing table of its own; Go its built-in map. tiko's
`Map` is open-addressed too, and like C's it picks a key's slot from the high bits of the key
times 2^64/phi: the k-mer keys are small dense integers, which that spreads over nearly distinct
slots where a random-looking hash collides at the load factor's rate.

**regex-redux: the regex engines.** Rust's `regex` crate (finite automata with literal
prefilters, no backtracking) is fastest. C, tiko and Zig all run PCRE2's JIT, so they tie. Go's
`regexp` guarantees linear time and has no JIT, and is 13-22x slower here.

**pidigits: GMP.** Everything but Go calls the same GMP, whose inner loops are hand-written
assembly; Go's pure-Go `math/big` is 2.2-2.5x slower.

### Not covered

Native Linux (the Linux numbers are WSL2), multithreaded variants -- the Benchmarks Game's own
fastest programs are parallel -- and other machines.

### Running it

```bash
python bench/run.py                    # every program, every language, 3 timed runs
python bench/run.py --quick --check    # small sizes, verify only
python bench/run.py --only n-body,fasta --lang tiko,c --runs 5
```

`run.py` finds each compiler through `BENCH_TIKO`, `BENCH_CC` (else the clang tiko uses),
`BENCH_RUSTC`, `BENCH_CARGO`, `BENCH_GO` and `BENCH_ZIG`, then a `bench-tools` directory, then
`PATH`. pidigits and regex-redux also need GMP and PCRE2: on Windows a MinGW prefix holding both
(`BENCH_LIBS`), on Linux their headers (`BENCH_INC`). Builds and the generated inputs go to
`game/build/` (`~/.cache/tiko-bench` under WSL), which is not tracked.

## Micro-benchmarks: sieve and mandel

Each program exists twice: a `.tiko` file and the same algorithm, line for line, in C. The C is
the yardstick — both are compiled by the same LLVM, so the gap between them is what the language
costs.

| Program | What it stresses | Target | tiko `-O2` | C, `clang -O2` |
| --- | --- | --- | --- | --- |
| `sieve` | integer loops, array indexing, a 10 MB heap array | Windows | 0.67–0.69 s | 0.67–0.68 s |
| | | Linux | 0.64–0.65 s | 0.65 s |
| `mandel` | floating point in a tight loop | Windows | 0.74 s | 0.74 s |
| | | Linux | 0.75 s | 0.75–0.78 s |

Measured 2026-10-17 with the packaged toolchains at `b360b02f`, on one machine: Windows 11
(windows-x86_64, clang 21.1.0) and Ubuntu 24.04 under WSL2 (linux-x86_64, clang 18.1.3). Three
runs each, back to back; each program times its own work and prints the time. Both outputs agree
on both targets (`664579` and `395558420`).

```bash
tiko -O2 sieve.tiko -o sieve_tiko
clang -O2 sieve.c -o sieve_c
./sieve_tiko && ./sieve_c
```

## Moves (RFC 0018)

`moves.tiko` measures what moving instead of copying is worth, in six workloads: returning a
200,000-string array from a function (20 times), pushing 1,000,000 records built by a function,
300,000 `Map.Put` of a function's result, 1,000,000 records through a 64-slot buffered
channel, and 1,000,000 records pushed from a variable, once copied (`Push( r )`) and once moved
(`Push( move( r ) )`). Each line prints its time and a checksum, which both builds must agree on.

Built at `-O2 -mt` on Windows 11 (windows-x86_64), best of three runs, 2026-11-28. *Before* is
the compiler at master `61a0e6813` over master's std (byref container sinks, every copy made);
*after* is RFC 0018 P1-P4:

| Workload | before | after | |
| --- | ---: | ---: | ---: |
| `return-array` | 1.055 s | 0.568 s | 1.86x |
| `push-records` | 0.271 s | 0.214 s | 1.27x |
| `map-put` | 0.125 s | 0.114 s | 1.10x |
| `channel` | 1.055 s | 1.026 s | 1.03x |

The channel is bound by its lock: a copy of one record is small next to a mutex round trip per
send and per receive.

What the three ways of handing `Array.Push` a value cost, from the same build at `-O2 -mt`,
best of three runs, 2026-12-09 (a `tiko 0.2.0` development build). Each record holds a string of
about 60 bytes; all three build it with the same function:

| Workload | the call | time | |
| --- | --- | ---: | ---: |
| `push-records` | `recs.Push( MakeRec( i ) )`: the temporary is handed over | 0.204 s | 1.00x |
| `push-move` | `recs.Push( move( r ) )`: `r` is moved in and left empty | 0.214 s | 1.05x |
| `push-lvalue` | `recs.Push( r )`: `r` is copied and stays usable | 0.240 s | 1.18x |

The copy is one string allocation and copy per element, about 26 ns here: worth avoiding in a
hot loop, small next to building the record. `push-move` is slower than `push-records` by the
named variable's own construction and destruction, most likely (not traced).

## http10k

`http10k/`: std/http's Server on 1, 2, 4, ... loops (decision record 0022, P6) against a tiko
load client holding 10 000 keep-alive connections; `bash bench/http10k/run.sh` appends its rows
to [`http10k/RESULTS.md`](http10k/RESULTS.md), which also says why throughput stops rising after a few loops.
