# Computed Constants

A constant can call your own functions. Where the compiler needs a fixed
value — a `const`, a `dim shared` or `static` initialiser, an enum value, the
size of a `zstring * N`, an array bound, an `#assert` — it **runs the function
while it compiles** and uses the answer.

```tiko
{{#include ../../examples/custom-types/computed.tiko}}
```

**Output**

```text
{{#include ../../examples/custom-types/computed.out}}
```

`BufferSize` is the number 4096 in the program; nothing multiplies when it
runs. `#assert IsPowerOfTwo( BufferSize )` turns a rule into a check: change
`Kib( 4 )` to `Kib( 3 )` and the build stops with
`TKO0604: #assert condition failed`.

`squares` is a lookup table. A shared `type` or fixed array initialised by a
call is computed whole and stored in the executable already filled, so no
code builds it at start-up. The same `MakeSquares` could still be called while
the program runs.

Not everything can run while compiling. Anything whose answer could depend on
the machine — `sin` and the other transcendental functions, printing, reading
files, `str` of a float — is refused, with the reason and the call it was in:

```tiko
{{#include ../../examples/custom-types/notcomputed.tiko}}
```

```text
notcomputed.tiko(5,18): error TKO1386: 'peak' cannot be computed while compiling: 'sin', which is not computed while compiling (in 'wave', line 2)
     |
   5 | const Peak = Wave( 1.5 )
     |                  ^
```

A loop that never ends is refused too, after 10,000,000 steps. A function in
another [module](../modules/index.md) can be called this way only if that
module writes `#ctfe` on the line before it.

### Activities

1. Add `const Cells = Kib( 1 ) \ 64` and declare `dim shared grid( 0 to Cells - 1 ) as uint8`.
   Print `ubound( grid )`.
2. Write a recursive `function Fib( byval n as int32 ) as int64` and declare
   `const F40 = Fib( 40 )`. Read the error, then rewrite `Fib` with a loop.
