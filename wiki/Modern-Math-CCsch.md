[Home](Home) › [Math Library](Category-Math-Library) › [Math Library](Category-Math-Library) › **CCsch**

# CCsch

Returns the hyperbolic cosecant of a complex number, one over its sinh; zero gives zero.

## Syntax

```freebasic
CCsch( byref z as Complex ) as Complex
```

## Notes

- `CReciprocal( CSinh( z ) )`.
- Zero, not NaN, for a real part beyond about ±745: from ±700 on it is written out as `2·e^-|real part|` times the direction, because `CSinh` itself overflows at 710.
- `CCsch( 0 )` is zero, following `CReciprocal`'s rule; the true value is infinite.

## Examples

```freebasic
#import "std/numeric"
using numeric

dim as Complex z = CSet( 0.5, 0.25 )

print CToString( CCsch( z ) )         '' 1.51734688627714-0.8384070208472441i
print CToString( CCsch( CZero( ) ) )  '' 0+0i
```

---

**Library:** [Math Library](Category-Math-Library)  
**Category:** [Math Library](Category-Math-Library)  
**Documented under:** Members
