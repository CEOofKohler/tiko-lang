# http10k results

| Date | OS | CPU | Commit | Server loops | Client loops | Connections | Req/s | p50 ms | p99 ms | Server peak MB |
| --- | --- | --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2026-12-16 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | 59750d20e | 1 | 4 | 10000 | 24216 | 404.9 | 421.2 | 421.9 |
| 2026-12-16 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | 59750d20e | 2 | 4 | 10000 | 50067 | 194.6 | 232.5 | 489.8 |
| 2026-12-16 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | 59750d20e | 4 | 4 | 10000 | 73884 | 130.9 | 166.1 | 498.2 |
| 2026-12-16 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | 59750d20e | 8 | 4 | 10000 | 30572 | 319.2 | 421.2 | 420.5 |
| 2026-12-16 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | 59750d20e | 16 | 4 | 10000 | 11788 | 842.4 | 876.4 | 425.0 |
| 2026-12-16 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | 59750d20e | 32 | 4 | 10000 | 15892 | 625.9 | 664.2 | 421.7 |
| 2026-12-16 | Linux (WSL2) | AMD Ryzen 9 7950X3D 16-Core Processor | f4a488741 | 1 | 4 | 10000 | 25886 | 381.5 | 404.9 | 407.7 |
| 2026-12-16 | Linux (WSL2) | AMD Ryzen 9 7950X3D 16-Core Processor | f4a488741 | 2 | 4 | 10000 | 36494 | 272.5 | 289.1 | 415.5 |
| 2026-12-16 | Linux (WSL2) | AMD Ryzen 9 7950X3D 16-Core Processor | f4a488741 | 4 | 4 | 10000 | 46771 | 214.8 | 283.5 | 415.8 |
| 2026-12-16 | Linux (WSL2) | AMD Ryzen 9 7950X3D 16-Core Processor | f4a488741 | 8 | 4 | 10000 | 24889 | 474.4 | 566.9 | 406.3 |
| 2026-12-16 | Linux (WSL2) | AMD Ryzen 9 7950X3D 16-Core Processor | f4a488741 | 16 | 4 | 10000 | 12348 | 1382.0 | 1860.1 | 400.7 |
| 2026-12-16 | Linux (WSL2) | AMD Ryzen 9 7950X3D 16-Core Processor | f4a488741 | 32 | 4 | 10000 | 16521 | 733.4 | 1935.2 | 401.8 |
| 2026-12-16 | macOS | Apple M1 | 08a7fa060 | 1 | 4 | 10000 | 47276 | 214.8 | 214.8 | 425.9 |
| 2026-12-16 | macOS | Apple M1 | 08a7fa060 | 2 | 4 | 10000 | 40823 | 272.5 | 283.5 | 428.1 |
| 2026-12-16 | macOS | Apple M1 | 08a7fa060 | 4 | 4 | 10000 | 30167 | 493.5 | 534.2 | 468.5 |
| 2026-12-16 | macOS | Apple M1 | 08a7fa060 | 8 | 4 | 10000 | 17512 | 0.9 | 1437.9 | 422.4 |
| 2026-12-19 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | feat/string-lock | 1 | 4 | 10000 | 19249 | 513.5 | 544.9 | 418.7 |
| 2026-12-19 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | feat/string-lock | 2 | 4 | 10000 | 36940 | 267.1 | 338.8 | 418.3 |
| 2026-12-19 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | feat/string-lock | 4 | 4 | 10000 | 67859 | 136.2 | 237.2 | 487.1 |
| 2026-12-19 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | feat/string-lock | 8 | 4 | 10000 | 108306 | 84.7 | 172.8 | 554.1 |
| 2026-12-19 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | feat/string-lock | 16 | 4 | 10000 | 101664 | 83.0 | 241.9 | 480.0 |
| 2026-12-19 | Windows 11 | AMD Ryzen 9 7950X3D 16-Core Processor | feat/string-lock | 32 | 4 | 10000 | 43353 | 183.4 | 948.7 | 474.7 |

## Notes

- **One machine.** The client (4 loops of its own) and the server share it, so these are a
  floor, not the server's ceiling. 10 000 keep-alive connections, each with one request always
  outstanding: latency is the queue, by Little's law about connections / requests per second.
- **The 2026-12-16 rows peak at 4 server loops on the 16-core machine, then fall; on the 8-core
  M1 (four performance cores, and the client's 4 loops on the same chip) at 1.** Under `-mt` every
  string operation then took one process-wide lock (`fb_StrLock`, fbc's design), and a request is
  many of them.
- **The 2026-12-19 rows are after that lock went** (`lib/rt/src/str/strsync.tiko`: sharded pools
  of temporaries, and a lock per variable): 8 loops serve 3.5 times as many requests as before and
  16 loops 8.6 times. The two sets are three days apart, so old and new runtime were also run in
  turn over one source on 2026-12-19 (6 s each; up to 4 loops the middle of three runs, above
  that one run):

  | Server loops | Old runtime, req/s | New runtime, req/s |
  | ---: | ---: | ---: |
  | 1 | 18513 | 18791 |
  | 2 | 33958 | 35554 |
  | 4 | 54027 | 63110 |
  | 8 | 39303 | 89156 |
  | 16 | 16806 | 73959 |

  Both runtimes were slower that day at 1 and 2 loops than the 2026-12-16 rows; why was not
  looked into. Linux and macOS have not been re-measured.
- **About 42 KB of server memory per connection**, mostly the 16 KiB read buffer
  (`AREAD`, std/http) each idle connection's pending read holds, and its frames.
- Windows, 2026-12-16: 32 loops beats 16. macOS at 8 loops: p50 0.9 ms against p99 1438 ms, so some
  connections were served at once while others waited. Neither is explained; recorded as measured.
- **macOS: a connect is not an accept.** Its SYN cookies let a connect past a full accept queue
  (`kern.ipc.somaxconn` 128) finish, and the server then drops it: the client's first write gets
  EPIPE. The client therefore counts a connection only once a GET has round-tripped on it, and
  keeps at most 64 connects in flight over all its loops.
- The Mac rows were measured at 08a7fa060, whose client is the one recorded here; the Windows and
  WSL rows used the client before that change, which differs only in its ramp (a Windows re-run
  with this client: 24 239 and 74 248 req/s at 1 and 4 loops, 0 errors).
