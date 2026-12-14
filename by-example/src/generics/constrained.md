# Saying what T must be

A **constraint** after a type parameter writes the generic's demand into its
header. `of T as Ordered` says `T` must have `<`, and a type that does not is
refused at the call, before the body is looked at.

```tiko
{{#include ../../examples/generics/constrained.tiko}}
```

**Output**

```text
{{#include ../../examples/generics/constrained.out}}
```

`int32` and `ustring` are `Ordered` already; `Version` becomes `Ordered` by
declaring an `operator <`. Seven constraints are built in, each a fact about
the type itself:

| Constraint | Holds for |
|---|---|
| `Integral` | the integer types |
| `Floating` | `float32`, `float64` |
| `Arithmetic` | either of those |
| `Equatable` | scalars, pointers, enums, strings, `boolean` — or a type with an `operator =` |
| `Ordered` | scalars and strings — or a type with an `operator <` |
| `Plain` | copied bit for bit: no strings, no constructor, destructor or `let` inside |
| `Defaultable` | `dim as T x` compiles: a type that can be built from nothing |

An interface is a constraint too, `of T as IShape`, and several are written in
braces: `of T as { Ordered, Plain }`.

Compare the error with the one on
[What a type parameter asks for](constraints.md), which points into the body:

```tiko
{{#include ../../examples/generics/notordered.tiko}}
```

```text
notordered.tiko(14,16): error TKO1384: type argument 'point' is not Ordered, which 'largest( of t )' requires: it has no 'operator <'
     |
  14 | var p = Largest( corners() )      '' Point has no '<'
     |                ^
notordered.tiko(1,27): note: Ordered is required here
     |
   1 | function Largest( of T as Ordered )( items() as T ) as T
     |                           ^
```

The error is at the call, the line you wrote, and the note shows the header
that asked. `std/containers` puts `Ordered` on `Sort`, `IsSorted` and
`LowerBound`, and `Equatable` on `Dedup`.

### Activities

1. Give `Point` an `operator <` that compares `x`, then `y`, and run
   `notordered.tiko` again.
2. Write `CountOf( of T as Equatable )( items() as T, byval x as T ) as int32`
   and call it with `Version`. What does `Version` need now?
