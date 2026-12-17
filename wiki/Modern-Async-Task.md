[Home](Home) › [Async and Await](Category-Async-Await) › **Task**

# Task

Holds an async function's running or not-yet-started work; await it for the value.

## Syntax

```freebasic
dim as async.Task( of T ) t = F( args )
dim as T v = await t
```

## Notes

- A call to `async function F( ... ) as T` runs nothing: it gives a **cold** `async.Task( of T )` holding copies of the arguments.
- `await t` runs a cold task inline, until it first suspends, and waits for a started one. [Start](Modern-Async-Start) runs it alongside instead.
- A handle: copies share the one task. The last handle to go destroys a task that never started; a started task keeps running without handles.
- One task can be awaited by one task at a time; a second awaiter while the first waits is runtime error 1.
- Members: [Result](Modern-Async-Task-Result), [IsDone](Modern-Async-Task-IsDone), [IsCancelled](Modern-Async-Task-IsCancelled), [Cancel](Modern-Async-Task-Cancel). The task of an `async sub` is a [Task0](Modern-Async-Task0).
- The type is `mustuse`: a call whose task is dropped unused is warned about (TKO1151), since it never runs. Write `discard` to drop one on purpose.

## Examples

```freebasic
#import "std/async"

async function Twice( byval n as int32 ) as int32
    print "running"
    await async.Delay( 10 )
    return n * 2
end function

async sub Main( )
    dim as async.Task( of int32 ) t = Twice( 21 )    '' nothing printed yet
    print "made"
    dim as async.Task( of int32 ) u = t              '' the same task
    print await t
    print u.IsDone( ), u.Result( )
end sub

async.RunSub( Main( ) )
```

Output:

```
made
running
 42
true           42
```

## See Also

- [Task0](Modern-Async-Task0)
- [Start](Modern-Async-Start)
- [Outcome](Modern-Async-Outcome)
- [Async and Await](Category-Async-Await#async-procedures)

---

**Library:** `std/async`  
**Category:** [Async and Await](Category-Async-Await)
