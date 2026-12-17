# Generators

[Making a type iterable](protocol.md) takes an iterator type with its state
in fields, and `MoveNext( )` working out where the walk had got to. A
**generator** writes the same thing as straight-line code: a function whose
`yield` hands one element to the loop, stops there, and carries on from the
same place when the loop asks for the next.

```tiko
{{#include ../../examples/iterators/generators.tiko}}
```

**Output**

```text
{{#include ../../examples/iterators/generators.out}}
```

`generator function Countdown( byval n as int32 ) as int32` declares a
generator of `int32`s: the `as` type is the element type. A call returns a
`containers.Generator( of int32 )`, which `for each` walks like any other
iterable. The file needs `#import "std/containers"`, or a generator is
refused with `TKO1402`.

- **A call runs nothing.** The body starts when the walk does, and runs only
  as far as the walk asks. "made, nothing ran yet" is printed before "open
  notes.txt", though `Lines` was called first.
- **An endless generator is fine.** `Squares` never ends on its own; the loop
  stops asking after 49, and no further square is computed.
- **Leaving early runs the cleanup.** `exit for` destroys the body where it
  is stopped: every `defer` it has passed and every live local's destructor
  run, as a `return` from that `yield` would. "close notes.txt" is printed
  though the third line was never made.
- **A generator is walked once.** Copies of a `Generator` share one body;
  call the function again for a fresh walk.

The body ends at `end function` or a bare `return`. It has no value to
return: `return x` is refused with `TKO1404`. Its parameters are `byval`,
because the generator may outlive the call that made it.

A method, a generic and a lambda can each be a generator. It is the same kind
of coroutine as an [async function](../async/index.md): one heap frame for
the body, no thread. An `async generator function` both awaits and yields:
see [async streams](../async/streams.md).

### Activities

1. Write a generator that yields the Fibonacci numbers, and print those below
   1000.
2. Put a `defer` in `Countdown` and check when it runs for a full walk.
