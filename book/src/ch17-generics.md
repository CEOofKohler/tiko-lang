# Generics

A `Stack` of integers and a `Stack` of names are the same code twice. Before generics you had
three ways to avoid writing it twice, and all of them cost something: a macro, which the compiler
checks only after it has been pasted somewhere; a container of `any ptr`, which forgets what it
holds and makes you remember; or copy and paste, which works until the two copies drift.

A generic is the fourth way. You write the code once with a placeholder for the type, and the
compiler produces a real, separately checked version for each type you ask for. The code inside a
generic is ordinary tiko — the same parser, the same type checking, the same errors — and what
comes out is as fast and as strongly typed as the version you would have written by hand.

## A type with a parameter

`of T` after the type's name declares a type parameter, and `T` is then usable anywhere a type
can appear:

```tiko
{{#include ../examples/ch17/box.tiko}}
```

```text
{{#include ../examples/ch17/box.out}}
```

`Box( of int32 )` and `Box( of ustring )` are **two distinct types**, as unrelated as any two
types you wrote by hand. One will not assign to the other and one will not pass where the other is
expected. Nesting is ordinary too: `Box( of Box( of int32 ) )` is a box holding a box.

Each distinct argument list produces one instantiation, and writing `Box( of int32 )` in two
different files produces the same type in both — they link.

## A procedure with a parameter

Procedures take type parameters the same way, and you usually do not have to state them:

```tiko
{{#include ../examples/ch17/minmax.tiko}}
```

```text
{{#include ../examples/ch17/minmax.out}}
```

The first call says nothing about `T`; the compiler infers `int32` from the arguments. The second
states it, `Larger( of float64 )( … )`, which you need when the arguments would infer something
else — here, two literals that would otherwise have been integers.

**Inference reads the arguments, and nothing else.** It cannot work backwards from what you do
with the result, so a generic whose type parameter appears only in the return type must always be
given its argument explicitly.

## Members, and bodies written out of line

A generic type can declare the full range of members — methods, properties, constructors,
operators — and their bodies can live away from the declaration, which is how you keep a long type
readable. The body repeats the `( of T )`:

```tiko
{{#include ../examples/ch17/stack.tiko}}
```

```text
{{#include ../examples/ch17/stack.out}}
```

Two details in that listing are worth naming. `redim preserve this.items( … )` grows the storage,
so `T` must be a type an array can hold — which every type is. And `declaration order does not
matter`: the member bodies come after the type, and a generic may be used before its bodies are
written, because the body is not compiled until something asks for an instantiation.

More than one parameter is the obvious extension:

```tiko
{{#include ../examples/ch17/pair.tiko}}
```

```text
{{#include ../examples/ch17/pair.out}}
```

## Inheritance and virtual methods

An instantiation is an ordinary type, so it can extend another type, and it can override virtual
methods. Dispatch through a base pointer reaches the instantiation's override:

```tiko
{{#include ../examples/ch17/virtual.tiko}}
```

```text
{{#include ../examples/ch17/virtual.out}}
```

This is what makes a generic usable inside an object-oriented design rather than beside one: a
`Holder( of int32 )` is a `Base_`, and code that knows only about `Base_` can hold one.

## A type parameter promises nothing

This is the part of generics that surprises people coming from languages with constraints, and it
shapes how you design with them.

`of T` does not say what `T` can do. It is a blank. The compiler therefore cannot check the body
of a generic when it reads it — it has no idea whether `T` has a `>` operator — and instead checks
the body **once per instantiation**, against the real type. A demand the type cannot meet is an
error at that point:

```tiko
{{#include ../examples/ch17/unconstrained.tiko}}
```

That program does not build:

```text
unconstrained.tiko(9,10): error TKO0720: no operator > compares this type
     |
   9 |     if a > b then return a        '' needs '>' on T
     |          ^
unconstrained.tiko(17,10): note: in instantiation of 'ranked( of opaque_ )'
     |
  17 | dim r as Ranked( of Opaque_ )     '' Opaque_ has no '>'
     |          ^
```

```admonish danger title="Pitfall"
**The error is in the generic's body; the cause is usually the instantiation.** The first line
points at `Ranked`'s `>`, which is correct code. The mistake is line 17, where `Opaque_`, a type
with no `>`, was handed to it. Read only the first line and you start editing a generic that was
never wrong.

The `note: in instantiation of` line underneath names the instantiation and the line that wrote it.
Read to the end of an error before you edit. And comment a generic's demands where a reader will
see them, "`T` needs `>`" above the type, so the next person reaches line 17 first.
```

The upside of the same rule is that a generic costs nothing to declare. `Stack( of T )` works for
every type that can be copied, and you never had to enumerate what those are. When you would
rather say what `T` needs, a constraint does — see
[Saying what T must be](#saying-what-t-must-be) below — and the error moves to line 17.

## Making your own type fit a generic's demands

The standard containers state their demands in their documentation rather than in the language.
`Map( of K, V )` needs two things of a key: that `K = K` compiles, and that the key can hash
itself. You supply both:

```tiko
{{#include ../examples/ch17/hashkey.tiko}}
```

```text
{{#include ../examples/ch17/hashkey.out}}
```

The key **extends `Hashable`** and overrides its `HashOf( )`, because the container's code lives in
the `std/containers` module: a free `HashOf` overload of your own would be invisible to it, and a
module's namespace cannot be re-opened to add one. The built-in types are hashable already, and
`containers.HashOf( x )` is how the override hashes its fields.

```admonish note
`operator =` for a key type is not optional. A hash gets you to the right bucket; equality decides
which entry in that bucket is yours, and a hash that agrees while equality disagrees produces a map
that stores duplicates and finds nothing.
```

## Filling a container from a list

A container starts empty, and filling it used to take one statement per element. A brace list says
the same thing at the declaration, the way it does for an array:

```tiko
{{#include ../examples/ch17/fill.tiko}}
```

```text
{{#include ../examples/ch17/fill.out}}
```

Each element becomes one call, in order, after the container is constructed. `primes` gets four
calls to `Push`, `queue` three to `PushBack`, and `ages` two to `Add`. An element that is itself a
brace list supplies the *arguments* of one call, which is how `{ "Ada", 36 }` becomes
`ages.Add( "Ada", 36 )`. They are ordinary calls, so the ordinary conversions apply: `"Ada"` is a
string literal and arrives as the `ustring` key the map wants.

The demand is the same kind this chapter has been describing: **a shape, not a declaration.** A
brace list fills a type that needs constructing and has a member called `Add`, `PushBack` or
`Push`, looked for in that order. Nothing says "I am a collection". `Bag( of T )` takes part
because it has an `Add`, and because its dynamic array is a field that needs constructing.

A type that needs constructing but has none of the three methods is refused:

```tiko
{{#include ../examples/ch17/fillnone.tiko}}
```

```
fillnone.tiko(13,20): error TKO0843: 'c' cannot take an initializer list: its type has no Add, PushBack or Push method
     |
  13 | dim c as Counter = { 1, 2 }         '' refused
     |                    ^
```

## Saying what T must be

A **constraint** after a type parameter states what the type argument must be, and an argument that
is not is refused **at the call**, before the body is looked at. Seven are built in, and each is a
fact about the type itself rather than an interface it signs up to:

| Constraint | Holds for |
|---|---|
| `Integral` | the integer types, `integer` and the pointer-sized ones included |
| `Floating` | `float32`, `float64` |
| `Arithmetic` | either of those |
| `Equatable` | scalars, pointers, enums, strings, `boolean`, procedure pointers — or a UDT with an `operator =` |
| `Ordered` | scalars and strings — or a UDT with an `operator <` |
| `Plain` | copied bit for bit: no strings, and no constructor, destructor or `let` anywhere inside |
| `Defaultable` | built from nothing: `dim as T x` compiles — no constructor needs an argument |

```tiko
function Smaller( of T as Ordered )( byref a as T, byref b as T ) as T
    if a < b then return a
    return b
end function

type Pt
    as int32 x, y
end type

dim as Pt p1, p2
print Smaller( p1, p2 ).x
```

```text
error TKO1384: type argument 'pt' is not Ordered, which 'smaller( of t )' requires: it has no 'operator <'
note: Ordered is required here
```

The message names the call and the constraint, and nothing from inside `Smaller`. An interface is a
constraint too — `of T as IShape` — and several are written in braces, `of T as { Ordered, Plain }`.
`std/containers` puts `Ordered` on its comparer-less `Sort`, `IsSorted`, `LowerBound` and the rest,
and `Equatable` on `Dedup`.

## Choosing by type: when

A constraint refuses a type. **`when`** branches on it: the conditions are answered while
compiling, once per instantiation, and only the branch that holds is compiled. The others are never
resolved, so a branch may use what only some types have:

```tiko
function Describe( of T )( byref v as T ) as ustring
    when typeof( T ) = typeof( ustring )
        return "text " & v
    elsewhen T is Integral
        return "integer of " & str( sizeof( T ) ) & " bytes"
    elsewhen T is Ordered
        return "something ordered"
    else
        static_fail "Describe has nothing to say about this type"
    end when
end function
```

A condition is a `typeof` comparison, `T is` a constraint, an interface or a base type, a `sizeof`,
an integer constant, or those joined by `andalso`, `orelse` and `not`. Anything only known while
the program runs is refused (`TKO1382`): `when` is not an `if`. **`static_fail "message"`** is an
error with your message (`TKO1383`), reported only when the branch holding it is the one chosen,
with a note naming the instantiation. Outside a generic `when` works over constants —
`when sizeof( integer ) = 8` — and the dead branch is still never compiled. A constant computed by
a call counts (`const Workers = Cores( )`, then `when Workers > 4`), as does a call written in the
condition itself; [Chapter 16](ch16-namespaces-preprocessor.md#procedures-that-run-while-compiling)
explains when a call can be computed.

```admonish tip title="A member body is compiled for every T"
Every method of a generic type is compiled for each instantiation, called or not. A `when` lets a
method use `<` only where `T` has one — `Array( of T ).Sort( )` does exactly this — so
`Array( of Opaque_ )` still builds. Do not put `static_fail` in such a method's `else`: it would
fire for every `Array( of Opaque_ )`, sorted or not. `Array.Sort` raises a run-time error there
instead, and the free `Sort( a )`, constrained by `Ordered`, is the one that refuses at compile time.
```

## Overloading generics

Generic procedures overload like any others: by the number of arguments, by the number of type
parameters, by the shape of their parameters and by their constraints. The call takes the
candidate whose arguments convert most cheaply; on a tie an ordinary procedure beats a generic, and
the more specialised generic — `T ptr` over `T` — beats the less:

```tiko
function Show( of T )( byref x as T ) as ustring : return "T" : end function
function Show( of T )( byval x as T ptr ) as ustring : return "T ptr" : end function
function Show( byval x as int32 ) as ustring : return "int32" : end function
function Sum( of T as Integral )( byval a as T ) as ustring : return "integral" : end function
function Sum( of T as Floating )( byval a as T ) as ustring : return "floating" : end function

dim as int32 a = 1
dim as int64 l = 5
print Show( a ), Show( @a ), Show( l ), Sum( l ), Sum( 1.5 )
```

```text
int32          T ptr         T             integral      floating
```

So `std/containers` has one `Sort` for an `Array` and a `LinkedList`, with or without a comparer;
`SortBy`, `SortList` and the other old names remain for code that uses them. Two generics that
differ only in their parameters' names are still the same procedure declared twice (`TKO0600`), and
a call that two candidates fit equally well is refused as ambiguous (`TKO1385`) rather than decided
by declaration order.

```admonish note title="FreeBASIC"
fbc-modern refuses a second generic procedure of the same name in any form (its error 4,
"Duplicated definition"). tiko accepts the overloads above; a program that compiles under fbc has
no generic overloads, so nothing it does changes meaning.
```

## Instantiation has a depth limit

A generic that instantiates itself, directly or through another generic, would otherwise recurse
until memory ran out. The compiler stops at 64 levels:

```tiko
{{#include ../examples/ch17/toodeep.tiko}}
```

```text
toodeep.tiko(6,26): error TKO0829: generic instantiation of 'wrap' is too deep
(the limit is 64; -maxinstdepth raises it)
```

Almost always this means a mistake — a type whose definition mentions itself without a pointer or
an indirection to stop the recursion. When the depth is genuinely needed, `-maxinstdepth` raises
the ceiling.

## What it costs

Each distinct argument list produces its own code, so `Array( of int32 )` and `Array( of ustring )`
are two separate compiled copies. That is the deal generics make: you pay in binary size for code
that runs with no indirection, no boxing and no run-time type checks. A handful of instantiations
is nothing; a generic instantiated over forty types in a large program is worth noticing.

Compared with the alternatives, a generic is checked where an `any ptr` container is not, and it
produces real diagnostics where a macro produces diagnostics about the expansion.

## Summary

- `type Box( of T )` and `function Larger( of T )( … )` declare type parameters; each distinct
  argument list is a separate, fully checked type or procedure.
- Type arguments are inferred from a call's arguments, and stated explicitly when they are not —
  inference never works backwards from the return type.
- Members may be defined out of line, repeating the `( of T )`. Declaration order does not matter.
- An instantiation is an ordinary type: it can extend a base and override virtual methods.
- **A type parameter promises nothing.** The body is checked per instantiation; the error lands
  in the body, and a `note: in instantiation of` names the instantiation that caused it.
- A container states its demands in its docs: `Map`'s key needs `=`, and a `HashOf( )` override
  from extending `containers.Hashable`.
- **A brace list fills a container**: one `Add`, `PushBack` or `Push` per element, after
  construction, and `{ k, v }` supplies one call's arguments. Any type that needs constructing and
  has one of those methods takes part.
- **A constraint** — `of T as Ordered`, `of T as IShape` — refuses a type at the call
  (`TKO1384`), and `std/containers` uses them.
- **`when`** compiles one branch per instantiation, chosen by `typeof`, `is`, `sizeof` or a
  constant; `static_fail` is an error of your own in the branch chosen.
- Generic procedures overload by arity, type-parameter count, parameter shape and constraint;
  cheapest conversion wins, then ordinary over generic, then the more specialised.
- Instantiation stops at 64 levels deep; `-maxinstdepth` raises it.

## Exercises

1. Write `Queue( of T )` — first in, first out — with `Enqueue`, `Dequeue` and a `Count` property,
   and use it with two different element types. {solution="ex17-01"}
2. Write `Swap_( of T )( byref a as T, byref b as T )`. Then try calling it with an `int32` and a
   `float64` in the same call, and read the error: what does it tell you about how inference
   decides `T`? {solution="ex17-02"}
3. Make a `Version_` type with `major` and `minor` fields usable as a `Map` key, so that two
   separately built values of the same version find the same entry. {solution="ex17-03"}
4. Take the `Ranked( of T )` listing above and make it compile by giving `Opaque_` the operator it
   needs. Which line did you have to change — the generic, or the type you put in it?
