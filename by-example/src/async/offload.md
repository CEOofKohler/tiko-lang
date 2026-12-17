# Offload and await spawn

A task runs on its loop's thread. A call that **blocks** that thread, such as
a file read, a database driver or a long computation, stops every task on the
loop until it returns. Such a call belongs on the goroutine pool, with the
task waiting for its result.

```tiko
{{#include ../../examples/async/offload.tiko}}
```

**Output**

```text
{{#include ../../examples/async/offload.out}}
```

`async.Offload( of int32, int32 )( @SlowSquare, 12 )` runs `SlowSquare( 12 )`
on the goroutine pool and gives an awaitable for its result. The two type
arguments are the result's type and the argument's. While `SlowSquare` sleeps
for 100 ms on another thread, the loop is free, so `Ticker`'s 10 ms timer
fires and it prints first.

`await spawn Checksum( "tiko" )` does the same for any procedure
[`spawn`](../concurrency/spawn.md) accepts: one declared at module level, with
no `byref` parameter. The arguments are copied in as `spawn` copies them, and
the result is copied out. The file needs `#import "std/tasks"`.

std/aio's `WriteAllText`, `ReadAllText`, `ReadAllBytes` and `WriteAllBytes`
are std/fs's calls of the same names, run through `Offload`, so the loop goes
on while the disk works. Their results and errors are std/fs's.

All of this needs `-mt`, since the call runs on another thread.

A task cancelled while its call runs ends at once. The call itself cannot be
stopped: it finishes on the pool, and its result is dropped.

### Activities

1. Start three `Offload` calls with `async.WhenAll` and check that they take
   about 100 ms together, not 300.
2. Print the error `aio.ReadAllText` gives for the removed file.
