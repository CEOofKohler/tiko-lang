[Home](Home) › [Async and Await](Category-Async-Await) › **TaskGroup0**

# TaskGroup0

Holds async sub tasks started together and joined explicitly, as TaskGroup does.

## Syntax

```freebasic
dim as async.TaskGroup0 g
g.Start( S( args ) )
await g.JoinAll( )
```

## Notes

- [TaskGroup](Modern-Async-TaskGroup) for children with no value: `Start`, `JoinAll`, `Count`, `Item` (an `async.Task0`) and `GetAsyncIterator`.
- Destroyed with children not yet done, it cancels them.

## Examples

```freebasic
#import "std/async"

async sub Download( byval file as ustring, byval ms as int32 )
    await async.Delay( ms )
    print "got "; file
end sub

async sub Main( )
    dim as async.TaskGroup0 g
    g.Start( Download( "a.txt", 30 ) )
    g.Start( Download( "b.txt", 10 ) )
    await g.JoinAll( )
    print g.Count( ); " files"
    for each await t in g                '' every child is settled by now
        print t.IsDone( ); " ";
    next
    print
end sub

async.RunSub( Main( ) )
```

Output:

```
got b.txt
got a.txt
 2 files
true true 
```

## See Also

- [TaskGroup](Modern-Async-TaskGroup)
- [Task0](Modern-Async-Task0)
- [StartSub](Modern-Async-StartSub)

---

**Library:** `std/async`  
**Category:** [Async and Await](Category-Async-Await)
