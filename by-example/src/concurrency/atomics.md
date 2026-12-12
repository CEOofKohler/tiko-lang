# Atomics

For a single shared counter or flag, a mutex is more than you need. An
**atomic** operation reads, changes and writes a value in one step that no
other thread can interrupt.

```tiko
{{#include ../../examples/concurrency/atomics.tiko}}
```

**Output**

```text
{{#include ../../examples/concurrency/atomics.out}}
```

`fbatomic.bi` declares `FB.Atomic( of T )`, for `T` an integer of 1 to 8 bytes,
a `boolean` or a pointer. Its common methods:

| Method | Does | Returns |
|---|---|---|
| `FetchAdd( v )` | adds `v` | the value **before** the add |
| `CompareExchange( expected, desired )` | stores `desired` only if the value is `expected` | `true` if it did; if not, `expected` gets the value found |
| `Load( )` / `Store( v )` | reads / writes | the value / nothing |

`Exchange`, `FetchSub`, `FetchAnd`, `FetchOr`, `FetchXor`, `FetchMax` and
`FetchMin` work like `FetchAdd`.

Four runners add 1 a hundred thousand times each, with no lock, and `hits` is
exactly 400000. Then each runner tries to change `winner` from 0 to 1. The
compare-and-swap succeeds for exactly one of them, because only one can find
the 0 still there; the other three see the 1 it stored, and do nothing. Which
runner wins changes from run to run, so the program prints only how many did.

Every method takes a last, optional `MemoryOrder`. The default, `SeqCst`, is
the safe one. `Relaxed` makes the step indivisible and nothing more, which is
all a counter read after `threadwait` needs. `Release` on the store of a flag
and `Acquire` on its load make whatever was written before the store visible
to the thread that sees the flag.

An atomic protects one variable. When an update touches two values that must
stay consistent with each other, use a [mutex](mutex.md).

### Activities

1. Use the value `FetchAdd` returns to give each of the four threads
   a distinct number from 0 to 3, and print the sum of the numbers.
2. Make `hits` a plain `int32`, replace the atomic add with `hits += 1`, and run the program a few times.
