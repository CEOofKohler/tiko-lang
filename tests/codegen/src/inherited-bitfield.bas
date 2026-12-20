'' A BITFIELD A TYPE INHERITS: read, written, compounded and swapped through the derived type, at one
'' and two levels, beside names that shadow it. fbc 1.10.1 prints the same at -exx and -O 2.
type TB
    b1 : 3 as long
    b2 : 5 as long
    y as long
end type
type TD extends TB
    z as long
    declare sub Put( byval v as long )
    declare function Take( ) as long
    declare sub Bump( )
end type
type TE extends TD
    e1 : 4 as ulong
    e2 : 9 as ulong
    w as long
end type
'' Shadows b1 as a bitfield of another width, and b2 as an ordinary field.
type TS extends TB
    b1 : 6 as long
    b2 as long
end type
type TS2 extends TS
    q as long
end type
'' Mixed units: the layout records a run's own unit.
type TM
    a : 5 as ulong
    b : 12 as ushort
    c : 1 as boolean
    s : 3 as long
end type
type TN extends TM
    n1 : 7 as ubyte
end type
'' A derived layout of more than eight fields is searched by map.
type TG extends TD
    as long g0, g1, g2, g3, g4, g5, g6, g7, g8, g9
end type
type TV extends object
    v1 : 3 as long
    v2 : 4 as long
    vy as long
end type
type TV3 extends TV
    t as long
    t2 as long
end type
type THold
    pad as long
    d as TD
    da( 0 to 2 ) as TD
end type

sub TD.Put( byval v as long )
    this.b1 = v
    this.b2 = v * 2
end sub
function TD.Take( ) as long
    return this.b1 * 100 + this.b2
end function
sub TD.Bump( )
    this.b1 += 1
    this.b2 -= 1
    base.b1 += 1
end sub

dim shared g as TD
function Pick( ) as TD ptr
    return @g
end function
function ByConst( byref v as const TD ) as long
    return v.b1 * 10 + v.b2
end function
function Make( ) as TD
    dim as TD r
    r.b1 = 3 : r.b2 = 17 : r.z = 4
    return r
end function

sub main( )
    dim v as TD
    v.y = -1 : v.z = -1
    v.b1 = 5 : v.b2 = 9
    print v.b1; " "; v.b2; " "; v.y; " "; v.z
    v.b1 = 13                       '' masked to three bits
    print v.b1; " "; v.b2

    dim p as TD ptr = @v
    p->b1 = 6 : p->b2 += 3
    print p->b1; " "; p->b2; " "; (*p).b1; " "; cast( TB ptr, p )->b1

    v.b1 -= 2 : v.b2 shl= 1 : v.b1 or= 1 : v.b2 xor= 3
    print v.b1; " "; v.b2

    swap v.b1, v.b2
    print v.b1; " "; v.b2
    dim k as long = 2
    swap v.b1, k
    print v.b1; " "; k
    dim v2 as TD
    v2.b1 = 7
    swap v.b1, v2.b1
    print v.b1; " "; v2.b1

    '' A swap with a variable converts each value to the other side's type.
    dim as byte kb = -2 : v.b1 = 5 : swap v.b1, kb
    print v.b1; " "; kb
    dim as longint kl = -1 : swap kl, v.b2
    print v.b2; " "; kl
    dim as double kd = 2.5 : swap v.b1, kd
    print v.b1; " "; kd
    v.Put( 3 ) : print v.Take( )
    v.Bump( ) : print v.Take( ); " "; v.y; " "; v.z

    dim e_ as TE
    e_.y = -1 : e_.z = -2 : e_.w = -3
    e_.b1 = 5 : e_.b2 = 21 : e_.e1 = 11 : e_.e2 = 300
    e_.b1 += 1 : e_.e2 += 5
    swap e_.b1, e_.e1
    print e_.b1; " "; e_.b2; " "; e_.e1; " "; e_.e2; " "; e_.y; " "; e_.z; " "; e_.w
    e_.Put( 2 ) : print e_.Take( )

    dim s_ as TS
    s_.y = -1
    s_.b1 = 45 : s_.b2 = 1000
    cast( TB ptr, @s_ )->b1 = 2 : cast( TB ptr, @s_ )->b2 = 30
    print s_.b1; " "; s_.b2; " "; cast( TB ptr, @s_ )->b1; " "; cast( TB ptr, @s_ )->b2; " "; s_.y
    dim s2_ as TS2
    s2_.b1 = 45 : s2_.b2 = 1000 : s2_.b1 += 1
    print s2_.b1; " "; s2_.b2; " "; cast( TB ptr, @s2_ )->b1; " "; cast( TB ptr, @s2_ )->b2

    dim n_ as TN
    n_.n1 = 127 : n_.a = 21 : n_.b = 4095 : n_.c = true : n_.s = -1
    print n_.a; " "; n_.b; " "; iif( n_.c, "true", "false" ); " "; n_.s; " "; n_.n1
    n_.b -= 1 : n_.c = false
    print n_.a; " "; n_.b; " "; iif( n_.c, "true", "false" ); " "; n_.s; " "; n_.n1

    dim g_ as TG
    g_.g0 = -1 : g_.g9 = -9
    g_.b1 = 5 : g_.b2 = 18 : g_.b2 += 1
    print g_.b1; " "; g_.b2; " "; g_.g0; " "; g_.g9

    dim o as TV3
    o.t = -1 : o.v1 = 5 : o.v2 = 12 : o.v2 -= 1
    print o.v1; " "; o.v2; " "; o.t; " "; iif( *cast( any ptr ptr, @o ) <> 0, 1, 0 )

    dim oo as THold, i as long = 1
    oo.pad = -1
    oo.d.b1 = 5 : oo.da( i ).b1 = 6 : oo.da( i ).b2 = 7 : oo.da( i ).b1 -= 1
    print oo.d.b1; " "; oo.da( 0 ).b1; " "; oo.da( 1 ).b1; " "; oo.da( 1 ).b2; " "; oo.da( 2 ).b1; " "; oo.pad

    Pick( )->b1 = 4 : Pick( )->b1 += 1
    swap Pick( )->b1, Pick( )->b2
    print g.b1; " "; g.b2
    print ByConst( v ); " "; Make( ).b1; " "; Make( ).b2
    with v
        .b1 = 2 : .b2 = .b1 + 5
        print .b1; " "; .b2
    end with
    dim as const TD cd = v
    print cd.b1; " "; cd.b2
    dim as const TB cb = type( 5, 9, 1 )    '' a const object of the declaring type itself
    dim as const TD ptr cp = @v
    print cb.b1; " "; cb.b2; " "; cp->b1; " "; cp->b2
end sub
main( )
dim m as TE
m.b1 = 5 : m.b2 = 3 : m.b1 += 1
print m.b1; " "; m.b2
