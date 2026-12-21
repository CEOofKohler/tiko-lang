'' A type argument inferred from a call to an OVERLOADED procedure whose overload is picked by
'' converting the argument: no candidate takes the literal's own type. See
'' tests/mir/generic-infer-overload-run.test.

function Id( of T )( byval a as T ) as string
    return str( sizeof( T ) ) & ":" & str( a )
end function

function Ov overload ( byval a as int16 ) as int16
    return a + 1
end function
function Ov overload ( byval a as float64 ) as float64
    return a + 0.5
end function

'' An exact match beside a conversion.
function Ex overload ( byval a as integer ) as integer
    return a + 10
end function
function Ex overload ( byval a as float64 ) as float64
    return a + 0.25
end function

'' Three candidates at three conversion ranks.
function Rk overload ( byval a as byte ) as byte
    return a
end function
function Rk overload ( byval a as int64 ) as int64
    return a + 100
end function
function Rk overload ( byval a as float32 ) as float32
    return a + 0.5
end function

'' A byref parameter given a literal, and two arguments.
function Br overload ( byref a as int16 ) as int16
    return a
end function
function Br overload ( byref a as float64 ) as float64
    return a
end function
function Two overload ( byval a as int16, byval b as float64 ) as int16
    return a
end function
function Two overload ( byval a as float64, byval b as float64 ) as float64
    return a
end function

type C
    dim as integer k
    declare function Ov overload ( byval a as int16 ) as int16
    declare function Ov overload ( byval a as float64 ) as float64
    declare function Run( ) as string
end type
function C.Ov( byval a as int16 ) as int16
    return a + k
end function
function C.Ov( byval a as float64 ) as float64
    return a + 0.5
end function
function C.Run( ) as string
    return Id( this.Ov( 1 ) ) & " " & Id( Ov( 1 ) )
end function

dim as int32 l = 7
print "conv " & Id( Ov( 1 ) ) & " " & Id( Ov( 1.5 ) ) & " " & Id( Ov( l ) )
print "exact " & Id( Ex( 1 ) ) & " " & Id( Ex( 1.5 ) )
print "ranks " & Id( Rk( 1 ) ) & " " & Id( Rk( l ) )
print "nested " & Id( Ov( Ov( 1 ) ) )
print "byref " & Id( Br( 1 ) ) & " two " & Id( Two( 1, 2.5 ) ) & " " & Id( Two( 1.5, 2 ) )
dim as C obj
obj.k = 3
dim as C ptr p = @obj
print "method " & Id( obj.Ov( 1 ) ) & " " & obj.Run( ) & " " & Id( p->Ov( 1 ) )

'' STRING AND UDT ARGUMENTS (2026-12-21), costed by Check's own per-argument rule: a literal is a
'' zstring, a string variable a string, a const string reaches no non-const byref, a derived
'' object its nearest base before a converting constructor, a UDT casting to int32 a float64
'' overload, an integer a constructor, and the same through methods.
function Sz( of T )( byval a as T ) as string
    return str( sizeof( T ) )
end function
function OvS overload ( byval p as zstring ptr ) as integer
    return 1
end function
function OvS overload ( byref s as string ) as float64
    return 2
end function
function OvS overload ( byval w as wstring ptr ) as int16
    return 3
end function
function OvM overload ( byval n as int32, byref s as string ) as float32
    return 1.5
end function
function OvM overload ( byval n as float64, byval p as zstring ptr ) as int64
    return 7
end function
type Base0
    as integer v
end type
type Mid0 extends Base0
    as integer m
end type
type Leaf0 extends Mid0
    as integer l
end type
type Box
    as integer k
    declare constructor( byval n as integer )
    declare constructor( byref d as Mid0 )
end type
constructor Box( byval n as integer )
    k = n
end constructor
constructor Box( byref d as Mid0 )
    k = 99
end constructor
type Caster
    as integer q
    declare operator cast( ) as int32
end type
operator Caster.cast( ) as int32
    return 4
end operator
function OvU overload ( byref b as Base0 ) as int16
    return 5
end function
function OvU overload ( byval b as Box ) as float64
    return 6
end function
function OvB overload ( byref b as Base0 ) as int16
    return 7
end function
function OvB overload ( byref b as Mid0 ) as float64
    return 8
end function
function OvP overload ( byval p as Base0 ptr ) as int16
    return 9
end function
function OvP overload ( byval p as any ptr ) as float64
    return 10
end function
function OvC overload ( byval d as float64 ) as ubyte
    return 8
end function
function OvC overload ( byval s as int32 ) as int32
    return 9
end function
function OvK overload ( byval b as Box ) as Box
    return b
end function
function OvK overload ( byref s as string ) as string
    return s
end function
type Holder
    as integer z
    declare function M overload ( byval p as zstring ptr ) as integer
    declare function M overload ( byref s as string ) as float64
    declare function M overload ( byref b as Base0 ) as int16
end type
function Holder.M( byval p as zstring ptr ) as integer
    return 11
end function
function Holder.M( byref s as string ) as float64
    return 12
end function
function Holder.M( byref b as Base0 ) as int16
    return 13
end function

dim as string sv = "hey"
dim as const string csv = "c"
dim as wstring * 8 wv = "w"
dim as Mid0 md
dim as Leaf0 lf
dim as Caster cc
dim as Holder h
dim as Holder ptr hp = @h
print "str " & Id( OvS( "a" ) ) & " " & Id( OvS( sv ) ) & " " & Id( OvS( @wv ) ) & " " & Id( OvS( csv ) )
print "mixed " & Id( OvM( 1, "x" ) ) & " " & Id( OvM( 1, sv ) ) & " " & Id( OvM( 1.5, "x" ) )
print "udt " & Id( OvU( md ) ) & " " & Id( OvB( lf ) ) & " " & Id( OvP( @lf ) ) & " " & Id( OvC( cc ) ) & " " & Sz( OvK( 3 ) ) & " " & Sz( OvK( sv ) )
print "smethod " & Id( h.M( "q" ) ) & " " & Id( hp->M( sv ) ) & " " & Id( hp->M( lf ) )
