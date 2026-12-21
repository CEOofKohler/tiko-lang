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
