# Cancellation

A task can be stopped from outside: `t.Cancel( )`. There are no exceptions to
unwind it. Cancelling a task **destroys it where it is stopped**, at its
`await`, and runs the cleanup that is live there.

```tiko
{{#include ../../examples/async/cancel.tiko}}
```

**Output**

```text
{{#include ../../examples/async/cancel.out}}
```

`Download` holds a `Conn`, whose destructor prints, and a `defer`. Cancelled
while it waits in `Delay`, it ends exactly as an early `return` from that
`await` would end it: the `defer` runs, then `c`'s destructor, and nothing
after the `await` runs, so "slow.example arrived" never appears. The cleanup
has run by the time `Cancel` returns.

Code between two awaits is never interrupted: a cancel can only land where a
task is stopped. A long stretch of work with no `await` can ask
`async.IsCancelled( )` and return early.

**Awaiting a cancelled task cancels the awaiting task too**, because there is
no value to carry on with. To carry on, await its **outcome** instead:
`async.Outcome( t )` gives an `Optional`, None when `t` was cancelled and its
value when it finished.

**Nothing is left running.** When the task `Run` was given is done, any task
it started that is still pending is cancelled, so the forgotten download's
cleanup runs before `Run` returns and "after Run" is printed.

Cleanup cannot wait: `await` inside a `defer` is refused with `TKO1395`.

Compare [cancelling a goroutine](../concurrency/cancellation.md), which can
only be asked to stop. A task can be stopped at any `await` because it is not
a thread: its live state is the frame, and destroying the frame is cleanup the
compiler already knows how to do.

### Activities

1. Add a second `defer` to `Download` and check the order the cleanup runs in.
2. Await `t` directly instead of its outcome, and see which lines of `Main`
   no longer run.
