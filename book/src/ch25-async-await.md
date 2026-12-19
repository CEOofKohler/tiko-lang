# Async and Await

Most of what a program waits for is not work. A server waits for the next request, a client for
the reply, a window for the next click, and while it waits the processor has nothing to do. The
previous chapter's answer was more threads: give each wait a goroutine, and let the pool run them.
That works, and for ten thousand connections it costs ten thousand stacks and a scheduler deciding
which of them runs.

**Async procedures** wait differently. An `async function` can stop at an `await`, hand its thread
back, and carry on later from the same place, on the same thread, when what it waited for is
ready. One thread runs thousands of them, each costing one small heap frame. They never run at the
same time, so tasks on one thread cannot race: the code between two `await`s runs as one piece.

| | Thread | Goroutine | Task |
|---|---|---|---|
| Started by | `threadcreate` | `spawn` | calling an `async` procedure |
| Runs on | its own OS thread | any thread of the pool | its loop's thread, always |
| Waits by | blocking its thread | blocking a pool thread | handing the thread back |
| Costs | a thread and a stack | a queue push; a pool thread while it blocks | one heap frame |
| Shared data | needs a lock | needs a lock or a channel | safe between tasks of one loop |
| Good for | owning a thread | parallel CPU work | waiting: timers, sockets, UI events |

Tasks are not a replacement for goroutines. A task that computes for a second holds its thread
for that second, and every other task on it waits. The rule is short: **compute in goroutines,
wait in tasks** — and this chapter ends with the ways they hand work to each other.

## A first task

```tiko
{{#include ../examples/ch25/first.tiko}}
```

```text
{{#include ../examples/ch25/first.out}}
```

Three things happen here that an ordinary function does not do:

- **A call runs nothing.** `Fetch( 1, 20 )` returns an `async.Task( of ustring )` — a *cold* task
  holding copies of its arguments — and "made the task" is printed before Fetch's first line.
  An `async sub` gives the plain `async.Task`, a task with no value.
- **`await t` runs the task** until it has to wait, and `Main` waits with it. When Fetch reaches
  `await async.Delay( 20 )` both are suspended, and the thread is free; 20 ms later Fetch carries
  on, returns, and `Main` gets its value from the same `await`.
- **`async.Run( Main( ) )` is the loop.** Ordinary code cannot `await` — only an async body can —
  so `Run` starts an **event loop** on this thread, runs the task to the end, and gives back its
  value. A program has a `Run` at the bottom and async functions above it.

`#import "std/async"` is required in any file that declares an async procedure (`TKO1392`).
`async` and `await` are keywords only where they can be: `async` directly before `sub` or
`function`, `await` inside an async body. Everywhere else they are ordinary names, so code that
already used them keeps compiling.

````admonish danger title="Pitfall"
**Every parameter of an async procedure is `byval`.**

```tiko
{{#include ../examples/ch25/byref.tiko}}
```

```text
byref.tiko(4,17): error TKO1399: parameter 'n' of an async procedure must be 'byval': the task may outlive what a reference points to
```

The task is a value that can be stored, started and awaited long after the call that made it has
returned, by which time the variable a reference pointed to may be gone. So the task owns copies
of everything it reads: a `ustring` or a record is copied into the task when it is made. To hand
back a result, return it — or return a `Result`, as below.
````

## Several tasks on one thread

`async.Start( t )` schedules a task on the current loop and gives it back; `async.StartSub` does
the same for the plain `Task`. The task runs from the loop's next turn, whether or not anyone awaits it:

```tiko
{{#include ../examples/ch25/several.tiko}}
```

```text
{{#include ../examples/ch25/several.out}}
```

`Main` starts three tasks and prints before any of them runs: starting is scheduling, not running.
They run once `Main` reaches its first `await` and gives the thread back. `async.Yield( )` is one
turn of the loop — every task that is ready runs before the yielding one carries on — so `a` and
`b` take turns, in the order they were started. `Slow` is waiting on a 100 ms timer the whole
time; the workers finish long before it fires, and `await t` waits for the rest.

The order here is the same on every run, because nothing in it depends on timing: tasks that are
ready run in the order they became ready. Two timers fire in the order of their deadlines. What
is *not* fixed is how long a timer takes beyond its deadline, so a program whose output depends on
which of two close timers fires first is a program that is right on most runs.

A started task keeps running when its last handle is gone. A cold task whose last handle goes is
destroyed without ever running. And when `Run`'s own task is done, any task it started that is
still pending is **cancelled** — which, as the next section shows, is a well-defined thing.

## All of them, or the first

```tiko
{{#include ../examples/ch25/combine.tiko}}
```

```text
{{#include ../examples/ch25/combine.out}}
```

| Call | Gives |
|---|---|
| `async.WhenAll( a, b )`, `( a, b, c )` | a tuple of every value, once all are done. They run together: the time is the longest, not the sum. One cancelled cancels the `WhenAll`. |
| `async.WhenAny( a, b )`, `( a, b, c )` | `( index, value )` of the first to finish, counting from 0. The others keep running. |
| `async.WithTimeout( ms, t )` | an `Optional`: `t`'s value, or none if it took longer — and then `t` has been cancelled. |

The tuple comes apart with `var ( a, b ) = …`, as Chapter 21 showed. `Optional` is std/outcome's,
from Chapter 19; `HasValue( )` asks before `Value( )` reads, or the compiler warns (`TKO1150`).

## Cancellation is destruction

There are no exceptions in tiko to unwind a task with. Cancelling a task **destroys it where it is
stopped**: the destructors of its live locals and the `defer`s it has passed run, in the same order
an early `return` from that `await` would run them.

```tiko
{{#include ../examples/ch25/cancel.tiko}}
```

```text
{{#include ../examples/ch25/cancel.out}}
```

`Slow` never reaches the line after its `await`. The connection is released anyway, by the same
destructor that would release it on any other way out — which is the point of Chapter 23's
resource types: cleanup that does not depend on how the code ends needs no special case for
cancellation. Code between two awaits is never interrupted; a task can only be destroyed where it
is stopped.

`await` on a cancelled task cancels the awaiting task too, since there is no value to carry on
with. **`async.Outcome( t )`** is the way to carry on regardless: it gives an `Optional` that has
no value when `t` was cancelled. Inside a long stretch of work with no `await` in it, a task can
ask `async.IsCancelled( )` and stop early.

## TaskGroup

Starting tasks and keeping their handles is enough for two or three. For a number decided at run
time, an **`async.TaskGroup( of T )`** holds them — the plain `TaskGroup` for `async sub`s:

```tiko
{{#include ../examples/ch25/group.tiko}}
```

```text
{{#include ../examples/ch25/group.out}}
```

`g.Start( t )` starts a child into the group; `await g.JoinAll( )` waits for all of them;
`g.Count( )` and `g.Item( i )` reach them in the order they were started, whatever order they
finished in. A child is an ordinary task, so `g.Item( i ).Cancel( )` stops one early.

A group is **structured concurrency**: children are started into it and joined explicitly, so no
task outlives the code that is responsible for it. A group destroyed while children are still
running cancels them, because a destructor cannot wait.

## Lambdas and methods

An async lambda and an async method are what you would expect, with one rule each:

```tiko
{{#include ../examples/ch25/lambdas.tiko}}
```

```text
{{#include ../examples/ch25/lambdas.out}}
```

- **A lambda's captures are copied into each task it makes**, as a parameter is. Changing `base_`
  after the lambda is made changes nothing for its tasks, and a `byref` capture is refused
  (`TKO1400`), for the same reason as a `byref` parameter.
- **An async method's task keeps `this`** — a pointer to the object, not a copy. Awaiting it in the
  same statement is always safe, because the object is still there when the statement ends.
  *Storing* the task is allowed and warned about (`TKO1401`): the object must then outlive it.

A constructor, destructor, operator or property cannot be async (`TKO1391`), nor can a function
that returns `byref`.

## Errors

`on error` and `resume` are refused in an async procedure (`TKO1396`): a handler is thread state,
and a suspension would hand it to whichever task runs next. Errors travel as Chapter 19's
`Result`, and `?` passes them up:

```tiko
{{#include ../examples/ch25/errors.tiko}}
```

```text
{{#include ../examples/ch25/errors.out}}
```

`( await Lookup( a ) )?` awaits first and then applies `?` — the parentheses say so, though they
are not needed: `await` takes its operand's call and postfix chain but stops before a `?`. A
failure ends `Order` at once with an ordinary `return`, so its destructors and `defer`s run, as
anywhere. `Ok( … )` and `Fail( … )` take their types from `Price`, the declared result, as
they do in an ordinary function.

`err` belongs to the task that set it: after a task resumes it reads 0, whatever another task left
in it while this one waited.

## Sockets with std/aio

`std/aio` has async versions of std/net's sockets — `aio.TcpListener`, `aio.TcpStream`,
`aio.UdpSocket` — that wait on the loop's own **reactor**: IOCP on Windows, epoll on Linux and
Android, kqueue on macOS. One thread serves every connection. This program is an echo server and
its client in one:

```tiko
{{#include ../examples/ch25/echo.tiko}}
```

```text
{{#include ../examples/ch25/echo.out}}
```

`AcceptAll` loops on `await l.Accept( )` and starts a `Serve` task for each connection; `Main`, on
the same thread, connects, writes and reads back. Port 0 asks the system for a free port, which
`LocalAddress( )` reports. Cancelling the server task at the end destroys `AcceptAll` at its
`await`, and the listener closes with it.

**The buffer is moved into the call and handed back in the result.** `c.Read( move( b ) )` gives
the array away; the `aio.BufResult` brings it back holding what was read. While the read is
pending the operating system may be writing into that memory, so nothing else may hold it — and if
the task is cancelled at that `await`, its frame goes at once but the buffer stays with the
operation until the system is done with it. Nothing is ever written into freed memory.

| | |
|---|---|
| `l.Bind( addr )`, `await l.Accept( )` | listen; each accept is an `aio.StreamResult` |
| `await aio.Connect( addr )` | connect to an address |
| `await aio.ConnectHost( host, port )` | look the name up, then try each address (`-mt`) |
| `await s.Read( move( b ) )` | up to `b`'s capacity (64 KiB if it has none); 0 bytes is the end |
| `await s.WriteAll( move( b ) )` | all of `b` |
| `s.Shutdown( )`, `s.LocalAddress( )`, `s.PeerAddress( )`, `s.Close( )` | as std/net's |
| `u.Bind( addr )`, `await u.SendTo( move( b ), addr )`, `await u.ReceiveFrom( move( b ) )` | UDP |

Errors are std/net's `NetError`, inside the `Result`. With `-mt`, `aio.ReadAllText`,
`ReadAllBytes`, `WriteAllText` and `WriteAllBytes` are std/fs's calls of the same names, awaited:
they run on the goroutine pool, and the loop goes on while the disk works.

````admonish danger title="Pitfall"
**A blocking call blocks every task on the loop.** `sleep 100` inside an async function stops the
thread for 100 ms, and every other task on it stops too; so does a file read through std/fs, a
database query or a name lookup. Await the async version where there is one — `async.Delay`,
`aio.ReadAllText`, `aio.ConnectHost` — and hand anything else to the pool, as the next section
shows.
````

## Blocking work and goroutines

With `-mt` and `#import "std/tasks"`, a task works with goroutines and channels without blocking
its loop:

```tiko
{{#include ../examples/ch25/goroutines.tiko}}
```

```text
{{#include ../examples/ch25/goroutines.out}}
```

- **`await spawn F( args )`** runs `F` as a goroutine and waits for its result. The arguments are
  copied in, as `spawn` copies them, and `F` is anything `spawn` accepts: a module-level sub or
  function with no `byref` parameter. A sub gives no value.
- **`async.Offload( of R, A )( @F, arg )`** is the same through a function pointer, for code that
  chooses the function at run time.
- **`await ch.ReceiveAsync( v )`** and **`await ch.SendAsync( v )`** are `Receive` and `Send` for a
  task. The other end may be a goroutine or another task. `ReceiveAsync` gives `false` once the
  channel is closed and empty.
- **`select channel`** in an async procedure waits as the task, not as the thread, and its cases
  may `await`. `case timeout` is a timer on the loop.

A task cancelled at any of these ends at once. A goroutine already running cannot be stopped: it
finishes on the pool and its result is dropped.

## HTTP

std/http has both sides awaited. `http.Server` runs each connection as a task on the loop and calls
its `Handler`, an async function that takes the request by value and returns a `Response`;
`http.AsyncClient` has the ordinary client's settings with `Fetch`, `Post`, `Head` and `Send`
awaited:

```tiko
{{#include ../examples/ch25/http.tiko}}
```

```text
{{#include ../examples/ch25/http.out}}
```

Server and client share one thread, and the three requests share one connection. The server reads
each request whole before the handler runs, refuses what it cannot take (400, 413, 431, 501), and
`Close` stops it, cancelling any handler still running. The client needs `-mt`, because a host name
is looked up on the pool; the server does not. `aio.TlsStream` is TLS over an `aio.TcpStream`, and
an `https` URL makes the client use it.

## Async streams

Chapter 21's generators produce elements as a loop asks for them. An **`async generator
function`** is a generator that may also `await`: calling it gives an `async.AsyncStream( of T )`,
and **`for each await`** walks it, awaiting each element:

```tiko
{{#include ../examples/ch25/stream.tiko}}
```

```text
{{#include ../examples/ch25/stream.out}}
```

- **The body runs only when the walk asks for the next element.** Nothing runs ahead, and a stream
  nobody walks never starts.
- **Leaving the walk early destroys the generator where it stands** — `exit for`, a `return`, or
  the walking task cancelled. Its destructors and `defer`s run, which is why "ticks cleaned up"
  comes straight after the third tick.
- **Other things can be walked.** A `tasks.Channel` gives each value until it is closed and empty;
  a `TaskGroup` gives each child as it finishes — cancelled ones included, so read those with
  `Outcome( )`. Any type with a `GetAsyncIterator( )` whose result has an awaitable
  `MoveNextAsync( )` and a `Value( )` can be walked too (`TKO1413` names the one missing).
- `for each await` belongs in an async procedure (`TKO1410`) and takes one name, by value
  (`TKO1411`, `TKO1412`). A stream is walked once; copies share it.

std/aio and std/http give streams of their own. **`aio.ReadLines( s )`** is a socket's text a line
at a time:

```tiko
{{#include ../examples/ch25/lines.tiko}}
```

```text
{{#include ../examples/ch25/lines.out}}
```

Each element is an `aio.LineResult`: a line without its LF, with a CR before it dropped too,
decoded from UTF-8. The last line is given when the peer closes, whether or not it ended with an
LF. An error ends the walk as its last element, including a line longer than 64 KiB. And
**`AsyncClient.Open`** gives a response's head as soon as it arrives, with `Body( )` a stream of
chunks read as they come — for a download too large to hold, or a reply that never ends.

## Many loops

A loop runs on one thread. **`async.RunLoops( n, @Entry )`** runs `n` of them, one per thread —
this thread is loop 0 — with `Entry( index )` as each loop's first task, and returns when all have
ended. `n` of 0 means one per hardware thread. It needs `-mt`:

```tiko
{{#include ../examples/ch25/loops.tiko}}
```

```text
{{#include ../examples/ch25/loops.out}}
```

Nothing is shared between loops unless you share it. A task stays on the loop that first ran it,
so tasks of one loop still never race; tasks of two loops do, and what they share needs an atomic,
a mutex or a channel, as in Chapter 24. **`async.Post( lp, @Fn, arg )`** runs `Fn( arg )` on loop
`lp`'s thread at its next turn, called from any thread; `async.CurrentLoop( )` is the loop a task
runs on. `http.Server`'s `Loops` setting does all of this for a server.

## UI loops

A window's thread waits in its own message loop, not in `async.Run`. Its loop is **hosted**: the
UI's own pump drives it, a click handler starts a task with `async.Start`, and the code after each
`await` runs on the UI thread again — free to touch the windows, which a goroutine never is.
`async.Win32Open( )` gives a Win32 thread a loop driven by its messages; tkControls has
`tkAsync_Init( )`, the same on every platform; `async.HostOpen` adapts any other toolkit. The
wiki's *Async and Await* page has a complete program for each.

The hazard is the one every UI has: a button clicked twice starts two tasks. Disable the control,
await, and enable it again in a destructor or a `defer`, so that a cancelled task does it too.

## Writing an awaitable

`await` accepts anything with the right shape. The awaited value has `GetAwaiter( )`, and what that
returns has three members:

| Member | Job |
|---|---|
| `IsReady( ) as boolean` | true: the value is there, so do not suspend at all |
| `Suspend( byref k as async.Resumer ) as boolean` | keep `k`, and return true to suspend; false carries on at once |
| `Result( )` | the value `await` gives; a sub for none |

```tiko
{{#include ../examples/ch25/awaitable.tiko}}
```

```text
{{#include ../examples/ch25/awaitable.out}}
```

`Suspend` keeps the `Resumer`, and whoever has it later calls `k.Resume( )` once to put the task
back on its loop. A second `Resume` is runtime error 1, and so is resuming a task that has
finished. To resume from **another thread**, call `k.Hold( )` in `Suspend` first — the loop then
waits for that task even when nothing else is pending — and resume from wherever the event
arrives. The protocol is matched by name at compile time, as `for each`'s is; `TKO1394` says when
something cannot be awaited.

## Threads, goroutines or tasks?

- **Tasks for waiting.** Servers, clients, timers, anything driven by events. Thousands are cheap,
  and tasks of one loop need no locks.
- **Goroutines for computing**, and for any call that blocks: `await spawn` hands it to the pool
  and gives the task the result.
- **An OS thread for something that owns its thread** for its whole life.
- **A UI's thread for the UI**: a hosted loop lets its handlers `await` without freezing it.

## What it costs

- **A task is one heap allocation**: its frame, which holds its locals and arguments. A call to an
  async function costs that allocation; an `await` that does not have to wait costs a test.
- **A suspension costs a queue push**, and resuming costs a call. Thousands of tasks waiting on
  sockets cost their frames and buffers and nothing else — no stacks, no threads.
- **Every parameter and capture is copied** into the frame. For a large record, pass what the task
  needs, or a handle to it.
- **A result is moved, not copied**, by `await F( )`: a string's or an `Array`'s storage goes from
  the task to you. `await t`, of a task in a variable, copies it, because `t` can be read again.
- **Under `-mt`, assigning a string locks that string for the moment it takes.** Tasks on many loops
  that all assign one shared string wait for each other; tasks with strings of their own do not.

## Summary

- `async function` / `async sub` declare tasks; a call gives a cold `async.Task( of T )` or
  the plain `Task`, and runs nothing. Parameters are `byval` (`TKO1399`). `#import "std/async"` (`TKO1392`).
- `await` runs a cold task or waits for a started one; `async.Run` is the loop at the bottom.
  `Start`/`StartSub` schedule, `Delay` waits, `Yield` gives one turn.
- `WhenAll` gives a tuple, `WhenAny` the first with its index, `WithTimeout` an `Optional`.
- Cancelling destroys a task at its `await`: destructors and `defer`s run. `Outcome` survives it;
  `IsCancelled` asks.
- `TaskGroup( of T )` / the plain `TaskGroup`: `Start`, `JoinAll`, `Count`, `Item`; destroyed, it cancels.
- Lambdas copy captures; async methods borrow `this` (`TKO1401` when the task is stored).
- No `on error` (`TKO1396`): `Result` and `?`.
- std/aio: sockets on the loop's reactor, buffers moved in and back; never block the loop.
- `await spawn`, `Offload`, `ReceiveAsync`, `SendAsync` and `select channel` cross to goroutines.
- `http.Server` and `http.AsyncClient`; `async generator function` and `for each await`;
  `aio.ReadLines`, `AsyncClient.Open`.
- `RunLoops` and `Post` for many loops; hosted loops for UIs; `GetAwaiter`, `IsReady`, `Suspend`,
  `Result` for an awaitable of your own.

## Exercises

1. Look up three prices at once with `WhenAll`, each with its own 100 ms limit from
   `WithTimeout`, so that one slow lookup costs only itself. Print the total of those that
   answered. {solution="ex25-01"}
2. Write an endless `async generator function` that yields the Fibonacci numbers, one every 5 ms,
   and stop walking it at the first one above 50. Show that its cleanup runs.
   {solution="ex25-02"}
3. Change `several.tiko` so that `Main` returns without awaiting `a` and `b`. What does `Run` do
   with them, and what is printed?
4. Give `echo.tiko` a second client that connects while the first is still talking. Which line
   of the server makes that work without a thread per client?
5. In `cancel.tiko`, cancel `Slow` *before* it has started, by cancelling straight after
   `async.Start`. Which lines are printed now, and why?
