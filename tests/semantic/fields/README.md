# Field-iteration probes: RFC 0020's baseline

These probes pin what RFC 0020 ("Compile-time field iteration: a derived visitor, not a loop",
`docs/architecture/decisions/0020-field-iteration.md`, local) builds on, **before any of it
exists**. Each phase can then show what it changed and what it did not. The harness is
`build/derivetrace.sh` (read its header), run over this directory by `build/fieldstrace.sh`.

| File | What it pins | Changes in |
| --- | --- | --- |
| `visitor.tiko` | The **oracle** for `visitfields( x, v )`: the expansion written by hand, in the F12′ protocol. A nested `derive fields` type goes between `Enter` / `Leave`, an `Array( of U )` goes to `VisitList` (its per-element `visitvalue` written out), and anything else goes to `Visit`. The base comes first, then declaration order, with the private field included and the static left out. It covers every F6 shape: the integer, float and boolean kinds, `string`, `ustring`, `zstring * N`, an enum, a pointer, fixed 1-D and 2-D arrays, a dynamic array, a nested UDT and `Array( of Inner )`. An encoder prints each field; a decoder writes each one; a second encode shows where the writes landed. At P2 the decoder's VisitList pushes a DEFAULT element, which is all a generic VisitList can make. | P2 (that one change) |
| `visitor-derived.tiko` | `visitor.tiko`'s twin: the same types marked `derive fields`, `visitfields( o, e )` in place of the hand-written expansion, and the one generic `VisitList( of U )` visiting its elements with `visitvalue`. TWIN-OF visitor: it must print the oracle's latest trace. | never |
| `edges.tiko` | Where a site can stand: `this` in a method, a const value (F5), the paren-less form, inside FOR and IF / ELSE, a generic over two types (F8), `Array( of Array( of int32 ) )` (a VisitList instance whose elements are VisitList again), a namespaced type, and a module's type with a private field (`fieldsmod/`). | never |
| `overloads.bas` | Which ordinary overload each kind of field reaches. A `string` field reaches `byref as const zstring` when both string overloads exist, and a `zstring * N` reaches `byref as const string`. A `byref` takes no widening (a `short` into `byref as const long` is fbc error 58, TKO0698); a `byval` does. Plain FreeBASIC. | **never**, because it is fbc's rule (tiko = fbc) |
| `generics.tiko` | How a generic procedure ranks against ordinary overloads of its name. With ONE generic the declaration order decides, as in fbc 1.20 (RFC 0020 §14), so the free `Emit` prints GENERIC on every line. Two generics of one name, which fbc refuses, are a generic overload set since H1 (`73b9ebbe1`) and are picked by cost, so `G.Visit` prints what its `F12:` labels say. | H1 (the methods); the free half **never**: F12′ keeps fbc's rule |
| `ice.tiko` | A forward-declared generic beside a forward-declared ordinary overload: TKO0993 at P0; fixed on master by `aa0fa43ba`, so at P2 it builds and prints GENERIC twice, by the declaration-order rule. | never, from P2 |
| `contextual.bas` | Every name the record adds, used as an ordinary FreeBASIC name: `visitfields` as a procedure, a field and an enum constant; `fields` as a field, a local and an enum constant; `Visit` as a member. Plain FreeBASIC. | **never** |
| `syntax.tiko` | `derive fields` and `visitfields( v, p )`. Rejected at P0 (TKO1258, TKO0743); builds from P2. | P2 |

`TIKO-ONLY` in a header means the file uses a tiko extension, so it has no `.fbc-trace`.

## Running

```
bash build/fieldstrace.sh                  # windows-x86_64: build + run, diff against the latest .pN-trace
bash build/fieldstrace.sh --linux          # linux-x86_64: cross-compiled, linked and run in WSL
bash build/fieldstrace.sh --record pN      # write .pN-trace (and, for p0, .fbc-trace: set FBC=)
bash build/fieldstrace.sh --linux --record pN   # write .linux.pN-trace only where Linux differs
```

## P0, recorded 2026-11-28 (tiko 0.1.8, bin/tiko.exe of 11:30)

**Which compiler.** `bin/tiko.exe` was built at 11:30, after master's last source commit at the
time, `163eac0a5` (11:26). The oracle fbc was `C:\dev\fbc-modern\src\fbc.exe`, FreeBASIC 1.20.0
(2026-09-19).

- **Windows:** 6 probes recorded. `contextual` and `overloads` print **the same under tiko and
  fbc 1.20**.
- **Linux (WSL):** all 6 print exactly the Windows trace, so there is no `.linux.p0-trace`.
  The Linux lane needed a fresh runtime first. `lib/rt/lib/linux-x86_64` dated from 2026-11-17
  and had no `tko_Hash*`, so every probe that imports `std/containers` failed to link. It was
  rebuilt with `TKORT_TIKO=$PWD/bin/tiko.exe bash lib/rt/build/build.sh Release linux-x86_64`
  (about 2 minutes). On the new runtime `build/derivetrace.sh --linux` is still 17 same.
- **macOS arm64:** not run. The Mac runs at milestones.

## P2, recorded 2026-11-28 (branch feat/fields-p2)

`derive fields`, `visitfields` and `visitvalue` built (symbols/visitfields.tiko). Recorded with the
branch's Debug `bin/tiko.exe` on Windows and in WSL: 8 probes, every Linux trace equal to the
Windows one. `visitor-derived` prints `visitor`'s p2 trace exactly. `contextual`, `overloads` and
`generics` are unchanged from p0. (`generics.p2-trace` was re-recorded on 2026-12-20 for H1's
generic overload sets: three `G.Visit` lines, `int64`, `ustring` and `Array`. Its P2 content is
still `generics.p0-trace`.) `build/derivetrace.sh` is still 17 same on both lanes.
