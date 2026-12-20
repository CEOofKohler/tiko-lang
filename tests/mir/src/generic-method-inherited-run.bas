'' A generic method called through a DERIVED type -- see ../generic-method-inherited-run.test.
function Shadow( of T )( byval a as T ) as string
    return "module"
end function

type Root
    z as int32 = 9
    declare function Far( of T )( byval a as T ) as string
end type
function Root.Far( of T )( byval a as T ) as string
    return "far" & str( this.z ) & "/" & str( sizeof( T ) )
end function

type Bs extends Root
    n as int32 = 3
    declare function One( of T )( byval a as T ) as string
    declare static function St( of T )( byval a as T ) as string
    declare function Con( of T as Integral )( byval a as T ) as string
    declare function Con( of T as Floating )( byval a as T ) as string
    declare function Shp( of T )( byval a as T ) as string
    declare function Shp( of T )( byval a as T ptr ) as string
    declare function Hid( of T )( byval a as T ) as string
    declare function HidOrd( of T )( byval a as T ) as string
    declare function Shadow( of T )( byval a as T ) as string
    declare sub Bump( of T )( byref a as T )
protected:
    declare function Prot( of T )( byval a as T ) as string
end type
function Bs.One( of T )( byval a as T ) as string
    return "one" & str( this.n ) & "/" & str( sizeof( T ) )
end function
function Bs.St( of T )( byval a as T ) as string
    return "st" & str( sizeof( T ) )
end function
function Bs.Con( of T as Integral )( byval a as T ) as string
    return "integral"
end function
function Bs.Con( of T as Floating )( byval a as T ) as string
    return "floating"
end function
function Bs.Shp( of T )( byval a as T ) as string
    return "value"
end function
function Bs.Shp( of T )( byval a as T ptr ) as string
    return "pointer"
end function
function Bs.Hid( of T )( byval a as T ) as string
    return "base"
end function
function Bs.HidOrd( of T )( byval a as T ) as string
    return "base"
end function
function Bs.Shadow( of T )( byval a as T ) as string
    return "inherited"
end function
sub Bs.Bump( of T )( byref a as T )
    a += 1 : this.n += 10
end sub
function Bs.Prot( of T )( byval a as T ) as string
    return "prot" & str( this.n )
end function

type Dv extends Bs
    q as int32 = 7
    declare function Inside( byval l as int64 ) as string
    declare function Hid( of T )( byval a as T ) as string
    declare function HidOrd( byval a as int64 ) as string
end type
function Dv.Inside( byval l as int64 ) as string
    return One( l ) & " " & this.One( l ) & " " & base.One( l ) & " " & One( of int16 )( 3 ) & " " & _
           this.Far( l ) & " " & St( l ) & " " & Prot( l ) & " " & Shadow( l )
end function
function Dv.Hid( of T )( byval a as T ) as string
    return "derived"
end function
function Dv.HidOrd( byval a as int64 ) as string
    return "derived"
end function
type Dw extends Dv
    w as int32 = 8
end type

'' A base that is an instance of a generic type: its own member hides the one further up.
type Bx( of X ) extends Root
    v as X
    declare function Far( byval a as int32 ) as string
end type
function Bx.Far( of X )( byval a as int32 ) as string
    return "box"
end function
type By( of X ) extends Root
    v as X
end type
type Dbx extends Bx( of int64 )
    q as int32
end type
type Dby extends By( of int64 )
    q as int32
end type

'' Ten levels.
type L1 extends Bs : a as int32 : end type
type L2 extends L1 : a as int32 : end type
type L3 extends L2 : a as int32 : end type
type L4 extends L3 : a as int32 : end type
type L5 extends L4 : a as int32 : end type
type L6 extends L5 : a as int32 : end type
type L7 extends L6 : a as int32 : end type
type L8 extends L7 : a as int32 : end type
type L9 extends L8 : a as int32 : end type

sub ByRf( byref b as Dv )
    print b.One( 1.5 )
end sub

dim as Dv d
dim as Dw w
dim as Dw ptr p = @w
dim as int64 l = 5
print d.One( l ); " "; d.One( of int64 )( l )
print w.One( l ); " "; w.Far( l ); " "; w.Far( of int16 )( 3 )
print p->One( l ); " "; p->Far( of int64 )( l ); " "; (*p).One( l )
print d.St( l ); " "; Dv.St( of int16 )( 3 ); " "; Dw.St( l )
print d.Inside( l )
print d.Con( l ); " "; d.Con( 2.5 ); " "; d.Shp( l ); " "; d.Shp( @l )
print d.Hid( l ); " "; w.Hid( l ); " "; cast( Bs, d ).Hid( l ); " "; d.HidOrd( l ); " "; w.HidOrd( l )
dim as Dbx dx
dim as Dby dy
print dx.Far( 1 ); " "; dy.Far( l )
dim as L9 deep
print deep.One( l ); " "; deep.Far( l )
ByRf( w )
d.Bump( l ) : d.Bump( l )
print l; d.n; d.q
