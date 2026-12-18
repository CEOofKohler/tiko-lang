# Async streams

A [generator](../iterators/generators.md) yields values to a `for each` loop.
An **async generator** can also `await` between them, and a
**`for each await`** loop walks it, awaiting each element.

```tiko
{{#include ../../examples/async/streams.tiko}}
```

**Output**

```text
{{#include ../../examples/async/streams.out}}
```

`async generator function Ticks( ... ) as int32` declares an async generator
of `int32`s. Calling it gives an `async.AsyncStream( of int32 )` and runs
nothing; **the body runs only when the walk asks for the next element**, as
far as its next `yield`. A stream nobody walks never starts.

`for each await t in Ticks( 3, 5 )` declares `t` and, on each turn, awaits
the next element. While the generator waits in `Delay`, the walker waits with
it and the loop runs other tasks. When the body ends, so does the walk, and
the generator's `defer` runs.

**Leaving the walk early** destroys the generator where it stands: `exit
for`, a `return`, or the walking task being cancelled. Its destructors and
`defer`s run, so "ticks cleaned up" is printed after `tick 2`, and the other
98 ticks are never made.

`for each await` walks more than generators:

- **A `tasks.Channel`** gives each value until the channel is closed and
  empty. Here a goroutine sends three colours, and the walk ends when it
  closes the channel. That needs `-mt` and `#import "std/tasks"`.
- **A `TaskGroup`** gives each child task **as it finishes**, not in the order
  started: 10 ms, then 80, then 150. A cancelled child is given too, so in a
  group where that can happen, read each one with `async.Outcome( w )` rather
  than `Result( )`.
- **[`aio.ReadLines`](readlines.md)** gives a socket's text a line at a time.
- **Any type of your own** that has a `GetAsyncIterator( )`, whose result
  has `MoveNextAsync( )`, awaitable and giving a boolean, and `Value( )`.

A few rules: `for each await` is allowed only inside an async procedure
(`TKO1410`), it takes one name, by value, and a stream is walked once. An
async lambda can be a generator too: `async generator function[ captures ](
... ) as T`.

### Activities

1. Write an async generator that yields the lines of a `ustring` one at a
   time, with a `Delay( 1 )` between them.
2. Give the group a fourth task and predict where its result appears.
