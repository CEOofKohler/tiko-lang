# Channels from tasks

A [channel](../concurrency/channels.md)'s `Receive` and `Send` block the
thread, which would stop every task on the loop. A task uses their async
forms instead, and the other end can be a goroutine or another task.

```tiko
{{#include ../../examples/async/channels.tiko}}
```

**Output**

```text
{{#include ../../examples/async/channels.out}}
```

- `await ch.ReceiveAsync( v )` waits for a value as the task, not the thread.
  It gives `true` with the value in `v`, or `false` once the channel is closed
  and empty, which makes it a loop condition, as `Receive` is.
- `await ch.SendAsync( v )` sends. Sending on a closed channel is an error, as
  with `Send`.
- [`select channel`](../concurrency/select.md) inside an async procedure waits
  as the task too, and its cases may `await`. `case timeout ms` is a timer on
  the loop: the first `select` gives up after 10 ms, before `Speaker` sends,
  and the second waits until the word arrives.

The program needs `-mt` and `#import "std/tasks"`, as goroutines and channels
always do.

A task cancelled while it waits in any of these ends at once, and leaves the
channel's queue. [Async streams](streams.md) show another way to read a
channel from a task: `for each await`, until it is closed.

### Activities

1. Send the squares from a task with `SendAsync` instead of a goroutine.
2. Make `Speaker` send three words, and receive them in a loop of `select`s.
