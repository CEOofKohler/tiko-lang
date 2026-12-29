[Home](Home) › [Date and Time (Chrono)](Category-Date-and-Time-Chrono) › [Chrono Date and Time](Category-Date-and-Time-Chrono) › **DateTime.OleDate**

# DateTime.OleDate

Returns the date-time as an OLE automation date, the number Excel and ADO use.

## Syntax

```freebasic
DateTime.OleDate
```

## Examples

```freebasic
#import "std/chrono"
using chrono

dim as DateTime d = DateTime( 2026, 8, 13, 14, 30, 5, 123 )
print int( d.OleDate )       '' 46247

'' The same number as Serial from 1899-12-30 on, under the name the OLE
'' automation and ADO world uses
print DateTime.FromOleDate( d.OleDate ).Day      '' 13

'' Before that day an OLE date keeps the time of day in the size of its
'' fraction, and Serial does not
dim as DateTime early = DateTime( 1899, 12, 29, 6, 0, 0, 0 )
print early.OleDate          '' -1.25
print early.Serial           '' -0.75
```

---

**Library:** [Chrono Date and Time](Category-Date-and-Time-Chrono)  
**Category:** [Date and Time (Chrono)](Category-Date-and-Time-Chrono)  
**Documented under:** The Members
