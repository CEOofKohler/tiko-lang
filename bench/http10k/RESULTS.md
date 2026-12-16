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

## Notes

- **One machine.** The client (4 loops of its own) and the server share it, so these are a
  floor, not the server's ceiling. 10 000 keep-alive connections, each with one request always
  outstanding: latency is the queue, by Little's law about connections / requests per second.
- **Throughput peaks at 4 server loops, then falls.** Under `-mt` every string assignment and
  concatenation takes one process-wide lock (`fb_StrLock`, fbc's design, which tiko-rt kept),
  and a request is many of them. Measured directly (`-O2`, the same 2 million concatenations
  split over N threads): 1 thread 0.23 s, 2 0.31, 4 0.45, 8 1.09, 16 2.67 on Windows; 0.20,
  0.60, 0.56, 0.87, 1.64 s under WSL. More loops than that only add contention.
- **About 42 KB of server memory per connection**, mostly the 16 KiB read buffer
  (`AREAD`, std/http) each idle connection's pending read holds, and its frames.
- Windows: 32 loops beats 16. Not explained; recorded as measured.
