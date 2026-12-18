# Several tasks

`await` runs one task until it is done. To have several going at once, start
them first.

```tiko
{{#include ../../examples/async/several.tiko}}
```

**Output**

```text
{{#include ../../examples/async/several.out}}
```

`async.StartSub( Count( "a", 3 ) )` puts the task on the loop's ready queue
and gives the handle back at once; `async.Start` does the same for an
`async function`. Nothing has run yet when "both started" is printed. The
tasks run from the loop's next turn, which comes when `Main` itself stops, at
`await a`.

`await async.Yield( )` gives the thread to every other task that is ready, and
puts this one at the back of the queue. So `a` and `b` take turns, one line
each. Between two awaits a task is never interrupted, so the turns can only
happen where the code says `await`.

`await async.Delay( ms )` stops a task until a timer fires. The two `Slow`
tasks wait at the same time, so their timers end in deadline order: the 20 ms
one first, though it was started second. Awaiting `late` first does not
change that: `early` finished while `Main` was waiting for `late`, and
`await early` then gives its value at once.

A started task keeps running when its handle goes away. A task that was never
started or awaited is destroyed with its last handle, and nothing in it runs.
`async.Task` is `mustuse`, so a start whose handle you do not need is written
`discard async.Start( ... )`.

### Activities

1. Give `b` five lines instead of three and predict the output.
2. Replace `Yield` in `Count` with `Delay( 1 )` and see whether the turns
   change.
