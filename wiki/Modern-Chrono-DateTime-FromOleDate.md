[Home](Home) › [Date and Time (Chrono)](Category-Date-and-Time-Chrono) › [Chrono Date and Time](Category-Date-and-Time-Chrono) › **DateTime.FromOleDate**

# DateTime.FromOleDate

Creates a date-time from an OLE automation date.

## Syntax

```freebasic
DateTime.FromOleDate( float64 )
```

## Examples

```freebasic
#import "std/chrono"
using chrono

'' The OLE automation date, the same serial Excel and ADO use
dim as DateTime d = DateTime.FromOleDate( 46247.0 )

print d.ToIsoString( )       '' 2026-08-13T00:00:00
print DateTime.FromOleDate( 0 ).ToIsoString( )      '' 1899-12-30T00:00:00

'' Before 1899-12-30 the whole part counts the days back and the fraction is
'' still the time of day, as in OLE automation: a quarter of the way into the 29th
print DateTime.FromOleDate( -1.25 ).ToIsoString( )  '' 1899-12-29T06:00:00
```

---

**Library:** [Chrono Date and Time](Category-Date-and-Time-Chrono)  
**Category:** [Date and Time (Chrono)](Category-Date-and-Time-Chrono)  
**Documented under:** The Members
