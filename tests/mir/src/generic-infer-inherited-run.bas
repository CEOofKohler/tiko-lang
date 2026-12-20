'' A type argument inferred from an INHERITED member -- see ../generic-infer-inherited-run.test.
function Id( of T )( byval a as T ) as string
    return str( sizeof( T ) )
end function
function Ap( of T, R )( byval a as T, byval f as delegate function( byval as T ) as R ) as R
    return f( a )
end function

'' Two module names that a base's members of the same names come before.
dim shared as float64 shade
function Shadow( ) as float64
    return 1
end function

type Root
    far as int16 = 9
    declare function Deep( ) as int8
end type
function Root.Deep( ) as int8
    return 1
end function

type G extends Root
    n as int32 = 3
    p as int16 ptr
    shade as int16 = 5
    hid as int16
    declare function Q( ) as int16
    declare function Shadow( ) as int16
    declare function Plus( byval a as int32 ) as int16
protected:
    prot as int8
end type
function G.Q( ) as int16
    return 4
end function
function G.Shadow( ) as int16
    return 6
end function
function G.Plus( byval a as int32 ) as int16
    return a + this.n
end function

type D extends G
    own as float32
    hid as int32
    declare function Q( byval a as int32 ) as int32
    declare function Bare( ) as string
    declare function Dotted( ) as string
    declare function Locals( byval n as float64 ) as string
    declare function Exprs( ) as string
end type
function D.Q( byval a as int32 ) as int32
    return a
end function
function D.Bare( ) as string
    return Id( n ) & Id( far ) & Id( own ) & Id( prot ) & " " & Id( Deep( ) ) & Id( Plus( 1 ) )
end function
function D.Dotted( ) as string
    return Id( this.n ) & Id( this.far ) & Id( this.own ) & Id( this.prot ) & " " & _
           Id( this.Deep( ) ) & Id( this.Plus( 1 ) ) & " " & Id( base.n ) & Id( base.far )
end function
'' A parameter, a local and the type's own member come before the base's; the base's before the module's.
function D.Locals( byval n as float64 ) as string
    dim as int8 far
    return Id( n ) & Id( far ) & Id( this.n ) & Id( this.far ) & " " & Id( hid ) & Id( this.hid ) & " " & _
           Id( shade ) & Id( Shadow( ) )
end function
function D.Exprs( ) as string
    var v = n
    return Id( p[0] ) & Id( *p ) & Id( this.p[0] ) & Id( n + 1 ) & Id( (n) ) & Id( v )
end function
type E extends D
    last as int32
end type

'' A base that is an instance of a generic type.
type Bx( of X ) extends Root
    v as X
    declare function Mk( byval a as int32 ) as X
end type
function Bx.Mk( of X )( byval a as int32 ) as X
    return a
end function
type Dbx extends Bx( of int16 )
    q as int64
    declare function M( ) as string
end type
function Dbx.M( ) as string
    return Id( v ) & Id( this.v ) & Id( Mk( 1 ) ) & Id( this.Mk( 1 ) ) & Id( far )
end function

dim as E ee
dim as E ptr pe = @ee
dim as Dbx dx
dim as int16 sh
ee.p = @sh
print "value "; Id( ee.n ); Id( ee.far ); Id( ee.hid ); Id( ee.Deep( ) ); Id( ee.Plus( 1 ) )
print "pointer "; Id( pe->n ); Id( (*pe).far )
print "bare "; ee.Bare( )
print "dotted "; ee.Dotted( )
print "locals "; ee.Locals( 1 )
print "exprs "; ee.Exprs( )
print "instance "; dx.M( ); Id( dx.v ); Id( dx.Mk( 1 ) ); Id( dx.far )
print "delegate"; Ap( 2, @ee.Plus )
