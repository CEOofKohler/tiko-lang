[Home](Home) › [Async and Await](Category-Async-Await) › **Task0**

# Task0

Holds an async sub's work, which gives no value; await it to wait for its end.

## Syntax

```freebasic
dim as async.Task0 t = S( args )
await t
```

## Notes

- What a call to an `async sub` gives: a [Task](Modern-Async-Task) with no value, so no `Result` and no [Outcome](Modern-Async-Outcome).
- It has `Cancel( )`, `IsDone( )` and `IsCancelled( )`, as `Task( of T )` has.
- Run it with [RunSub](Modern-Async-RunSub), [StartSub](Modern-Async-StartSub) or `await`; group several in a [TaskGroup0](Modern-Async-TaskGroup0).
- `mustuse`, as `Task` is: a dropped call is warned about (TKO1151).

## Examples

```freebasic
#import "std/async"

async sub Chime( byval n as int32 )
    for i as int32 = 1 to n
        await async.Delay( 10 )
        print "chime"; i
    next
end sub

async sub Main( )
    dim as async.Task0 t = async.StartSub( Chime( 2 ) )
    print t.IsDone( )
    await t
    print t.IsDone( )

    dim as async.Task0 u = async.StartSub( Chime( 100 ) )
    await async.Yield( )                 '' u runs to its first Delay
    u.Cancel( )
    print u.IsCancelled( )
end sub

async.RunSub( Main( ) )
```

Output:

```
false
chime 1
chime 2
true
true
```

## See Also

- [Task](Modern-Async-Task)
- [StartSub](Modern-Async-StartSub)
- [TaskGroup0](Modern-Async-TaskGroup0)

---

**Library:** `std/async`  
**Category:** [Async and Await](Category-Async-Await)
