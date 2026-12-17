# Sockets

std/aio has the async versions of [std/net's sockets](../net/tcp.md):
`aio.TcpListener`, `aio.TcpStream` and `aio.UdpSocket`. They wait on the
loop's own reactor, so one thread serves every connection. Here a server and
its client are tasks on the same loop, talking over the loopback.

```tiko
{{#include ../../examples/async/sockets.tiko}}
```

**Output**

```text
{{#include ../../examples/async/sockets.out}}
```

The server binds to port 0, so the system picks a free port, and
`LocalAddress( )` says which. `AcceptAll` waits in `await l.Accept( )` and
starts a `Serve` task for each connection, so one slow client never holds up
another.

**The buffer is moved into the call and handed back in the result.**
`await c.Read( move( b ) )` gives an `aio.BufResult`: on success, the same
array, filled. While a read or write is pending, the operating system may be
using the buffer, so nobody else may hold it. If the task is cancelled at that
`await`, the buffer stays with the operation until the operating system is
done with it; nothing is ever written into freed memory.

- A read gives up to the buffer's capacity, 64 KiB when it has none. A
  message may arrive in pieces, which is why `Ask` reads until it has as many
  bytes as it sent.
- **0 bytes is the end of the stream**: the peer will send no more.
- `WriteAll` writes the whole buffer.
- Errors are std/net's `NetError`, in a `Result`.

The client ends politely: `Shutdown( net.SHUTDOWN_WRITE )` tells the server it
will send nothing more, `Serve` reads 0 bytes and ends, its stream goes with
its task, and the client's last read then gives 0 bytes too. Then `Main`
cancels the accept loop, which is stopped at its `await`.

Socket tasks need no `-mt`. `aio.Connect( addr )` connects to an address;
`aio.ConnectHost( host, port )` resolves a name first, which needs `-mt`.

### Activities

1. Make `Serve` send back each message in capitals.
2. Connect two clients and talk to the server from both.
