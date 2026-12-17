# HTTP client and server

std/http has an async side of each end: `http.Server` serves requests as tasks
on a loop, and `http.AsyncClient` sends them with every call awaited. Here the
two talk over the loopback, in one program.

```tiko
{{#include ../../examples/async/http.tiko}}
```

**Output**

```text
{{#include ../../examples/async/http.out}}
```

**The server.** Its `Handler` is an async function that takes the request by
value and gives a `Response`. `Listen( "127.0.0.1:0" )` binds a free port,
which `Port( )` gives, and `Serve( )` is an async sub: started as a task, it
accepts connections, and each connection is a task of its own.

- `req.Method`, `req.Path( )` (the target before any `?`), `req.Query( )`
  (after it) and `req.Text( )` (the body, decoded as UTF-8) describe the
  request. The server reads each request whole before the handler runs.
- The handler sets `StatusCode` and a body. A request the server cannot take
  is refused for you with 400, 413, 431 or 501.
- `srv.Close( )` stops it, cancelling any handler still running, and `Serve`
  returns.

**The client.** `http.AsyncClient` has the [`Client`](../net/http.md)'s
settings and rules, with `Fetch`, `Post`, `Head` and `Send` awaited. Each
gives an `HttpResultResponse`. The three requests here share one connection.

The server needs no `-mt`: it is tasks on one loop. The client does, because
it looks host names up on the goroutine pool, so the listing has
`#cmdline "-mt"`. A server can also serve on several loops at once, with
`srv.Loops`: see [many loops](loops.md).

### Activities

1. Add a `/time` path that answers 200 with a fixed text, and fetch it.
2. Make the POST handler answer 400 for an empty body.
