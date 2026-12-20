'' A bitfield named alone in a method where fbc 1.10.1 has nothing to compare: a 'type T extern "c"'
'' record, whose signed fields sign-extend; a generic's method; a capture, a 'defer' and a tuple.
type CR extern "c"
    s1 : 3 as long
    u1 : 4 as ulong
    s2 : 9 as long
    n as long
end type
type D extends CR
    d1 : 3 as long
    declare sub Go( )
end type
sub D.Go( )
    s1 = -1 : u1 = 15 : s2 = -200 : d1 = -1
    print s1; " "; u1; " "; s2; " "; d1; " "; n
    print this.s1; " "; this.u1; " "; this.s2; " "; this.d1
    s1 -= 1 : s2 += 1 : print s1; " "; s2; " "; s1 < 0
    swap s1, s2 : print s1; " "; s2; " "; u1
end sub
dim x as D : x.Go( ) : print x.s1; " "; x.s2; " "; x.u1; " "; x.d1
type G( of T )
    b1 : 3 as long
    b2 : 5 as long
    v as T
    declare sub Put( byval k as long )
end type
sub G( of T ).Put( byval k as long )
    b1 = k : b2 = k * 2 : v = b1 + b2
    print b1; " "; b2; " "; v
end sub
dim g1 as G( of long ) : g1.Put( 3 ) : print g1.b1; " "; g1.b2
type L
    b1 : 3 as long
    b2 : 5 as long
    p as long
    declare sub Go( )
end type
sub L.Go( )
    b1 = 3 : b2 = 4 : p = 9
    dim k as long = b1
    var f = function[ byval k ]( byval a as long ) as long
        return a * k
    end function
    b2 = f( b2 ) : print b1; " "; b2; " "; p
    defer print b1; " "; b2
    b1 = 7
    (b2) += 1 : (this.b1) = 2 : swap (b1), (b2) : print b1; " "; b2; " "; p
    dim t as (long, long) = ( b1, b2 )
    dim as long x0, x1 : let (x0, x1) = t : print x0; " "; x1
end sub
dim l1 as L : l1.Go( )
