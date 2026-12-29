[Home](Home) › [Date and Time (Chrono)](Category-Date-and-Time-Chrono) › [Chrono Date and Time](Category-Date-and-Time-Chrono) › **DateTime.FileTime**

# DateTime.FileTime

Returns the date-time as a Windows FILETIME: 100 ns ticks since 1601-01-01.

## Syntax

```freebasic
DateTime.FileTime
```

## Examples

```freebasic
#import "std/chrono"
using chrono

dim as DateTime d = DateTime( 2026, 8, 13, 14, 30, 5, 123 )
'' Windows FILETIME: 100 ns ticks since 1601-01-01 UTC
print d.WithOffset( 0 ).FileTime > 0             '' -1 (true)

print DateTime.FromFileTime( d.WithOffset( 0 ).FileTime ).Day        '' 13

'' A date-time that carries an offset is counted from the moment it names:
'' 14:30 at +02:00 is 12:30 UTC, two hours of ticks earlier. One with no
'' offset is read as UTC.
print d.WithOffset( 0 ).FileTime - d.WithOffset( 120 ).FileTime      '' 72000000000
```

---

**Library:** [Chrono Date and Time](Category-Date-and-Time-Chrono)  
**Category:** [Date and Time (Chrono)](Category-Date-and-Time-Chrono)  
**Documented under:** The Members
