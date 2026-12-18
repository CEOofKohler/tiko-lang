# Async and Await

Much of what a program does is wait: for a timer, a socket, a file, a reply.
A thread that waits does nothing else. An **async procedure** waits without
holding its thread: it stops at an `await`, the thread runs other work, and
the procedure carries on from the same place when what it waited for is ready.

```tiko
{{#include ../../examples/async/overview.tiko}}
```

**Output**

```text
{{#include ../../examples/async/overview.out}}
```

`Fetch` is an `async function`. Calling it makes a **task**, and
`async.WhenAll` runs both tasks at once. Each one prints, reaches
`await async.Delay( ms )`, and stops there, so both are waiting at the same
time. The 10 ms fetch comes back first, then the 60 ms one, and `WhenAll`
gives both values in the order the tasks were passed. The whole program ran on
one thread.

`async.Run( Main( ) )` is the **event loop**: it runs `Main` on this thread,
and every task `Main` starts, until `Main` is done, and gives `Main`'s value.
A program that uses async procedures needs one line at its top:

```tiko
#import "std/async"
```

Without it an async procedure is refused with `TKO1392`. Plain tasks need no
`-mt`; the pages on [offloading](offload.md), [channels](channels.md),
[HTTP](http.md) and [many loops](loops.md) say where it is needed.

A task costs one small heap frame: no thread and no stack of its own, so
thousands of them are fine. Code between two awaits is never interrupted by
another task on the same loop, so tasks on one loop need no locks.

Async procedures and [goroutines](../concurrency/index.md) do different jobs:

| For | Use |
|---|---|
| Waiting: timers, sockets, files, many connections at once | async procedures, on an event loop |
| CPU work spread over several cores | goroutines, on a pool of threads |

The two meet: a task can wait for a goroutine, and receive from a channel,
without blocking its loop.

The section covers:

| Page | Shows |
|---|---|
| [Tasks](tasks.md) | `async function`, `await`, `async.Run` |
| [Several tasks](several.md) | `async.Start`, `StartSub`, `Yield`, `Delay` |
| [Combining tasks](combining.md) | `WhenAll`, `WhenAny`, `WithTimeout` |
| [Cancellation](cancellation.md) | destructors and `defer` at the await, `Outcome` |
| [Task groups](groups.md) | `TaskGroup( of T )`, `TaskGroup` |
| [Async lambdas](lambdas.md) | `async function[ ... ]` |
| [Sockets](sockets.md) | std/aio's TCP, an echo server and its client |
| [Offload and await spawn](offload.md) | blocking calls on the pool, std/aio's files |
| [Channels from tasks](channels.md) | `ReceiveAsync`, `SendAsync`, `select channel` |
| [HTTP client and server](http.md) | `http.AsyncClient`, `http.Server` |
| [Async streams](streams.md) | `async generator function`, `for each await` |
| [Reading lines](readlines.md) | `aio.ReadLines` |
| [Many loops](loops.md) | `async.RunLoops`, `async.Post` |

### Activities

1. Add a third fetch of 30 ms with the three-task `WhenAll` and predict the
   order of the lines.
2. Swap the two delays and check that `a` and `b` still come back in the order
   the tasks were passed.
