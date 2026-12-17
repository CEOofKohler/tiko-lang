# Combining tasks

Three calls in std/async take tasks and give a task, for the common ways of
waiting on more than one thing.

```tiko
{{#include ../../examples/async/combining.tiko}}
```

**Output**

```text
{{#include ../../examples/async/combining.out}}
```

| Call | Gives |
|---|---|
| `async.WhenAll( a, b )`, `( a, b, c )` | a tuple of every value, once all are done |
| `async.WhenAny( a, b )`, `( a, b, c )` | `( index, value )` of the first to finish |
| `async.WithTimeout( ms, t )` | an `Optional`: `t`'s value, or None if it took longer |

- **`WhenAll`** starts every task together, so the 50 ms and 10 ms fetches
  take 50 ms in all, not 60. The values come back in the order the tasks were
  passed, whatever order they finished in, and the tasks may give different
  types: the second `WhenAll` gives `( int32, ustring, int32 )`. If one of the
  tasks is cancelled, the `WhenAll` is cancelled too.
- **`WhenAny`** gives the position of the first task to finish, counting from
  0, and its value. The tasks must give the same type. The others **keep
  running**; keep their handles if you want to cancel them.
- **`WithTimeout`** gives the task's value if it finishes in time. If it does
  not, the task is cancelled and the result is None. The program reads it as
  any [`Optional`](../errors/optional.md), with `HasValue( )` and `Value( )`,
  which needs `#import "std/outcome"`.

Each of these is itself an async function, so its result is awaited like any
other task, and can be passed to another `WhenAll`.

### Activities

1. Give `WithTimeout` 600 ms for item 7 and see the value arrive.
2. Use the three-task `WhenAny` with delays of 30, 20 and 10 ms.
