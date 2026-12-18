# Many loops

An event loop runs on one thread. For work that has to spread over several
cores, such as a server with many busy connections, `async.RunLoops` runs
several loops, one per thread.

```tiko
{{#include ../../examples/async/loops.tiko}}
```

**Output**

```text
{{#include ../../examples/async/loops.out}}
```

`async.RunLoops( 4, @Worker )` starts four loops: this thread is loop 0, and
each of the others gets a thread of its own. `Worker( index )` is each loop's
first task. `RunLoops` returns when every loop has ended, with the first
non-zero result, or 0. A count of 0 means one loop per hardware thread
(`async.LoopCount( )`). It needs `-mt`.

**Nothing is shared between loops by default.** A task stays on the loop that
first ran it, so tasks on one loop still never race. Tasks on two loops can,
so what they share needs care:

- `total` is an [atomic](../concurrency/atomics.md), added to by all four
  loops;
- `ready` is an atomic too: loop 0 waits until each other loop has published
  its `EventLoop` pointer;
- `greeted( i )` is a plain `int32`, because only loop `i`'s thread ever
  touches it.

`async.Post( loop, @Fn, arg )` runs `Fn( arg )` on that loop's thread, at its
next turn, from any thread. It is how work moves from one loop to another:
here loop 0 posts `Hello` to the other three, and each of them finds its
greeting on its own thread. The loop posted to must still be running.

A socket belongs to the loop that first uses it. `http.Server` with `Loops`
above 1 does all of this for HTTP, spreading its connections over that many
loops.

### Activities

1. Run eight loops and check the total.
2. Have each worker post a greeting back to loop 0, and count them there.
