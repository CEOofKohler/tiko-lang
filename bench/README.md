# Benchmarks

Two sets: the ten [Benchmarks Game](https://benchmarksgame-team.pages.debian.net/benchmarksgame/)
programs in tiko, C, Rust, Go, Zig, FreeBASIC (fbc 1.10.1), Nim, Free Pascal (the compiler Lazarus uses) and C# (`game/`), and
two older micro-benchmarks in tiko and C (`sieve`, `mandel`).

## The Benchmarks Game suite

Each program is written to **one algorithm in all nine languages**: idiomatic, single-threaded,
with C as the reference the others follow, data structure for data structure and in the same
arithmetic order. Every output is verified before it is timed, against a Python reference
(`oracle.py`) and byte for byte against C's, so a fast wrong answer cannot appear in a table.

### Windows 11 (windows-x86_64)

| Program | tiko | C | Rust | Go | Zig | fbc | Nim | FPC | C# |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `binary-trees` | 17.65 (1.06) | 16.60 | 17.43 (1.05) | 11.58 (0.70) | 5.99 (0.36) | 17.91 (1.08) | 6.03 (0.36) | 9.80 (0.59) | 5.62 (0.34) |
| `fannkuch-redux` | 24.30 (1.04) | 23.33 | 17.62 (0.76) | 21.87 (0.94) | 24.25 (1.04) | 20.47 (0.88) | 23.61 (1.01) | 22.22 (0.95) | 22.49 (0.96) |
| `fasta` | 2.37 (1.08) | 2.20 | 2.14 (0.97) | 2.32 (1.05) | 2.08 (0.94) | 2.62 (1.18) | 2.46 (1.11) | 2.77 (1.24) | 2.80 (1.26) |
| `k-nucleotide` | 3.87 (1.04) | 3.73 | 3.01 (0.81) | 9.50 (2.55) | 5.51 (1.48) | 6.55 (1.75) | 7.09 (1.90) | 12.24 (3.24) | 6.62 (1.75) |
| `mandelbrot` | 10.75 (1.01) | 10.64 | 11.00 (1.03) | 11.79 (1.11) | 10.98 (1.03) | 11.08 (1.04) | 11.30 (1.06) | 11.90 (1.11) | 11.86 (1.11) |
| `n-body` | 2.06 (0.96) | 2.15 | 1.54 (0.72) | 2.57 (1.20) | 1.46 (0.68) | 2.30 (1.06) | 2.51 (1.16) | 2.36 (1.09) | 4.17 (1.93) |
| `pidigits` | 0.40 (0.99) | 0.40 | 0.40 (0.98) | 0.99 (2.45) | 0.40 (0.99) | 0.40 (1.01) | 0.40 (0.99) | 0.39 (0.99) | 5.27 (13.25) |
| `regex-redux` | 1.63 (1.00) | 1.62 | 0.66 (0.41) | 21.12 (13.01) | 1.59 (0.98) | 1.61 (0.99) | 1.63 (1.00) | 1.66 (1.03) | 2.20 (1.36) |
| `reverse-complement` | 0.46 (1.02) | 0.45 | 0.69 (1.53) | 0.60 (1.32) | 0.44 (0.97) | 0.49 (1.10) | 0.88 (2.00) | 0.53 (1.20) | 0.66 (1.50) |
| `spectral-norm` | 1.18 (1.03) | 1.14 | 1.15 (1.01) | 1.13 (0.98) | 1.17 (1.02) | 1.15 (1.01) | 1.12 (0.98) | 1.16 (1.01) | 1.15 (0.99) |

### Ubuntu 22.04 under WSL2 (linux-x86_64)

| Program | tiko | C | Rust | Go | Zig | fbc | Nim | FPC | C# |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `binary-trees` | 7.68 (0.93) | 8.24 | 6.73 (0.82) | 10.51 (1.28) | 5.28 (0.64) | 7.68 (0.91) | 4.62 (0.55) | 8.12 (0.91) | 5.81 (0.65) |
| `fannkuch-redux` | 23.38 (0.95) | 24.55 | 18.13 (0.74) | 20.63 (0.84) | 25.19 (1.03) | 19.29 (0.79) | 24.36 (0.99) | 20.44 (0.84) | 21.26 (0.87) |
| `fasta` | 2.14 (0.98) | 2.19 | 2.10 (0.96) | 2.26 (1.03) | 2.25 (1.03) | 2.58 (1.19) | 2.16 (1.00) | 3.15 (1.45) | 2.67 (1.23) |
| `k-nucleotide` | 3.56 (1.04) | 3.43 | 2.76 (0.80) | 8.40 (2.45) | 5.20 (1.51) | 6.23 (1.82) | 6.36 (1.85) | 13.86 (4.03) | 6.61 (1.92) |
| `mandelbrot` | 10.37 (1.00) | 10.38 | 10.62 (1.02) | 11.33 (1.09) | 10.66 (1.03) | 10.89 (1.05) | 10.90 (1.05) | 11.36 (1.09) | 11.36 (1.09) |
| `n-body` | 1.97 (0.96) | 2.05 | 1.49 (0.72) | 2.47 (1.20) | 1.35 (0.66) | 2.20 (1.07) | 1.98 (0.96) | 2.20 (1.07) | 3.87 (1.89) |
| `pidigits` | 0.42 (1.02) | 0.41 | 0.41 (1.01) | 0.93 (2.26) | 0.41 (1.01) | 0.41 (1.02) | 0.41 (1.01) | 0.41 (1.00) | 5.14 (12.57) |
| `regex-redux` | 0.81 (0.96) | 0.84 | 0.57 (0.68) | 18.36 (21.83) | 0.80 (0.96) | 0.82 (0.95) | 0.85 (0.98) | 0.90 (1.04) | 1.89 (2.19) |
| `reverse-complement` | 0.38 (1.13) | 0.34 | 0.55 (1.63) | 0.54 (1.60) | 0.36 (1.07) | 0.42 (1.26) | 0.72 (2.16) | 0.55 (1.61) | 0.58 (1.69) |
| `spectral-norm` | 1.09 (1.04) | 1.05 | 1.07 (1.02) | 1.04 (1.00) | 1.05 (1.00) | 1.03 (0.97) | 1.01 (0.96) | 1.03 (0.96) | 1.05 (0.99) |

Fastest of three runs, in seconds; the ratio to C is in brackets, so below 1.00 is faster than
C. Measured 2026-12-19 on one desktop (AMD Ryzen 9 7950X3D, 64 GB), each process pinned to one
CPU (under WSL2 the pin fixes a vCPU, not a core). Do not compare these times with the tables
this page had before: those came from a laptop, and their Windows runs were not pinned, because
`run.py`'s pin failed there without saying so.

The fbc and Nim columns were measured a day later, 2026-12-20, on the same machine and the same
way (`run.py` at `09f72f51c`), and their ratios are to the C time of that run, not the one in the
table: C's times in the two runs differ by 0-4%.

The FPC and C# columns were measured on 2026-12-26, again on the same machine and the same way, and
their ratios are to the C time of that run. C's times there are within 4% of the table's, except
binary-trees on Linux, where C took 8.97 s, 9% longer.

**fbc and Nim: what stands out, not yet investigated.** Nim ties Zig on binary-trees, and like
Zig's its nodes do not come from the C runtime's `malloc`: ORC frees them through Nim's own
allocator. fbc is 12-21% faster than C on fannkuch-redux, compiled by gcc where C goes through
clang. Both are 1.75-1.9x C on k-nucleotide, fbc with C's own table, so that gap is not the
table's design; Nim counts with `CountTable`. Nim's reverse-complement is 2.0-2.2x C. None of
these causes has been traced.

**Free Pascal and C#: what stands out.** Causes not marked as measured are likely, not traced.

- **binary-trees**: both beat C on both systems. C# allocates from a garbage-collected heap and, like
  Go, never frees a node itself. For Free Pascal it is the allocator, measured: `New` and `Dispose` use
  its own heap manager, and the same program built with the `cmem` unit, which puts C's `malloc` in its
  place, is slower than C (best of two runs, 2026-12-26; C from the run above):

  | | Windows | Linux |
  |---|---:|---:|
  | C | 16.59 s | 8.97 s |
  | Free Pascal, its own heap manager | 9.89 s | 8.19 s |
  | Free Pascal, C's `malloc` (`cmem`) | 18.69 s | 10.89 s |

- **k-nucleotide, Free Pascal 3.2-4.0x**: it counts with the standard library's `TDictionary`. Measured:
  looking each key up once (`TryGetMutableValue`) in place of twice took it from 20.9 s to about 12 s
  on Windows. C# uses `Dictionary`, also with one lookup per key.
- **pidigits, C# about 13x**: `BigInteger`, the standard library's, where the others but Go call GMP.
- **regex-redux, C#**: the standard library's `Regex`, compiled. Its strings are UTF-16, so the text
  takes twice the memory.
- **n-body, C# 1.9x**: not investigated.
- **fasta, Free Pascal**: it writes through a buffered stream. Measured: with `WriteLn` it took 9.6 s on
  Windows, against 2.8 s.
- C#'s times include starting the runtime and compiling the program as it runs.

| Language | Compiler | Flags |
| --- | --- | --- |
| tiko | tiko 0.2.3, built from the commit after `7bc0217b5`, which makes `= any` work on dynamic arrays and `Map` look keys up faster | `-O2` |
| C | clang 23.1.5 on Windows, 18.1.8 on Linux -- the clang tiko itself uses | `-O2` |
| Rust | rustc 1.100.0 | `-C opt-level=3` |
| Go | go 1.27.2 | defaults |
| Zig | zig 0.17.0 | `-O ReleaseFast -mcpu baseline` |
| FreeBASIC | fbc 1.10.1, gcc backend: the gcc 9.3.0 it ships with on Windows, the system gcc 11.4.0 on Linux | `-gen gcc -O 2` |
| Nim | nim 2.4.4, its C compiled by the same clang as C | `-d:danger` |
| FPC | Free Pascal 3.2.4, the compiler Lazarus uses; no Lazarus library is involved | `-O3 -Xs -XX` |
| C# | .NET SDK 11.0.101, JIT-compiled | `-c Release` |

fbc's own 64-bit backend (`gas64`) has no optimizer, so the gcc backend is the one
timed. Nim's `-d:danger` turns off its runtime checks, as Zig's `ReleaseFast` does; its memory
manager is the default, ORC. Free Pascal's range and overflow checks are off, its default. C# is an
ordinary framework-dependent build, not Native AOT, and its array bounds checks stay on.

Nothing is built for the native CPU, so every language gets the same baseline x86-64, except C#, whose
JIT compiles for the CPU it runs on. pidigits
uses GMP from C, tiko, Rust, Zig, fbc, Nim and FPC (6.3.0 on Windows, 6.2.1 on Linux), Go's `math/big` and
C#'s `BigInteger`;
regex-redux uses PCRE2 with its JIT from C, tiko, Zig, fbc, Nim and FPC (10.49 on Windows, 10.39 on Linux),
Rust's `regex` crate 1.13.1, Go's `regexp`, and C#'s `Regex`.

### Where tiko stands

tiko and C go through the same clang, so the gap between them is what the language and its
library cost, plus where each program's loops happen to land in memory. On nine of the ten programs
tiko is within 8% of C on both targets, and faster on some. The exception:

- **reverse-complement on Linux, 1.13x** (1.02x on Windows). This one is code layout, not the
  language. Two loops of about 30 and 100 bytes of machine code take nearly all the computing time,
  and on this CPU each runs about 30% slower at an unlucky address. C's two landed well, tiko's
  did not. Moving them, best of 25 runs:

  | | seconds | x C |
  |---|---|---|
  | C | 0.328 | 1.00 |
  | C, both loops at unlucky addresses | 0.375 | 1.14 |
  | tiko | 0.373 | 1.14 |
  | tiko, each byte read once, both loops at lucky addresses | 0.350 | 1.07 |
  | ... and the operands of one store swapped | 0.329 | 1.00 |

  - The loop that reverses is fast only when it starts on a 64-byte boundary, in C and tiko alike.
  - The loop that drops newlines loses the same time to any of three things: crossing a 64-byte
    boundary, reading the byte twice (as the tiko source does), or a store whose pointer is in
    `%rbp`, which takes one more byte to encode.
  - Only the first and third rows are programs as compiled; the others are hand-edited assembly.
    The program is left as it is: any small change moves the loops again. Not examined on Windows,
    nor on another CPU.
  - The program reads and writes through spans. Written with plain arrays it took longer (1.08x C on
    Windows, 1.22x on Linux, best of 15): the compiler reloads an array's data pointer from its
    descriptor after every byte stored, since that store might have changed it. How much of that
    difference is the reload and how much is layout was not separated.
  - Its buffers are declared `= any`, so they are not cleared first.

An earlier version of this page blamed reverse-complement on zero-filled arrays and a
`redim preserve` that copies. Neither holds: a large cleared block comes from the system already
zero, and `redim preserve` is C's `realloc`.

The tiko programs were rewritten on 2026-12-19 to use what the language has gained since they were
first written: spans, array and map results that are moved, `= any`, interpolated strings. Against
the old versions, under the same compiler, most times moved by 3% or less. reverse-complement
gained 7-11%; fannkuch-redux lost 5% on Windows and gained 3% on Linux.

### Why some languages beat C

**binary-trees: the allocator, not the compiler.** The program allocates and frees about 600
million 16-byte nodes, so it measures memory management.

- C, tiko and Rust call the system allocator once per node: the Universal CRT's heap on Windows,
  which is slow per call (about 17 s), and glibc's on Linux, whose per-thread cache is fast (7-8 s).
- Zig's default allocator in a release build is its own (`smp_allocator`): per-size pools, no
  locking. Built against the C runtime, where its default becomes `malloc`, the same Zig program
  takes 19.3 s on Windows and 9.4 s on Linux -- slower than C on both.
- Go never frees a node: allocation is a pointer bump and the garbage collector reclaims whole
  dead trees, cheaply, because nearly all of them die young. The tables hold it to one CPU, which
  it shares with its collector: 10.5-11.6 s on both systems. Not pinned, the collector runs beside the
  program on other cores and Go takes 5.8-5.9 s on both, for more CPU time in total (14 s against
  11 s on Linux).

**n-body: Rust and Zig vectorize.** Their references promise the optimizer that two bodies never
overlap, and LLVM computes the x, y and z updates two doubles at a time: Rust's executable has
180 packed double-precision arithmetic instructions where C's has 31 (Windows). Marking C's two
body pointers `restrict` changes neither that count nor the time with clang 23.1.5. tiko is
where C is, or slightly faster.

**fannkuch-redux: Rust, by a quarter, on both systems.** Not investigated. Here the runs repeat
within 1%, but the program is sensitive to the shape of the code: rewriting tiko's without
changing the algorithm moved it 5% one way on Windows and 3% the other on Linux, and on the laptop
these tables used to come from, with rustc 1.98.0, Rust was 5-8% *slower* than C.

**k-nucleotide: the hash tables.** Rust uses std's `HashMap` (a SwissTable) with a cheap
multiplicative hasher in place of the default SipHash, which resists hash flooding and is slow;
Zig its `AutoHashMap`; C a small open-addressing table of its own; Go its built-in map. tiko's
`Map` is open-addressed too, and like C's it picks a key's slot from the high bits of the key
times 2^64/phi: the k-mer keys are small dense integers, which that spreads over nearly distinct
slots where a random-looking hash collides at the load factor's rate. It was 1.2x C until 2026-12-19, and
none of that was the design: `Map`'s probe loop counted its steps, and `m[ k ]` went through a slot
number on its way to the value. With the loop written out in the indexer it is 1.04x.

**regex-redux: the regex engines.** Rust's `regex` crate (finite automata with literal
prefilters, no backtracking) is fastest. C, tiko and Zig all run PCRE2's JIT, so they tie. Go's
`regexp` guarantees linear time and has no JIT, and is 13-22x slower here.

**pidigits: GMP.** Everything but Go and C# calls the same GMP, whose inner loops are hand-written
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
`BENCH_RUSTC`, `BENCH_CARGO`, `BENCH_GO`, `BENCH_ZIG`, `BENCH_FBC`, `BENCH_NIM`, `BENCH_FPC` and
`BENCH_DOTNET`, then a `bench-tools` directory (`fbc/fbc64.exe` or `fbc/bin/fbc`, `nim/bin/nim`,
`fpc/bin/i386-win32/ppcrossx64.exe` or `fpc/usr/lib/fpc/3.2.4/ppcx64`, `dotnet/dotnet`), then `PATH`. pidigits and regex-redux also need GMP and PCRE2: on Windows a MinGW prefix holding both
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
