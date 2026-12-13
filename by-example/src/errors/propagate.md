# Propagating errors

A function that calls another fallible function usually wants to stop at the
first failure and hand it to its own caller, adding what it knows on the way.
With a `Result` that is an early `return`.

```tiko
{{#include ../../examples/errors/propagate.tiko}}
```

**Output**

```text
{{#include ../../examples/errors/propagate.out}}
```

Three levels of calls, each either handling a failure or passing it on:

- `ParsePort` checks one number and fails with the reason.
- `ParseEndpoint` can fail on its own, with no `:`, and calls `ParsePort`.
  When that fails it returns at once, building its own failure from
  `port.Failure( )`. A `Result( of int32, ... )` and a `Result( of Endpoint, ... )`
  are different types, so the failure is re-wrapped rather than returned as it
  is.
- `LoadSetting` adds the setting's name to any failure from below. On success
  `ep` already has the right type and is returned unchanged.

Nothing below the top level prints anything. The loop at the bottom is the one
place that decides what a failure means to the user, and it sees exactly
which setting failed and why.

The cost is one branch per call, paid where the decision is made. Compare a
runtime error from `error n`, which jumps to a handler and, on the way out of
a procedure, skips its cleanup; see [Error numbers and
handlers](handlers.md).

### The same with `?`

`ParseEndpoint` passes `ParsePort`'s failure up unchanged, and four of its
lines say only that. The postfix `?` says it in one character:

```tiko
    dim ep as Endpoint
    ep.host = left( text, colon - 1 )
    ep.port = ParsePort( mid( text, colon + 1 ) )?
    return outcome.Ok( of Endpoint, ustring )( ep )
```

With that change the program prints the same three lines. `x?` is the value
inside `x` when there is one; when there is not, the function returns at once,
with `x`'s failure as its own, or `None` for an `Optional`. It is an ordinary
`return`, so `defer`s and destructors run.

The value types may differ, as `int32` and `Endpoint` do here. The failure
travels as it is: the same failure type, one the function's failure type
has a constructor for, or one with an `operator cast` to it. Every `std` error
implements `outcome.IError`, and `outcome.AnyError` has a constructor taking
any `IError`, so a `Result( of T, AnyError )` takes them all. `LoadSetting`
keeps its four lines, because it adds the
key to the failure, and `?` adds nothing.

| Refused | When |
|---|---|
| `TKO1330` | `?` on anything but an `Optional` or a `Result` |
| `TKO1331` | `?` in a `sub`, a constructor, module-level code, or a function returning something else |
| `TKO1332` | an `Optional`'s `?` in a function returning a `Result`, or the reverse |
| `TKO1333` | a failure the function's failure type cannot be built from, by a constructor or a cast |

### Activities

1. Make `ParseEndpoint` refuse an empty host, and check that `LoadSetting`
   adds its context to the new failure without any change of its own.
2. Change the loop to stop at the first failing setting, as a configuration
   loader that must not run with a half-read file would.
3. Use `?` in `LoadSetting` as well. Which part of the output changes, and
   why?
