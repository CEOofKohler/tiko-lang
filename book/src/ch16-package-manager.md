# The Package Manager

Sooner or later a program needs code somebody else has already written. The oldest way to get it is
to copy it: download an archive, unpack it into your project, and add its files. That works on the
first day. A month later nobody knows which version was copied, whether anyone changed it, or what
else it needed. Then a colleague builds the same program against a slightly different copy, and gets
a different result.

A **package manager** replaces the copy with a line in a file. You say which package you need and
from which version. The tool finds it, finds what it needs in turn, checks that the bytes are the
ones that were published, and records the answer so that every later build, on any machine, uses the
same ones.

tiko's package manager is part of `tiko` itself, so there is nothing else to install. It builds on
the packages of Chapter 15: directories of modules with a `tiko.toml` at the root. There, a
dependency was a `path` to a directory on your disk. Here it is a name.

## Finding a package

The **index** is the public list of packages. You can browse it at
[packages.tiko-lang.net](https://packages.tiko-lang.net/), or search it from the command line.
`tiko search` lists the packages that have every word you give in their name, their description or
their keywords:

```text
{{#include ../examples/ch16/start/search.out}}
```

Each line gives the package's full name, its newest version and what it is for. The full name is
`owner/name`, and the owner is a GitHub login, so two people may both publish a `money`.

```admonish note title="The index these listings use"
`acme/ledger` and `acme/money` are not on the public index. They are in a small index of this book's
own, beside its examples, so every session printed here gives the same output whenever it is run. The
commands are the ones you would type for a real package such as `paulsquires/toml`. The end of this
chapter shows how to make an index like it.
```

## Adding one

`shop` is a project with a `tiko.toml` and no dependencies yet. `tiko add` gives it one:

```text
{{#include ../examples/ch16/start/add.out}}
```

`tiko add` did four things. It chose a version, wrote the dependency into `tiko.toml`, fetched the
package, and wrote a file called `tiko.lock`, which has a section of its own below. It edits only the
line it needs: your comments, blank lines and order stay as they were. `tiko remove ledger` takes the
line out again.

The name on the left is the one your code imports. `ledger/ledger` is the module `ledger` of the
dependency called `ledger`. If that name is taken, `tiko add acme/ledger --as accounts` writes
`accounts = …`, and the import becomes `#import "accounts/ledger"`.

`ledger` is itself written with another package, `acme/money`, and tiko fetched that too. This
program uses both:

```tiko
{{#include ../examples/ch16/start/main.tiko}}
```

It does not build yet. **A package's own dependencies are not yours**: `money/money` is something
`ledger` can import and `shop` cannot, and trying is `TKO0140`, the error for a module that is not
found. That protects you. If `ledger` stopped using `money` tomorrow, a program that had borrowed it
would break for no reason it could see. So `shop` adds `money` for itself:

```text
{{#include ../examples/ch16/start/both.out}}
```

The second command failed, and the failure is the subject of the next two sections. With no version
given, `tiko add` takes the newest, which is 2.0.0. `ledger` was written for 1.1. A refused `tiko add`
leaves `tiko.toml` as it was, so you can ask again with a version that fits: `acme/money@1.0`.

## What a version number promises

A package's version has three parts, `major.minor.patch`, and each makes a promise:

- a new **patch** version fixes something and changes nothing you call;
- a new **minor** version adds something, and everything that was there still works;
- a new **major** version may break your code.

`acme/money` keeps to it. 1.1.0 added a procedure, `Add`. 2.0.0 renamed `Cents` to `FromCents`, so a
program written for 1.x does not compile with it, and the major number says so in advance.

The version in `tiko.toml` relies on that promise. It is a **minimum**, and it accepts anything newer
that should still work:

| Written | Accepts |
|---|---|
| `"1"`, `"1.2"`, `"1.2.3"` | that version or newer, below 2.0.0 |
| `"0.3"` | 0.3.0 or newer, below 0.4.0 |
| `"0.0.3"` | 0.0.3 only |
| `"=1.2.3"` | 1.2.3 only |

Below 1.0 a package is still finding its shape, so there the minor number is the one that may break
you. A pre-release such as `1.3.0-beta` is used only when you name one. There is no `*` and no
`latest`: a requirement that accepts everything would tell tiko nothing.

The exact form, `"=1.2.3"`, is for an application that must hold one version back. A published
package may not use it, because it would prevent every program that uses the package from moving.

## Which version you get

`shop` asks for `money` 1.0 or newer. `ledger` asks for 1.1 or newer. The index has 1.0.0, 1.1.0,
1.2.0, 1.2.1 and 2.0.0. `tiko tree` shows what was chosen:

```text
{{#include ../examples/ch16/shop/tree.out}}
```

Not 1.2.1, the newest that would do, but **1.1.0, the oldest that satisfies everyone**. Each package
states a minimum, and tiko takes the highest of the minimums.

That choice looks timid and is deliberate. 1.1.0 is a version that `ledger`'s author had and tested.
1.2.1 may have appeared this morning, and nobody in this program has asked for it. Choosing it would
mean that the same `tiko.toml` gives one program today and another tomorrow, because somebody you
have never met published something. With the highest of the minimums, a new release changes nothing
until a person decides to move.

`--why` answers the other question a tree raises, which is who brought a package in. It prints every
chain that leads to it.

**A program holds one version of each package.** `ledger.Account` has a field of type `money.Amount`,
and `shop` passes it a `money.Amount` of its own. If each had its own copy of `money`, those would be
two different types with one name. So when two requirements cannot be met by one version, tiko stops
with `TKO1363` and names both sides, as it did above. You have three ways out: ask for an older
version yourself, look for a newer release of the package that is behind, or ask its author for one.

## The lock file

`tiko.toml` holds what you asked for. `tiko.lock` holds what you got:

```toml
{{#include ../examples/ch16/shop/tiko.lock}}
```

Each `[[root]]` is a requirement somebody wrote. Each `[[package]]` is an answer: the exact version,
where its source is, and `tree`, a hash of the name and content of every file in it. You never edit
this file, and you always **commit it**. A colleague who checks the project out builds with the same
versions, and a byte that differs is refused.

A build reads the lock and does not ask the index anything. When `tiko.toml` no longer agrees with
the lock, because you edited it by hand, the next build resolves again and rewrites the lock. That is
what you want at your desk. On a build server it would mean testing something other than what was
committed, so `--locked` makes it an error:

```text
{{#include ../examples/ch16/stale/locked.out}}
```

## Where packages are kept

Fetched packages go into the **package store**, one directory shared by every project on the
machine:

| System | Store |
|---|---|
| Windows | `%LOCALAPPDATA%\tiko\pkg` |
| Linux, macOS | `~/.cache/tiko/pkg`, or under `$XDG_CACHE_HOME` when that is set |
| any | the directory `TIKO_PKGSTORE` names |

Ten projects that use `money` 1.1.0 share one copy of it. A package enters the store only after its
hash has been checked. An archive that tries to write outside its own directory is refused
(`TKO1367`). Nothing in the store is precious: delete it, and the next build fetches what it needs.

## Moving to newer versions

Versions move when you say so:

```text
{{#include ../examples/ch16/shop/update.out}}
```

`tiko update` raises the minimum in `tiko.toml` to the newest version with the same major number, for
every index dependency, or for one when you name it: `tiko update money`. It edits a file you commit,
so the move appears in your history as a line that changed, and you can review it and take it back.

`--major` crosses major versions. Expect to change code afterwards, and do one package at a time.

### When a version is withdrawn

`update` went from 1.0 to 1.2.1 and passed over 1.2.0, because that version is **yanked**. It had a
bug, and its owner withdrew it. A published version is never deleted or altered, since somebody's
lock may name it. Yanking only stops it being chosen again: a requirement of `"1.2"`, or even of
`"1.2.0"`, now gets 1.2.1.

A project that had already locked 1.2.0 keeps it, and keeps building.

````admonish danger title="Pitfall"
**A build never tells you that a locked version was yanked.** It does not ask the index, so it cannot
know. This project locked `money` 1.2.0 while that was the newest version. Its change should be
12.05:

```text
{{#include ../examples/ch16/yanked/yanked.out}}
```

The first run compiles, prints a wrong amount and says nothing. `tiko tree` and `tiko fetch` do ask
the index, and warn. Run one of them from time to time, or as a step on your build server.
`tiko update` then moves off the bad version.
````

## Packages that are not in the index

A dependency can also be an archive at a URL, a tag in a git repository, or a directory:

```toml
[dependencies]
pdfgen  = { url = "https://example.org/pdfgen-0.9.tar.gz", hash = "sha256-tree1:9f2c…" }
scratch = { git = "https://codeberg.org/jo/scratch", tag = "v0.1.0" }
mylib   = { path = "../mylib" }

[dev-dependencies]
testkit = { pkg = "acme/testkit", version = "0.3" }
```

You need not work out the hash. `tiko add --url` and `tiko add --git … --tag …` fetch the package,
compute it and write the line. Both kinds are pinned in `tiko.lock`, the git one by its commit, so a
tag that is moved later does not change your build. A `path` dependency is not pinned: it is whatever
is in that directory now, which is the point of it while you work on both.

`[dev-dependencies]` are for tests. `tiko test` links them and a build does not. `--dev` makes
`tiko add` write there.

`url`, `git` and `path` are for your own projects. A package published to the index may depend only
on other index packages (`TKO1374`), so that everything it needs can be found the same way.

## Packages that wrap a C library

Some packages are a tiko module over a C library. Building that library would take a C toolchain, so
the package ships it **prebuilt**, one archive for each target, and `tiko add` says so:

```text
note: paulsquires/toml 1.0.0 ships prebuilt native libraries (linux-x86_64, macos-arm64,
windows-x86_64; licences: MIT): tiko fetches the build target's and checks its hash, but cannot
check what it does
```

Only your target's archive is fetched, and `-target linux-x86_64` on Windows fetches the Linux one.
A shared library is copied beside your program, and you ship it with the program.
`#import "toml/toml" link static` puts the library inside the program instead, when the package
offers both. A package that has nothing for your target says which targets it has (`TKO1376`).

## Building without the network

`--offline` promises that a build touches no network. If something is missing from the store, the
build stops instead of fetching it. `tiko vendor` makes sure that nothing is missing, by copying every
locked package into the project's own `vendor/` directory:

```text
{{#include ../examples/ch16/shop/offline.out}}
```

While `vendor/` is there, it is this project's package store. It holds the prebuilt libraries of every
target, not only yours. Commit it, and a checkout builds on a machine that has never seen the
network, and goes on building if a package's repository disappears. The price is the size of your
repository. Run `tiko vendor` again after `tiko add` or `tiko update`, and delete the directory to go
back to the shared store.

Most projects do not need it. A build server with a network needs two lines, which Chapter 33 returns
to:

```text
tiko fetch
tiko build --profile release --offline --locked
```

`tiko fetch` gets everything the lock names and nothing else. The build then either uses exactly that
or fails.

## Publishing a package

A package worth using twice may be worth publishing. `tiko new --lib` lays one out, with a module and
a test that passes:

```text
{{#include ../examples/ch16/start/scaffold.out}}
```

The index needs to know more about a package than a build does. These are the fields of `[package]`
it asks for:

| Field | What it holds |
|---|---|
| `name` | lowercase letters, digits and `_`; published as `<your GitHub login>/<name>` |
| `version` | higher than every version you have published |
| `description` | one line, which `tiko search` shows |
| `license` | an SPDX name, such as `MIT` |
| `repository` | where the source is |
| `tiko` | the oldest tiko that builds it |
| `keywords` | more words for `tiko search` to find it by; optional |

`tiko` matters more than it looks. tiko skips a version that needs a newer compiler than the one
running, and takes the newest that it can build, so your new release does not break the people who
have not upgraded.

To publish, push the package to GitHub, tag the version, and run:

```text
git tag v1.0.0
git push origin v1.0.0
tiko publish --check --open-pr
```

`--check` runs the index's own checks on your machine, and reports every problem at once: the fields,
the dependencies, the version, whether the tag's archive is the same as your working tree, and
whether each module compiles as somebody's dependency. `--open-pr` then opens a pull request that
adds your version to the index, for which it uses GitHub's `gh` program. A new version of a known
package merges itself once the index's checks pass. A package's first version waits for a person to
look at it.

What you publish stays published. If a version turns out to be broken, publish a fixed one, and then
yank the broken one:

```text
tiko publish --yank 1.0.0 --open-pr
```

For a package that wraps a C library, `tiko new --lib --natives` adds a place for the C sources and a
GitHub workflow that builds them for each target. Chapter 32 shows the binding itself.

## An index of your own

An index is a directory of small TOML files. This is the whole entry for `ledger` in the one this
chapter uses:

```toml
{{#include ../examples/ch16/index/packages/acme/ledger.toml}}
```

There is one such file for each package, at `packages/<owner>/<name>.toml`, and a `search.toml` for
`tiko search`. A `source` may be a full URL, or a path relative to the index, as here. Put the
directory on a web server or a shared disk, and name it with `--index` or the `TIKO_INDEX` variable:

```text
tiko add acme/ledger --index file:../index
tiko add acme/ledger --index https://packages.example.com/
```

A company can keep its internal packages that way. The lock records which index each package came
from. A build uses one index at a time, so an internal one must also list the public packages your
projects need.

## What it costs

- **Each dependency is code you did not write and now ship.** The hash proves that you have the bytes
  that were published. It does not prove that they are correct, or harmless. Read a small package
  before you add it, and look at the author of a large one.
- **Your program can be only as current as the slowest package it uses.** One version per program
  means that a package which stays on `money` 1.x keeps you there too.
- **The oldest version that works is also the one without the newest fixes.** Nothing moves until you
  run `tiko update`, so running it is a habit you need.
- **The first build on a machine needs the network.** Later ones do not.

For a few lines, copying them into your project with a note of where they came from may still be the
better trade.

## Summary

- **`tiko add owner/name`** takes a package from the index: it chooses a version, writes it into
  `tiko.toml`, fetches it and pins it. `tiko search` finds one, and `tiko remove` takes it out.
- **A package's dependencies are not yours.** Add what your own code imports.
- **A version is a minimum** within its major number, or within its minor number below 1.0. `"=1.2.3"`
  holds one version, in an application only.
- **tiko takes the highest of the minimums**, the oldest version that satisfies everyone, and a
  program has one version of each package (`TKO1363`). `tiko tree --why` shows who asked.
- **Commit `tiko.lock`.** It pins every version and its hash. `--locked` refuses to change it.
- Packages live in a store shared by your projects, and are checked before they enter it.
- **`tiko update` moves versions, and nothing else does.** A yanked version is never chosen again, but
  a lock that names it keeps it, and only `tiko tree` and `tiko fetch` warn.
- `url`, `git` and `path` dependencies are for your own projects, and `[dev-dependencies]` for tests.
- A package that wraps a C library ships it prebuilt for each target.
- `tiko vendor` puts every package into the project, for builds with `--offline --locked`.
- `tiko new --lib` starts a package, `tiko publish --check --open-pr` publishes a tagged version, and
  `--yank` withdraws one.
- An index is a directory of TOML files. `--index` or `TIKO_INDEX` names another.

## Exercises

1. A program depends on `a` and `b`. `a` requires `c` at `"1.2"`, `b` requires it at `"1.4"`, and the
   index has `c` 1.2.0, 1.4.0, 1.4.2 and 1.7.0, with 1.4.0 yanked. Which version does the program
   get? It has no requirement of its own on `c`, so what does `tiko update` change? What would `b`
   requiring `"2.0"` do?
2. Add `paulsquires/csv` to a project of your own, and read the `tiko.lock` it makes. Which of its
   lines would change if the author published a new version tomorrow?
3. Give a program the dependency `money = { pkg = "acme/money", version = "=1.0.0" }`, and then add
   `acme/ledger`. Predict the error before you read it. Which of the two requirements is
   unreasonable?
4. Make a package with `tiko new --lib`, and use it from a second project through a `path`
   dependency. What would have to change in its `tiko.toml` before `tiko publish --check` passed?
5. Run `tiko vendor` in a project with one dependency, set `TIKO_PKGSTORE` to an empty directory, and
   build with `--offline --locked`. Then delete `vendor/` and build again. Explain both results.
