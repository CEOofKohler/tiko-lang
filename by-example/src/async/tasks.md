# Tasks

An `async function` or `async sub` is written like any other procedure, with
`async` in front. The difference is what a call does: it **runs nothing**. It
returns a task, which runs when something awaits it.

```tiko
{{#include ../../examples/async/tasks.tiko}}
```

**Output**

```text
{{#include ../../examples/async/tasks.out}}
```

`Twice( 21 )` made an `async.Task( of int32 )` holding a copy of `21`, and
printed nothing: "task made, nothing ran" comes first. `await t` ran it, here
and now, until it reached `await async.Delay( 10 )` and stopped. While a task
is stopped, its loop is free to run others; here there are none, so the loop
waits for the timer and then carries on with `Twice`, and `await t` gives its
value.

- Inside the body, `return n * 2` returns an `int32`, as in any function.
  Only the caller sees a `Task( of int32 )`.
- An `async sub` makes the plain `async.Task`. Awaiting it gives no value.
- `await` takes a call directly, as in `await Twice( 5 )`. It binds tighter
  than anything around it: `await F( ) + 1` adds 1 to the result.
- `async.Run( Main( ) )` runs the loop until `Main` is done and gives its
  value; `async.RunSub` does the same for an `async sub`.

The program stores `await Twice( 5 )` in a variable before printing it. A
`print` writes each of its items as it reaches them, so
`print "again"; await Twice( 5 )` would write `again` before `Twice` ran and
printed its own lines.

`await` is a keyword only inside an async body, and `async` only directly
before `sub` or `function`, so code that already uses either word as a name
keeps compiling.

**Every parameter of an async procedure is `byval`.** The task may outlive the
call that made it, so it has to own what it reads:

```tiko
{{#include ../../examples/async/asyncbyref.tiko}}
```

```text
asyncbyref.tiko(3,17): error TKO1399: parameter 'total' of an async procedure must be 'byval': the task may outlive what a reference points to
```

A `ustring` or record argument is copied into the task. To change something
of the caller's, return it, or pass a pointer to something you know outlives
the task.

### Activities

1. Await `t` a second time and see what it gives.
2. Make `Greet` an `async function` that returns the greeting, and print it
   from `Main`.
