[Home](Home) › [All Categories](Categories) › **Async and Await**

# Async and Await

```freebasic
#import "std/async"

async function Fetch( byval id as int32, byval ms as int32 ) as ustring
    await async.Delay( ms )                  ' suspends; the thread runs other tasks
    return "item " & id
end function

async function Main( ) as int32
    var ( a, b ) = await async.WhenAll( Fetch( 1, 30 ), Fetch( 2, 10 ) )
    print a, b                               ' item 1        item 2
    return 0
end function

async.Run( Main( ) )
```

An **async procedure** is a function that can stop at an `await` and carry on later, on the same thread, while other tasks run. Thousands of them cost one small heap frame each: no thread, no stack. They are for waiting -- timers, I/O, user interface events -- and cooperative work on one thread. For parallel CPU work, use [goroutines](Category-Goroutines-and-Channels).

Start with the [tutorial](Modern-Async-Await-Tutorial).

## Async procedures

```freebasic
async function Name( byval p as T, ... ) as R
async sub Name( byval p as T, ... )
declare async function Name( ... ) as R      ' in a TYPE too: an async method
```

- A **call runs nothing**. It returns a cold `async.Task( of R )` -- `async.Task0` for an `async sub` -- holding copies of the arguments.
- Inside the body, `return` gives an `R`, as in any function.
- **Every parameter is `byval`** (TKO1399). The task may outlive the call, so it must own what it reads. A string or a UDT is copied into the task.
- `async` is a keyword only directly before `sub` or `function`. Everywhere else `async` and `await` stay ordinary names, so existing code keeps compiling.
- A constructor, destructor, operator or property cannot be async (TKO1391), nor can a function returning `byref`.
- `#import "std/async"` is required in the file (TKO1392).

## await

```freebasic
dim as int32 n = await Count( )              ' a Task: runs it, gives its value
await async.Delay( 100 )                     ' an awaitable: a timer
dim as int32 v = await Parse( s )?           ' ( await Parse( s ) )? -- the '?' applies after
```

`await` is a keyword only inside an async body. It takes the tightest operand there is: a call and its postfix chain, but not a `?` in it.

Awaiting a **cold** task runs it right there, inline, until it first suspends. A task already **started** is waited for.

`await` cannot be used inside a `defer` (TKO1395), because cleanup cannot suspend. It cannot be used inside `select channel` either (TKO1397), which would block the loop's thread.

## Starting and running

| Call | What it does |
| --- | --- |
| `async.Run( t )` | runs a loop on this thread until `t` is done; gives its value |
| `async.Start( t )` / `async.StartSub( t )` | schedules `t` on the current loop and gives it back; it runs from the loop's next turn |
| `async.Delay( ms )` | a timer |
| `async.Yield( )` | one turn of the loop: every task already ready runs first |

A started task keeps running when its last handle goes. A cold task whose last handle goes is destroyed, and nothing in it ever runs. When `Run`'s task is done, any task it started that is still pending is **cancelled**: its destructors and `defer`s run, since nothing will ever resume it.

## Cancellation is destruction

```freebasic
dim as async.Task( of int32 ) t = async.Start( Slow( ) )
...
t.Cancel( )                                  ' destroyed at the await it is stopped at
```

There are no exceptions to unwind a task. Cancelling one **destroys it at its suspension point**: the destructors and `defer`s live there run, in the same order an early `return` from that point would run them. Code between two awaits is never interrupted.

`await` on a cancelled task cancels the awaiting task too, since there is no value to go on with. To carry on instead, await its **outcome**:

```freebasic
dim as Optional( of int32 ) o = await async.Outcome( t )   ' None when t was cancelled
```

`async.IsCancelled( )` is true inside a task that has been asked to stop while it runs. It is for long stretches with no await.

## Combining tasks

| Call | Gives |
| --- | --- |
| `async.WhenAll( a, b )`, `( a, b, c )` | a tuple of every value. All are started together; one cancelled cancels the WhenAll. |
| `async.WhenAny( a, b )`, `( a, b, c )` | `( index, value )` of the first to finish. The others keep running. |
| `async.WithTimeout( ms, t )` | an `Optional`: `t`'s value, or None if it took longer, and then `t` has been cancelled |

```freebasic
var ( i, v ) = await async.WhenAny( Fetch( 1, 40 ), Fetch( 2, 5 ) )   ' 1, "item 2"
```

## TaskGroup

```freebasic
dim as async.TaskGroup( of int32 ) g        ' TaskGroup0 for async subs
g.Start( Work( 1 ) )
g.Start( Work( 2 ) )
await g.JoinAll( )
print g.Item( 0 ).Result( ), g.Item( 1 ).Result( )
```

A group is structured concurrency: children are started into it and joined explicitly. A group destroyed with children not yet done **cancels** them, because a destructor cannot wait.

## Lambdas

```freebasic
var f = async function[ byval k ]( byval n as int32 ) as int32
    await async.Yield( )
    return k + n
end function
print await f( 1 )
```

An async lambda's captures are **copied into each task** it makes. A `byref` capture is refused (TKO1400), because the task can outlive the variable.

## Async methods borrow their object

An async method's task keeps `this`, a pointer to the object. Awaiting it in the same statement is always safe. **Storing** the task is allowed and warned about (TKO1401): the object must outlive it.

## Errors

`err` belongs to the task that set it. It reads 0 after a task resumes, whatever another task left in it. `on error` and `resume` are refused in an async procedure (TKO1396), because a handler is thread state that a suspension would hand to the next task. Use [`?`](Category-Error-Propagation) and `Result` instead.

## Writing an awaitable

Anything with this shape can be awaited:

```freebasic
type MyAwaiter
    declare function GetAwaiter( ) as MyAwaiter              ' or another type W
    declare function IsReady( ) as boolean                   ' true: no suspension
    declare function Suspend( byref k as async.Resumer ) as boolean   ' false: go on at once
    declare function Result( ) as T                          ' a sub for no value
end type
```

`Suspend` keeps `k` and calls `k.Resume( )` once, later, to put the task back on its loop. A second `Resume` is runtime error 1, and so is resuming a task that has finished.

## Limits

- One loop thread per process: `async.Run` is not re-entered from two threads.
- No async I/O yet; `Delay` and `Yield` are the built-in awaitables.
- No async generators (`for each await`). A plain [generator](Category-Iterators#generators) -- `generator function` and `yield` -- is the same coroutine driven by `for each`.
- A task is not resumed on another thread; there are no bridges to goroutines yet.

## See Also

- [Async and Await Tutorial](Modern-Async-Await-Tutorial)
- [Goroutines and Channels](Category-Goroutines-and-Channels)
- [Defer](Category-Defer)
- [Error Propagation](Category-Error-Propagation)
- [Lambdas](Category-Lambdas)
- [Generators](Category-Iterators#generators)
