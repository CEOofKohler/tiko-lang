# Choosing by type: when

A constraint refuses a type. **`when`** branches on one. Its conditions are
answered while compiling, once for each type the generic is used with, and
only the branch that holds is compiled. The other branches are never checked,
so a branch may use what only some types have.

```tiko
{{#include ../../examples/generics/when.tiko}}
```

**Output**

```text
{{#include ../../examples/generics/when.out}}
```

`Describe( of ustring )` contains only the first `return`; `Describe( of
int16 )` only the second. `len( v )` would not compile for an `int16`, and
`cint( v )` would not for a `ustring`; neither has to.

A condition can be:

| Condition | Holds when |
|---|---|
| `typeof( T ) = typeof( X )` | `T` is exactly `X` (`<>` for the opposite) |
| `T is Integral` | `T` meets a constraint |
| `T is IShape`, `T is Animal` | `T` implements an interface, or derives from a type |
| `sizeof( T ) = 8` | a size compares as stated |
| an integer constant | it is not zero |

They join with `andalso`, `orelse` and `not`. A value only known while the
program runs is refused (`TKO1382`): `when` is not an `if`.

**`static_fail "message"`** is an error of your own, reported only when its
branch is the one chosen:

```tiko
{{#include ../../examples/generics/whenfail.tiko}}
```

```text
whenfail.tiko(5,9): error TKO1383: Describe has nothing to say about this type
     |
   5 |         static_fail "Describe has nothing to say about this type"
     |         ^
whenfail.tiko(10,15): note: in instantiation of 'describe( of boolean )'
     |
  10 | print Describe( done )
     |               ^
```

Outside a generic, `when` works over constants, including
[computed ones](../custom-types/computed.md): `when sizeof( integer ) = 8`
compiles one branch on a 64-bit target and drops the other.

### Activities

1. Add an `elsewhen typeof( T ) = typeof( boolean )` branch to `Describe` so
   that `whenfail.tiko` compiles.
2. Change `Describe( pi )` to `Describe( cast( float32, pi ) )`. Which branch
   runs, and what does `sizeof( T )` give inside it?
