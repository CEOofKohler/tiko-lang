# Packages from the Index

A package someone else published comes from the index at
[packages.tiko-lang.net](https://packages.tiko-lang.net/). `tiko add` writes the
dependency into `tiko.toml`:

```text
tiko add paulsquires/toml
```

```toml
[package]
name = "app"

[dependencies]
toml = { pkg = "paulsquires/toml", version = "1.0" }
```

The code imports the package by the name on the left:

```tiko
#import "toml/toml"

dim as toml.Doc d
if toml.Parse( "title = ""demo""" & chr( 10 ) & "port = 8080", d ) then
    dim as ustring title
    dim as int64 port
    toml.GetString( d, "title", title )
    toml.GetInt64( d, "port", port )
    print title; port
else
    print "bad TOML: " & d.errmsg
end if
toml.Free( d )
```

**Output**

```text
demo 8080
```

- **`version = "1.0"`** is a minimum: 1.0 or any newer 1.x. When two packages
  need the same third one, tiko takes the lowest version that satisfies both.
- **`tiko.lock`**, written by the first build, records every package's exact
  version and content hash. Commit it with the project.
- **The package store** is a cache shared by every project on the machine.
  Each archive is checked against its hash before it is used.
- **Prebuilt natives**: `paulsquires/toml` wraps a C library and ships it built
  for each target. Only the build target's is fetched, and its hash is checked
  too.

Other commands:

| Command | What it does |
|---|---|
| `tiko update [name]` | newer versions, within the major version |
| `tiko tree` | the dependency tree; `--why name` shows the chains to one |
| `tiko search word` | search the index |
| `tiko vendor` | copy every locked package into `vendor/` |
| `tiko publish --check --open-pr` | publish a tagged version of your own package |
| `tiko publish --yank 1.0.0 --open-pr` | yank a broken version |

`tiko build --offline --locked` builds without the network and without
changing `tiko.lock`. [The book](https://tiko-lang.net/book/ch16-package-manager.html) covers
publishing in full.
