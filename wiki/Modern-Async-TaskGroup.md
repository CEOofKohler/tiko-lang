[Home](Home) › [Async and Await](Category-Async-Await) › **TaskGroup**

# TaskGroup

Holds child tasks started together and joined explicitly; dropped, it cancels the rest.

## Syntax

```freebasic
dim as async.TaskGroup( of T ) g
g.Start( F( args ) )
await g.JoinAll( )
```

## Notes

- Structured concurrency: children are [started](Modern-Async-TaskGroup-Start) into the group, run alongside the code that owns it, and are [joined](Modern-Async-TaskGroup-JoinAll) explicitly.
- **A group destroyed with children not yet done cancels them**, because a destructor cannot wait. Leaving the scope early, or the owning task being cancelled, so never leaves a child running.
- [Count](Modern-Async-TaskGroup-Count) and [Item](Modern-Async-TaskGroup-Item) read the children in the order started.
- `for each await t in g` gives each child as it settles: see [GetAsyncIterator](Modern-Async-TaskGroup-GetAsyncIterator).
- All children have one result type `T`; for `async sub`s use [TaskGroup0](Modern-Async-TaskGroup0). There is no `Cancel` member: cancel a child through its [Item](Modern-Async-TaskGroup-Item), or let the group go.

## Examples

```freebasic
#import "std/async"

async function Work( byval id as int32, byval ms as int32 ) as int32
    defer print "  work"; id; " ends"
    await async.Delay( ms )
    return id * 10
end function

async sub Main( )
    dim as async.TaskGroup( of int32 ) g
    for i as int32 = 1 to 3
        g.Start( Work( i, 40 - i * 10 ) )
    next
    await g.JoinAll( )
    for i as int32 = 0 to g.Count( ) - 1
        print g.Item( i ).Result( );
    next
    print

    scope
        dim as async.TaskGroup( of int32 ) h
        h.Start( Work( 9, 5000 ) )
        await async.Delay( 10 )
        print "leaving the scope"
    end scope                            '' h goes: work 9 is cancelled
    print "done"
end sub

async.RunSub( Main( ) )
```

Output:

```
  work 3 ends
  work 2 ends
  work 1 ends
 10 20 30
leaving the scope
  work 9 ends
done
```

## See Also

- [TaskGroup0](Modern-Async-TaskGroup0)
- [WhenAll](Modern-Async-WhenAll)
- [Async and Await](Category-Async-Await#taskgroup)

---

**Library:** `std/async`  
**Category:** [Async and Await](Category-Async-Await)
