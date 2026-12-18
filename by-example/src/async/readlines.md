# Reading lines

Text over a socket arrives in pieces that have nothing to do with its lines:
one read can end in the middle of a line, or hold several. `aio.ReadLines`
turns a stream's bytes into an [async stream](streams.md) of lines.

```tiko
{{#include ../../examples/async/readlines.tiko}}
```

**Output**

```text
{{#include ../../examples/async/readlines.out}}
```

The server writes its text in five pieces, 5 ms apart: "first line" is split
across two writes, "second" across two more, and the pieces mix CRLF and LF
endings. The walk sees none of that: one element per line.

Each element is an `aio.LineResult`, a `Result` of a `ustring` or a
`NetError`:

- a line is given **without its LF**, and a CR just before the LF is dropped
  too, so CRLF and LF text read the same;
- an empty line is an empty string;
- the text is decoded from UTF-8, and a character split across two reads is
  put back together;
- a last line with no LF is given when the peer closes, as "last, no LF" is.

An error is the walk's **last** element: the read's own, or
`NET_MESSAGE_TOO_LONG` for a line longer than the limit, 64 KiB unless you pass
another as `aio.ReadLines( s, maxLine )`. Checking `IsOk( )` and leaving with
`exit for`, as the listing does, handles both.

`ReadLines` takes an `aio.TcpStream`, or `@t` for an `aio.TlsStream`.

### Activities

1. Pass a `maxLine` of 8 and see which line fails.
2. Count the words on each line as it arrives.
