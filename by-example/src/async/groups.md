# Task groups

A `TaskGroup` holds the tasks started into it, for as long as the group
lives. It is the way to start a number of tasks that is not known when the
program is written, and to be sure none of them outlives the code that started
them.

```tiko
{{#include ../../examples/async/groups.tiko}}
```

**Output**

```text
{{#include ../../examples/async/groups.out}}
```

- `g.Start( task )` starts a task into the group. It runs from the loop's
  next turn, as with `async.Start`.
- `await g.JoinAll( )` waits until every child is done. A child that was
  cancelled cancels the join.
- `g.Count( )` and `g.Item( i )` give the children in the order they were
  started, and `Item( i ).Result( )` a finished child's value.
- `async.TaskGroup( of T )` holds `async function`s that give a `T`;
  The plain `async.TaskGroup` holds `async sub`s.

The last part is the reason groups exist. `Leave` starts two children and
returns after 20 ms, when only the first is done. A destructor cannot wait,
so **a group that is destroyed cancels the children still running**: "work 50
ends" is printed by `Work`'s `defer` as the group goes, at `end sub`. Nothing
the group started outlives it by accident.

A group can also be walked with `for each await`, which gives each child as
it finishes: see [async streams](streams.md).

### Activities

1. Start ten `Work` tasks in a loop and print the sum of their results.
2. In `Leave`, add `await g.JoinAll( )` before the `print`, and see what
   changes.
