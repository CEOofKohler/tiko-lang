# Async lambdas

A [lambda](../procedures/lambda.md) can be async too. Calling it makes a
task, as calling an `async function` does.

```tiko
{{#include ../../examples/async/lambdas.tiko}}
```

**Output**

```text
{{#include ../../examples/async/lambdas.out}}
```

`async function[ byval base_ ]( byval n as int32 ) as int32` is a lambda that
captures `base_` by value. Each task it makes gets **its own copy** of the
captures, taken when the call makes the task. Changing `base_` afterwards
changes nothing the lambda sees, so the first task gives 101 though `base_` is
999 when it runs.

The task can outlive the variable it captured, so a `byref` capture is
refused with `TKO1400`, as a `byref` parameter is refused in any async
procedure.

The tasks a lambda makes are ordinary tasks: they are awaited, started and
combined like any other. `async sub( ... )` makes plain `Task`s.

### Activities

1. Add a second capture, a `ustring` prefix, and return it with the sum.
2. Write `[ byref base_ ]` and read the error.
