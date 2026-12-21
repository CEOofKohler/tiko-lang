'' Type arguments inferred from six argument shapes -- see ../generic-infer-shapes-run.test.
function Id( of T )( byval a as T ) as string
    return str( sizeof( T ) )
end function
function Ap( of T, R )( byval a as T, byval f as delegate function( byval as T ) as R ) as R
    return f( a )
end function

'' A module function read without parentheses, and an overload set with a no-argument member.
function F( ) as int16
    return 1
end function
function Ov overload ( ) as int64
    return 1
end function
function Ov overload ( byval x as int32 ) as float64
    return x
end function

type B0
    arr( 0 to 1 ) as int16
    declare function Q( ) as int64
    declare property Pr( ) as int32
end type
function B0.Q( ) as int64
    return 1
end function
property B0.Pr( ) as int32
    return 1
end property

type D
    arr( 0 to 1 ) as int16
    v as int32
    declare function Q( ) as int64
    declare property Pr( ) as int32
    declare property Pr( byval x as int32 )
    declare sub M( )
end type
function D.Q( ) as int64
    return 1
end function
property D.Pr( ) as int32
    return v
end property
property D.Pr( byval x as int32 )
    v = x
end property
sub D.M( )
    print "own "; Id( arr( 1 ) ); Id( this.arr( 1 ) ); " "; Id( Q ); Id( this.Q ); " "; Id( Pr ); Id( this.Pr )
end sub

type E extends B0
    k as int32 = 5
    declare sub M( )
    declare function Plus( byval x as int32 ) as int32
end type
sub E.M( )
    print "inherited "; Id( arr( 1 ) ); Id( this.arr( 1 ) ); " "; Id( Q ); Id( this.Q ); " "; Id( Pr ); Id( this.Pr )
end sub
function E.Plus( byval x as int32 ) as int32
    return x + k
end function

'' A generic set split by an array parameter, over a FIELD array -- and a variable named as its type.
function Shape( of T )( byref v as T ) as string
    return "one"
end function
function Shape( of T )( v( any ) as T ) as string
    return "array" & str( ubound( v ) )
end function
type H
    arr( 0 to 2 ) as int32
    x as int32
end type

'' '..H2( 1 )' from a method of a type with its own generic H2.
function H2( of T )( byval a as T ) as string
    return "module"
end function
type W
    k as int32
    declare function H2( of T )( byval a as T ) as string
    declare function Go( ) as string
end type
function W.H2( of T )( byval a as T ) as string
    return "member"
end function
function W.Go( ) as string
    return H2( 1 ) & " " & ..H2( 1 )
end function

dim as D dd
dd.M( )
dim as E ee
ee.M( )
dim as B0 gg
dim as B0 ptr pg = @gg
print "outside "; Id( gg.arr( 1 ) ); Id( gg.Q ); Id( gg.Pr ); " "; Id( pg->arr( 1 ) ); Id( pg->Q ); Id( pg->Pr ); " "; Id( dd.Pr ); Id( ee.Q )
print "procs "; Id( F ); Id( Ov ); Id( Ov( ) )
dim as H h
print "set "; Shape( h.arr( ) ); " "; Shape( h.x ); " "; Shape( h.arr( 1 ) )
dim as E ptr pe = @ee
print "delegate"; Ap( 2, @ee.Plus ); Ap( 3, @pe->Plus )
dim as W wv
print "dotdot "; wv.Go( )
