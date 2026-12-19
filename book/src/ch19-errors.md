# Errors: Optional, Result and Runtime Checks

Every program meets things that go wrong: a file that is not there, a line that does not parse, a
divisor that turns out to be zero. The question is never whether failure happens but where the
program finds out about it, and whether the code that finds out is the code that can do something
about it.

tiko gives you two kinds of answer. **Values that say they might have failed** — `Optional` and
`Result` from the standard library — put the possibility of failure into a function's type, so the
caller cannot use the answer without first deciding what to do when there is none. **Runtime
errors** — the `error` statement, `on error goto`, and the checks `-exx` adds — stop the normal
flow and jump to a handler. The first kind is for failures a caller is expected to handle. The
second is for the ones it is not.

This chapter covers both, then the checks the compiler can add for you and the assertions you can
add yourself.

## A value that means "nothing"

The oldest way to report failure is a value that cannot otherwise happen:

```tiko
{{#include ../examples/ch19/sentinel.tiko}}
```

```text
{{#include ../examples/ch19/sentinel.out}}
```

````admonish danger title="Pitfall"
**A sentinel is only safe while it cannot be a real answer.** `Coldest` returns −1 to mean "there
were no readings", and −1 is also a perfectly good temperature. Both calls print −1; one means
"nothing", the other means "minus one degree", and the caller has no way to tell them apart.

It compiles, it runs, and it is wrong exactly when the data reaches the sentinel — the case a test
is least likely to cover. The fix is not a cleverer sentinel (−9999 is a legal reading somewhere);
it is a return type that has room for "no answer" beside every possible answer.
````

## Optional

`Optional( of T )` is a `T` that might not be there. It lives in the standard library's `outcome`
module:

```tiko
{{#include ../examples/ch19/optional.tiko}}
```

```text
{{#include ../examples/ch19/optional.out}}
```

| Member or procedure | Does |
|---|---|
| `outcome.Some( v )` | an `Optional` holding `v` |
| `outcome.None( of T )( )` | an `Optional` holding nothing |
| `o.HasValue( )` | whether there is a value |
| `o.Value( )` | the value — **a runtime error if there is none** |
| `o.ValueOr( d )` | the value, or `d` if there is none; never raises |

`FindIndex` can now say "15 is at index 2" and "99 is not here" without inventing an index that
means nothing. The caller has to ask: there is no way to get an `int32` out of the result without
choosing between `HasValue`, `Value` and `ValueOr`.

A few details matter in practice:

- **A new `Optional` is empty.** `dim nothing as outcome.Optional( of ustring )` holds no value,
  and there is no separate "uninitialised" state to get wrong.
- **`Some` infers `T` from its argument, and a literal is an `integer`.** `outcome.Some( 42 )` is
  an `Optional( of integer )`, which does not convert to an `Optional( of int32 )`. Write
  `outcome.Some( of int32 )( 42 )` when the type has to be exact. `None` has no argument to infer
  from, so its type is always written.
- **`Value( )` on an empty `Optional` is a bug at the call site**, not a recoverable condition: it
  raises runtime error 1, "illegal function call". Ask `HasValue` first, or use `ValueOr`. The
  section on runtime errors shows the error being caught.

## Result

`Optional` says *that* there is no answer. Often the caller also needs to know *why*, and that is
`Result( of T, E )`: a `T` on success, or an `E` that explains the failure.

```tiko
{{#include ../examples/ch19/result.tiko}}
```

```text
{{#include ../examples/ch19/result.out}}
```

| Member or procedure | Does |
|---|---|
| `outcome.Ok( of T, E )( v )` | a success holding `v` |
| `outcome.Fail( of T, E )( f )` | a failure holding `f` |
| `r.IsOk( )` | whether it succeeded |
| `r.Value( )` | the value — a runtime error if it failed |
| `r.Failure( )` | the reason — a runtime error if it succeeded |
| `r.ValueOr( d )` | the value, or `d` on failure |

`Ok` and `Fail` each mention only one of `T` and `E` in their parameters, so the compiler cannot
work out the other: **both type arguments are always written**. That is why the result type is
usually named once with a `type … as`, here `DigitResult`, and the long spelling appears only
where a value is built.

**A new `Result` is a failure.** `dim blank as DigitResult` reports `IsOk( )` false, and its
`Failure( )` is a default-constructed `E`. That is the safe default — code that forgets to set a
`Result` cannot accidentally claim success — and it has a consequence for your own error types:
`E` needs a constructor that takes no arguments, because every `Result` builds one.

### Passing a failure on

A function that calls another fallible function usually wants to stop at the first failure and
pass it up, adding what it knows:

```tiko
{{#include ../examples/ch19/checkeddivide.tiko}}
```

```text
{{#include ../examples/ch19/checkeddivide.out}}
```

`Average` asks `IsOk( )`, and on failure builds its own failure that wraps the reason it was
given. On success it returns `Divide`'s result unchanged, because it is already the right type.
Each layer either handles a failure or passes it on, and either way it says so in its code.

### An error type of your own

A `ustring` is enough to tell a person what went wrong. A program that wants to *react* to the
failure — retry, skip the line, ask again — needs something it can branch on. The standard
library's `fs.FsError` is the model: a code, the operation and path involved, and a message. A
configuration parser built the same way:

```tiko
{{#include ../examples/ch19/parseconfig.tiko}}
```

```text
{{#include ../examples/ch19/parseconfig.out}}
```

`ConfigError` carries a `ConfigCode` for programs and a `Message( )` for people, and it has the
constructor with no arguments that `Result` needs. `ParseLine` fails in three distinct ways, and
`ParseConfig` stops at the first failing line and passes its error up unchanged. The caller sees
exactly which line failed and why, and nothing below it had to print anything.

The standard library's own errors work the same way. Reading a file that is not there:

```tiko
{{#include ../examples/ch19/fserror.tiko}}
```

```text
{{#include ../examples/ch19/fserror.out}}
```

`ReadAllText` returns a `Result` whose failure is an `fs.FsError`. `Code( )` is what the program
branches on — `fs.FS_NOT_FOUND` here, the same on Windows, Linux and macOS — and the text is for the
person reading the output.

### Passing a failure on with `?`

`Average` above spends four lines on a failure it does not handle. When a function only passes a
failure up, the postfix `?` says so in one character:

```tiko
#import "std/outcome"
using outcome

type Quotient as Result( of float64, ustring )

function Divide( byval a as float64, byval b as float64 ) as Quotient
    if b = 0 then return Fail( "division by zero" )
    return Ok( a / b )
end function

'' The average of a total over a count: Divide's failure, if any, is Average's.
function Average( byval total as float64, byval n as int32 ) as Quotient
    dim as float64 q = Divide( total, n )?
    return Ok( q )
end function

print Average( 10, 4 ).ValueOr( 0 )
var bad = Average( 10, 0 )
if bad.IsOk( ) = false then print "failed: "; bad.Failure( )
```

```text
 2.5
failed: division by zero
```

`x?` is the value inside `x` when there is one. When there is not, the function returns at once:
a `Result`'s failure is returned as `Average`'s own, and an `Optional` with no value returns
`None`. It is an ordinary `return`, so every `defer` and destructor on the way out runs. The value
types may differ — `Divide` and `Average` could return `Result( of int32, ... )` and
`Result( of float64, ... )` — but the failure must travel as it is: the same failure type, one
the function's failure type has a constructor for, or one with an `operator cast` to it. A
constructor is asked first, as it is for `dim as E2 x = e`. Where the caller needs more than the
failure says, as `"no average: "` did, test it and build your own, as before.

| The compiler refuses | |
|---|---|
| `TKO1330` | `?` on anything but an `Optional` or a `Result` |
| `TKO1331` | `?` in a `sub`, a constructor, module-level code, or a function that returns something else |
| `TKO1332` | an `Optional`'s `?` in a function returning a `Result`, or the reverse |
| `TKO1333` | a failure type the function's failure type cannot be built from, by a constructor or a cast |

At the start of a statement `?` is still `print`.

### One failure type for many

A function that reads a file and then parses it can fail in `std/fs` or in `std/json`, and each
module has its own error type. Every error type in `std` implements the interface
**`outcome.IError`** — `Domain( )`, `Code( )`, `OsCode( )` and `Message( )` — and
**`outcome.AnyError`** has a constructor that takes any `IError`, so `?` carries both failures
into one type:

```tiko
#import "std/outcome"
#import "std/fs"
#import "std/json"
using outcome

'' Reads a JSON file: fs's failure, or json's, comes back as one AnyError.
function LoadConfig( byref path as const ustring ) as Result( of json.JsonValue, AnyError )
    dim as ustring text = fs.ReadAllText( path )?
    dim as json.JsonValue doc = json.Parse( text )?
    return Ok( of json.JsonValue, AnyError )( doc )
end function

var r = LoadConfig( "missing.json" )
if r.IsOk( ) = false then
    dim as AnyError e = r.Failure( )
    print e.Domain( ); ": "; e.Message( )
end if
```

```text
fs: no such file or directory
```

`Domain( )` is the module's name and `Code( )` is that module's own error code as an `int32`, so
the two together say what went wrong. An `AnyError` is a copy of the four answers, not a
reference to the original error, which is gone once the `Result` that held it is: it can be
stored and returned like any value, and the original type cannot be recovered from it. Your own
error type joins in by implementing `IError` (Chapter 14), and a sum type can too, with an
`implements` line in its body.

### A result nobody checks

A `Result` that is thrown away is a failure nobody hears about. The compiler says so:

```tiko
#import "std/outcome"
using outcome

function Save( byref path as ustring ) as Result( of boolean, ustring )
    if len( path ) = 0 then return Fail( "no file name" )
    return Ok( true )
end function

Save( "notes.txt" )
discard Save( "backup.txt" )
if Save( "" ).IsOk( ) = false then print "not saved"
```

```text
must.tiko(9,1): warning TKO1151: the 'result( of boolean, ustring )' that 'save( )' returns is discarded: check it, propagate it with '?', or write 'discard save( ... )'
not saved
```

A call whose `Result` or `Optional` is used as a statement is warning `TKO1151`. Check it, pass it
on with `?`, or write `discard` in front of the call to say the loss is intended — the second call
above, which says nothing. A type of your own can ask for the same treatment: `type ParseError
mustuse` makes every function returning a `ParseError` warn when its result is dropped. The
warning is switched off with `-Wno-TKO1151`, and is an error in a strict file (below).

## Statements that return an error code

Some of the runtime's oldest statements have a **function form** that returns an error number
instead of raising a runtime error. `open` and `close` are the ones you will meet most:

```tiko
{{#include ../examples/ch19/iocodes.tiko}}
```

```text
{{#include ../examples/ch19/iocodes.out}}
```

0 means success. Any other value is a runtime error number: 2 is "file not found", and closing a
file number that is no longer open is 1, "illegal function call".

Written as a statement — `open "notes.txt" for input as #f` — the same failure is **silent**
unless the program was compiled with `-e`, and then it stops the program with runtime error 2. A
missing file that nothing reports is the worst outcome of the three, which is the reason to use
the function form whenever a missing file is an expected event rather than a bug.

## Runtime errors

A **runtime error** is a numbered failure that stops the normal flow of the program. The runtime
raises them itself — a file that cannot be opened, an `Optional` with no value — and your code can
raise one with `error n`. If nothing handles it, the program prints the error and ends with that
number as its exit code. To handle one, install a handler with `on error goto`:

```tiko
{{#include ../examples/ch19/runtimeerrors.tiko}}
```

```text
{{#include ../examples/ch19/runtimeerrors.out}}
```

`on local error goto failed` installs a handler for the rest of `Report`. When `Ratio` raises
error 11, control jumps to `failed:`, where four functions describe what happened:

| Function | Gives |
|---|---|
| `err` | the error number |
| `erl` | the line it happened on |
| `erfn( )` | the procedure it happened in, as a `zstring ptr` |
| `ermn( )` | the module (source file) it happened in, as a `zstring ptr` |

`erfn` and `ermn` need the error-location information `-exx` compiles in; without it `erfn( )`
is empty. And **read `err` before doing anything else.** The next call into the runtime may clear
it: `print "error"; err` printed 0 in testing, because printing the text came first. Copying it to
a variable on the handler's first line is the reliable form.

An empty `Optional` raises in exactly this way:

```tiko
{{#include ../examples/ch19/emptyvalue.tiko}}
```

```text
{{#include ../examples/ch19/emptyvalue.out}}
```

### What the jump skips

````admonish danger title="Pitfall"
**When an error jumps out of a procedure, that procedure's destructors and `defer`s do not run.**

```tiko
{{#include ../examples/ch19/escape.tiko}}
```

```text
{{#include ../examples/ch19/escape.out}}
```

`Transfer` opens a `Connection` and schedules a `defer`. The error leaves `Transfer` for the
handler at module level, and neither runs: the connection is never closed, and nothing reports
it. A handler *inside* the procedure is different — `Report` above returns normally from its own
handler, and its locals are cleaned up as usual. The danger is the error that crosses a procedure
boundary on its way to a handler further out. Keep handlers next to the resources they protect,
or report failures with a `Result`, which unwinds like any other return.
````

A program that does want its cleanups on the error path can ask for them. Compiled with
`-fcleanup-on-error`, a procedure that has destructible locals or `defer`s runs them, newest first,
before the error reaches its handler — or before the program aborts when there is none:

```text
open db
transfer done
close db
handled error 5
```

That is a `Transfer` that opens a `Connection`, schedules `print "transfer done"` and raises error
5, under a handler at module level; without the option the middle two lines are missing. Each
procedure that has something to clean up pays about 5 ns a call for it, so it is not on for every
compile: FreeBASIC's rule, and fbc's own tests, expect the error path to skip them, and a plain
`tiko file.tiko` keeps that. `tiko build`'s `debug` and `asan` profiles turn it on, `release`
leaves it off, and `cleanup = false` in a `[profile]` table turns it off (Chapter 33). A strict
file (below) turns it on for its own procedures.

```admonish tip title="Coming from FreeBASIC"
tiko has no `resume`. In a handler you can inspect the error, clean up and leave; you cannot jump
back into the code that failed. `resume` is refused as `TKO0409: 'RESUME' is not available in the
fb dialect`. A loop around a `Result` does what a `resume` would have, and says so where it
happens.
```

## Runtime checking

Some mistakes can only be caught while the program runs: an array index out of range, a null
pointer followed. The compiler adds checks for them when asked, and three options control how
many:

| Option | Adds |
|---|---|
| `-e` | error checking: runtime errors report and end the program, and handlers work |
| `-ex` | the same, plus the support `resume` would need in FreeBASIC |
| `-exx` | the same, plus array bounds, null pointers and the error's location |

Chapters 8 and 11 showed what `-exx` catches. A program can ask how it was compiled through
`__FB_ERR__`, a bit mask:

```tiko
{{#include ../examples/ch19/errflags.tiko}}
```

```text
{{#include ../examples/ch19/errflags.out}}
```

The values are 0 with no option, 513 with `-e`, 515 with `-ex` and 1823 with `-exx`. Bit 1 is
error checking, 8 array bounds and 16 null pointers; the rest are documented with the
compiler's options.

Each check also has an option of its own, for a build that wants one check and not the rest:
`-earray` (8), `-enullptr` (16), `-elocation`, `-eassert`, `-edebug`, `-edebuginfo`, `-eunwind` and
`-earraydims`, each setting only its own bit. `-g` sets 32, 64 and 128 — assertions, debug
information and `__FB_DEBUG__` — so `__FB_ERR__` is 224 with `-g` alone and 2047 with `-g -exx`.

**Checks cost speed.** `-exx` adds a comparison to every array access and a test to every pointer
dereference. Use it while developing and testing, and decide deliberately whether a release
build keeps it.

### Overflow and stack traces

Two more checks are tiko's own, outside `-exx` and `__FB_ERR__`, so a program built with `-exx`
behaves exactly as under FreeBASIC.

**`-eoverflow`** stops the program with runtime error 20, *integer overflow*, where signed integer
arithmetic would wrap. FreeBASIC computes `int32 + int32` as `integer`, so the sum itself never
overflows; storing it back into the `int32` does, and that store is what is checked — an
assignment, an initialiser, `+=` and its kin, an argument, a `return`. Unsigned arithmetic and the
explicit conversions (`clng`, `cast`) keep wrapping, because a hash or a checksum wraps on purpose, and
so does the toolchain's own code — `std`'s `AddWrapping` is `a + b` by design:

```text
dim as int32 n = 2147483647
n += 1                      '' -eoverflow: runtime error 20 here
```

**`-etrace`** prints, under the message of an error no handler takes, the procedure calls that led
to it, most recent first, each at the line it had reached:

```text
Aborting due to runtime error 6 (out of bounds array access) at line 5 of demo.tiko::INNER(), 
'ARR' accessed with invalid index = 5, must be between 0 and 3

Stack trace (most recent call first):
  INNER() at line 5 of demo.tiko
  OUTER() at line 9 of demo.tiko
  (module level) at line 12 of demo.tiko
```

`tiko build`, `tiko run` and `tiko test` add both under their default `debug` profile (Chapter 33).

## Strict files

The rules so far are FreeBASIC's, and they let a lot through: `dim as int32 half = total / 2`
rounds a `float64` without a word, `dim as boolean any_ = total` turns a count into a flag, and an
array index is only checked when someone remembered `-exx`. A file that wants stricter rules says
so on a line of its own:

```tiko
#strict

enum Level
    Low, High
end enum

dim as int32 total = 7
dim as int32 half = total / 2
dim as boolean any_ = total
dim as Level lv = 1
print half, any_, lv
```

```text
w1.tiko(8,14): error TKO1340: in a #strict file 'float64' does not convert to 'int32' silently: round it with cint( ) or truncate it with fix( )
w1.tiko(9,16): error TKO1341: in a #strict file 'int32' does not convert to boolean silently: compare it, as in '<> 0', or write cbool( )
w1.tiko(10,14): error TKO1342: in a #strict file 'integer' does not convert to the enum 'level' silently: write cast( level, ... )
```

Written out — `total \ 2`, `total <> 0`, `cast( Level, 1 )` — the same program prints ` 3  true  1`.
A comparison counts as a truth value, although FreeBASIC types `x > 3` as an integer, and widening
is never refused. In a strict file:

| | |
|---|---|
| `TKO1340`–`TKO1342` | a float into an integer, a number into a boolean, a number or another enum into an enum |
| `TKO1343` | a method that overrides a virtual one must say `override` |
| `TKO1344` | `spawn` of a procedure with a pointer parameter |
| `TKO1151`, `TKO1311` | a dropped `Result`, a delegate keeping a `byref` capture: errors, and `-Wno` does not silence them |
| runtime | the file's procedures check array bounds, null pointers and signed overflow (errors 6, 7 and 20), and clean up on a runtime error, in every build |

`#strict` covers the file it is written in, and not the files that file includes, so a header
written for FreeBASIC stays one, and strict and FreeBASIC code mix in one program. fbc does not
know the directive: in a file both compilers build, write it inside `#ifdef __TIKO_COMPILER__`.

A project does not need the line in every file. `strict = true` in the `[lang]` table of its
`tiko.toml` (Chapter 15) makes the whole package strict, and `#strict off` at the top of a file
keeps that one out. Start every new project with it: strict rules cost least while there is no
code to change.

## Assertions

An **assertion** states something that must be true, and stops the program if it is not. tiko has
two kinds.

`#assert` is checked by the compiler, against constants:

```tiko
{{#include ../examples/ch19/staticassert.tiko}}
```

```
staticassert.tiko(4,1): error TKO0604: #assert condition failed
     |
   4 | #assert SLOTS <= 8               '' refused
     | ^
```

It costs nothing at run time and catches a configuration mistake before the program exists.

`assert` is checked while the program runs, and **only in a build with `-g`**. Without `-g` it
compiles to nothing at all, so it can stay in code that ships:

```tiko
{{#include ../examples/ch19/assertfail.tiko}}
```

```text
{{#include ../examples/ch19/assertfail.out}}
```

The failure names the file, the line, the procedure and the condition as written, and the program
exits with status 1. `assertwarn` does the same and carries on.

An assertion is for a mistake in the program — a caller passing 0 where the documentation says
"never 0". A condition the program should expect, like a missing file, is a `Result`.

## What it costs

- **An `Optional( of T )` is a tag and room for one `T`**, built only while it holds one, so `T`
  needs no default constructor. A `Result( of T, E )` is a tag and room for the larger of `T` and
  `E`. For small types this is nothing; for a large one, return it through a parameter or a pointer
  instead.
- **Checking a `Result` is a branch** at every call. That is the point: the cost is paid where
  the decision is made.
- **`on error goto` costs nothing until an error happens**, and then skips destructors on its way
  out of a procedure, which is a cost of a different kind.
- **`-exx` slows every array access and pointer dereference.** `assert` costs nothing without
  `-g`, and a comparison with it.
- **`?` costs what the `IsOk( )` test it replaces costs.** `-fcleanup-on-error`, and so a strict
  file, adds about 5 ns to each call of a procedure that has something to clean up.

## Summary

- A sentinel return value is ambiguous whenever it can also be a real answer.
- `Optional( of T )` holds a value or nothing: `HasValue`, `Value` (raises when empty), `ValueOr`.
  `Some( v )` and `None` build one, `None` taking `T` from where it goes or written as
  `None( of T )( )`; a new one is empty.
- `Result( of T, E )` holds a value or a reason: `IsOk`, `Value`, `Failure`, `ValueOr`. `Ok` and
  `Fail` need both type arguments, so name the type with `type … as`. **A new `Result` is a
  failure**, and `E` needs a default constructor.
- Pass failures up by returning them; give the error a code to branch on, as `fs.FsError` does.
- `x?` passes a failure up in one character; a dropped `Result` is warning `TKO1151` unless the
  call says `discard`.
- Every `std` error implements `outcome.IError`; `?` turns any of them into an `outcome.AnyError`.
- `open( … )` and `close( … )` used as functions return an error number instead of raising.
- `error n` raises a runtime error; `on [local] error goto` handles it; `err`, `erl`, `erfn`,
  `ermn` describe it. Copy `err` first.
- **An error that leaves a procedure for an outer handler skips that procedure's destructors and
  `defer`s.** tiko has no `resume`.
- `-e`, `-ex` and `-exx` add runtime checks; `__FB_ERR__` says which were used.
- `-eoverflow` stops signed integer overflow (runtime error 20); `-etrace` prints the calls that led
  to a runtime error. Neither changes `__FB_ERR__`.
- `-fcleanup-on-error` runs the destructors and `defer`s an error leaves behind; `tiko build`'s
  `debug` and `asan` profiles turn it on.
- `#strict` makes a file's lossy conversions errors and its runtime checks permanent.
- `#assert` checks constants at compile time (`TKO0604`); `assert` checks at run time under `-g`.

## Exercises

1. Write `ToInt( s )` returning an `Optional( of int32 )` that accepts digits with an optional
   leading minus and refuses anything else. Use it to total the valid entries of a list and count
   the refused ones. {solution="ex19-01"}
2. Write `Divide` and `Root`, each returning a `Result( of float64, ustring )`, and a
   `RootOfRatio( a, b )` that stops at the first failure and passes it on. Run it over a success
   and one failure of each kind. {solution="ex19-02"}
3. Give `ConfigError` a `CFG_DUPLICATE` code, and make `ParseConfig` refuse a key that appears
   twice. Which function has to know about the other lines, and why?
4. Move the handler in `escape.tiko` into `Transfer`. What changes in the output, and why?
5. Compile `runtimeerrors.tiko` with `-e` instead of `-exx`. Which part of the handler's output
   changes?
6. Rewrite `Average` in `checkeddivide.tiko` with `?`. What does its caller no longer learn?
7. In a `#strict` file, write `Percent( part, whole ) as int32` returning `part * 100 / whole`.
   Which line does the compiler refuse, which two fixes does it offer, and which one does a
   progress bar want?
