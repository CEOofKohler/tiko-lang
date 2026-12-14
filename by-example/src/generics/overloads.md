# Overloading generics

Generic procedures overload like any others: by the number of arguments, by
the number of type parameters, by the shape of their parameters and by their
constraints. An ordinary procedure can share the name too.

```tiko
{{#include ../../examples/generics/overloads.tiko}}
```

**Output**

```text
{{#include ../../examples/generics/overloads.out}}
```

A call takes the candidate whose arguments convert most cheaply. On a tie:

1. an ordinary procedure beats a generic: `Show( n )` is `exactly int32`;
2. the more specialised generic beats the less: `Show( @n )` fits both
   `T` and `T ptr`, and `T ptr` wins.

`Show( big )` is `any T` because `T` takes `int64` exactly, while the `int32`
version would need a conversion. `Kind` has two generics that differ only in
their constraints, and each call fits exactly one.

Two candidates that fit a call equally well are refused as ambiguous
(`TKO1385`), never decided by which was declared first. `std/containers` uses
this for one `Sort`: with or without a comparer, for an `Array` or a
`LinkedList`.

### Activities

1. Add `function Kind( of T )( byval v as T ) as ustring` returning
   `"other"`, and call `Kind( "text" )`. Then call `Kind( big )` again. What
   does the compiler say, and why?
2. Add a second `Show( byval x as int32 )` that returns something else. What
   does the compiler say?
