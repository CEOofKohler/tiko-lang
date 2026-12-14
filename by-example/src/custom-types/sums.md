# Sum Types

An `enum` whose members carry fields is a **sum type**: a value that is
exactly one of several **variants**, each with fields of its own. A payment is
cash, *or* a card with a number, *or* a transfer to an account, never a record
with every field and a tag saying which ones mean something.

```tiko
{{#include ../../examples/custom-types/sums.tiko}}
```

**Output**

```text
{{#include ../../examples/custom-types/sums.out}}
```

- **Build one** by calling a variant like a function: `Card( "4242",
  "09/28" )`, or `Payment.Card( ... )` qualified. A variant without fields is
  written bare: `Cash`.
- **Take it apart** with [`match`](../flow/match.md). `Card( n, any )` matches
  a card and binds its first field; the fields of other variants cannot be
  reached at all. The `match` has no `else` because the variants are a closed
  set: leave one out and it does not compile (`TKO1250`).
- **Test the variant** with `=`: `a = Card` compares only which variant `a`
  is, whatever its fields hold.

A sum stores only the largest variant's fields, and builds, copies and
destroys only the live one. Each field is built from the value you pass, so a
field's type needs no default constructor: `Account` has none, and `Transfer`
holds one.

The exception is the **first** variant. `dim as Payment c` without a value is
the first variant, built from nothing, so its fields must be buildable from
nothing. Put `Transfer` first and the program does not compile:

```tiko
{{#include ../../examples/custom-types/sumsfirst.tiko}}
```

```text
sumsfirst.tiko(11,15): error TKO0657: the type of 'dest' has no constructor that takes no argument
     |
  11 |     Transfer( dest as Account, reference as ustring )     '' first: the default value
     |               ^
sumsfirst.tiko(11,15): note: a sum's first variant is its default value, so its fields need one; put a variant without them first
```

That is why `Cash`, with no fields, comes first in `Payment`.

## A generic sum

A sum can take a type parameter. Its variants' type arguments then come from
where the value is going, so they are rarely written:

```tiko
{{#include ../../examples/custom-types/sumsgeneric.tiko}}
```

**Output**

```text
{{#include ../../examples/custom-types/sumsgeneric.out}}
```

`return Nothing` in `Lookup` is `Nothing( of ustring )` because the function
returns a `Maybe( of ustring )`; `Just( "ada" )` is a `Just( of ustring )`,
although `"ada"` alone would say `string`. The same holds for a typed `dim`,
the right side of an assignment (`last = Nothing`), and an argument to a
procedure with one version (`Report( 10, Just( "grace" ) )`). For an argument
to an overloaded procedure no single parameter is the target, so write the
type out: `Nothing( of ustring )( )`.

The standard library's [Optional](../errors/optional.md) and
[Result](../errors/result.md) are sums built this way.

### Activities

1. Add a `Voucher( code as ustring )` variant to `Payment` and compile
   without changing `Describe`. Then fix `Describe`.
2. Write `function Halve( byval n as int32 ) as Maybe( of int32 )` that
   returns `Nothing` for an odd `n`, and print the result for 10 and 7.
