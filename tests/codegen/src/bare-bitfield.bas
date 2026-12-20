'' A BITFIELD NAMED ALONE IN A METHOD -- 'b1 = v', not 'this.b1 = v' -- in every kind of body and
'' form of statement. It was read and written as the whole storage unit, so a write took its
'' neighbours with it. 'y' and the fields beside each one are printed to see that they hold.
type TB
    b1 : 3 as long
    b2 : 5 as long
    y as long
    b3 : 7 as ulong
    bb : 1 as boolean
    declare constructor( )
    declare constructor( byval v as long )
    declare destructor( )
    declare sub Put( byval v as long )
    declare function Sum( ) as long
    declare sub Comp( )
    declare sub Swp( )
    declare sub SwpVar( )
    declare sub Shadow( byval b1 as long )
    declare sub Wth( byref o as TB )
    declare sub Bools( )
    declare sub Ctl( )
    declare const function CSum( ) as long
    declare property P( ) as long
    declare property P( byval v as long )
    declare operator cast( ) as long
    declare operator +=( byval v as long )
    declare operator let( byval v as long )
    declare sub Sz( )
end type
constructor TB( )
    b1 = 2 : b2 = 9 : y = 77
end constructor
constructor TB( byval v as long )
    b1 = v : b2 = v + 1 : b3 = v + 2 : y = v
end constructor
destructor TB( )
    print "dtor"; b1; " "; b2; " "; b3; " "; y
    b2 = 0
end destructor
sub TB.Put( byval v as long )
    b1 = v : b2 = v * 2
    print b1; " "; b2; " "; b3; " "; y
end sub
function TB.Sum( ) as long
    return b1 + b2 * 10 + b3 * 100
end function
function TB.CSum( ) as long
    return b1 + b2 * 10 + b3 * 100
end function
sub TB.Comp( )
    b1 += 1 : b2 -= 1 : b2 *= 2 : b3 or= 5 : b3 shl= 1 : b2 xor= 3 : b2 \= 2 : b1 mod= 5
    print b1; " "; b2; " "; b3; " "; y
end sub
sub TB.Swp( )
    swap b1, b2 : print b1; " "; b2; " "; b3
    swap this.b1, b2 : print b1; " "; b2; " "; b3
end sub
sub TB.SwpVar( )
    dim k as long = 6
    swap b1, k : print b1; " "; k; " "; b2
    swap k, b2 : print b1; " "; k; " "; b2
    swap b2, y : print y; " "; b2
end sub
sub TB.Shadow( byval b1 as long )
    dim b2 as long = 1000
    b1 = 500 : b2 += b1
    print b1; " "; b2; " "; this.b1; " "; this.b2
    scope
        dim b3 as long = 12345
        b3 += 1
        print b3; " "; this.b3
    end scope
    b3 = 3
    print b3
end sub
sub TB.Wth( byref o as TB )
    with o
        .b1 = b1 + 1
        b2 = .b1 + .b2
        .b3 = b3
        print .b1; " "; .b2; " "; .b3; " "; b1; " "; b2; " "; b3
    end with
    with this
        .b1 = 1 : b2 = 4
        print .b1; " "; .b2; " "; b1; " "; b2
    end with
end sub
sub TB.Bools( )
    bb = true
    if bb then print "set" else print "clear"
    bb = not bb
    if bb then print "set" else print "clear"
    bb = 1 : print iif( bb, "y", "n" ); " "; b3; " "; y
    bb = false : print iif( bb, "y", "n" ); " "; b3; " "; y
end sub
sub TB.Ctl( )
    b1 = 3
    do while b1 > 0
        b2 = b1 : print b2; : b1 -= 1
    loop
    print
    select case b2
    case 1 : print "one"
    case else : print "else"
    end select
    for i as long = b1 to b2 + 2 : print i; : next : print
    dim s as string = str( b2 ) & "|" & b2 & "|" & hex( b2 )
    print s
    b2 = -1 : print b2; " "; b2 - 20; " "; b2 / 2; " "; -b2; " "; not b2
    b1 = 13 : print b1; " "; cint( b1 ); " "; cdbl( b1 ); " "; (b1)
    (b1) = 4 : print b1
    dim a( 0 to 7 ) as long : a( b1 ) = 5 : print a( 4 )
    dim v as long = b2 : print v
    var z = b2 : print sizeof( z ); " "; z
    if b1 andalso (b2 > 30) then print "and"
    b1 = b2 : print b1
    b1 = 2.6 : print b1
    y = b1 + b2 : print y
end sub
property TB.P( ) as long
    return b2 * 2
end property
property TB.P( byval v as long )
    b2 = v \ 2
end property
operator TB.cast( ) as long
    return b1 * 100 + b2
end operator
operator TB.+=( byval v as long )
    b1 += v : b2 += v
end operator
operator TB.let( byval v as long )
    b1 = v : b2 = v : b3 = v
end operator
sub TB.Sz( )
    print sizeof( b1 ); " "; len( b2 ); " "; sizeof( this.b1 ); " "; len( this.b2 )
end sub
'' ---- every statement and expression form, in each kind of body
scope
    dim v as TB : print v.b1; " "; v.b2; " "; v.b3; " "; v.y
    v.Put( 3 ) : print v.b1; " "; v.b2
    print v.Sum( ); " "; v.CSum( )
    v.Comp( ) : v.Swp( ) : v.SwpVar( ) : v.Shadow( 4 )
    v.b1 = 2 : v.b2 = 7 : v.b3 = 100
    dim o as TB = TB( 4 )
    v.Wth( o )
    v.Bools( )
    v.Ctl( )
    v.P = 20 : print v.P; " "; v.b1; " "; v.b2; " "; v.b3
    print clng( v )
    v += 3 : print v.b1; " "; v.b2; " "; v.b3
    v = 6 : print v.b1; " "; v.b2; " "; v.b3
    v.Sz( )
end scope
'' ---- inherited, shadowed by a derived type's own, in a virtual method, in a union and in mixed units
type TP
    b1 : 3 as long
    b2 : 5 as long
    y as long
end type
type TD extends TP
    d1 : 4 as ulong
    d2 : 9 as ulong
    z as long
    declare sub Go( byval v as long )
    declare sub Own( )
end type
type TE extends TD
    b1 : 6 as long
    declare sub Go2( )
end type
sub TD.Go( byval v as long )
    b1 = v : b2 = v * 3 : d1 = v + 1 : d2 = v * 50
    print b1; " "; b2; " "; d1; " "; d2; " "; y; " "; z
    b1 += 1 : d2 -= 7 : swap b2, d1
    print b1; " "; b2; " "; d1; " "; d2; " "; y; " "; z
end sub
sub TD.Own( )
    print this.b1; " "; b1; " "; base.b1
    base.b1 = 7 : print b1
end sub
sub TE.Go2( )
    b1 = 50 : print b1; " "; base.b1; " "; b2; " "; d2
    b2 = 31 : d2 = 511 : print b1; " "; base.b1; " "; b2; " "; d2
end sub
dim dd as TD : dd.y = 11 : dd.z = 22
dd.Go( 5 ) : print dd.b1; " "; dd.b2; " "; dd.d1; " "; dd.d2
dd.Own( )
dim e as TE : e.Go( 2 ) : e.Go2( ) : print e.b1; " "; e.b2; " "; e.d1; " "; e.d2
type TV extends object
    v1 : 3 as long
    v2 : 4 as long
    vy as long
    declare virtual sub Go( )
end type
type TV2 extends TV
    w1 : 3 as long
    declare virtual sub Go( )
end type
sub TV.Go( ) : v1 = 5 : v2 = 9 : print v1; " "; v2; " "; vy : end sub
sub TV2.Go( ) : base.Go( ) : w1 = 6 : v1 -= 1 : print v1; " "; v2; " "; w1; " "; vy : end sub
dim t as TV2 : dim p as TV ptr = @t : p->Go( ) : print t.v1; " "; t.v2; " "; t.w1
type TM
    a : 5 as ulong
    b : 12 as ushort
    c : 1 as boolean
    s : 3 as long
    declare sub Go( )
end type
sub TM.Go( )
    a = 21 : b = 4095 : s = 7 : print a; " "; b; " "; s
    b -= 1 : s += 1 : print a; " "; b; " "; s
end sub
dim m as TM : m.Go( ) : print m.a; " "; m.b; " "; m.s
type TU
    union
        type
            lo : 4 as ubyte
            hi : 4 as ubyte
        end type
        all as ubyte
    end union
    tail as ubyte
    declare sub Go( )
end type
sub TU.Go( )
    tail = 200 : lo = 5 : hi = 10 : print hex( all ); " "; lo; " "; hi; " "; tail
    all = &h3c : print lo; " "; hi : hi += 1 : print hex( all )
end sub
dim u as TU : u.Go( )
'' ---- with initialisers; a value whose call writes the field's own unit
type H
    b1 : 3 as long = 5
    b2 : 5 as long = 9
    y as long
    declare constructor( )
    declare sub L( )
end type
constructor H( )
    print b1; " "; b2 : y = b2 : b2 += 1 : print b1; " "; b2; " "; y
end constructor
sub H.L( )
    b2 = b1 * 2 : print b2; " "; b1
end sub
dim h1 as H : h1.L( )
'' value with a call that moves nothing, but reads the field
type C
    b1 : 4 as long
    b2 : 6 as long
    declare function Nx( ) as long
    declare sub Go( )
end type
function C.Nx( ) as long : b1 += 1 : return b1 : end function
sub C.Go( )
    b2 = Nx( ) + Nx( ) : print b1; " "; b2
    b2 += Nx( ) : print b1; " "; b2
    b1 = Nx( ) * 2 : print b1; " "; b2
end sub
dim c1 as C : c1.Go( )
