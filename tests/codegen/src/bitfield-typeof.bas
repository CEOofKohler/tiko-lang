'' 'typeof' of a bitfield is the type its read has, UINTEGER, however the field is named; of a
'' bitfield of a record laid out as C's, INTEGER when the field is signed.
type T
    b1 : 3 as long
    ub : 4 as ushort
    n as short
    s as string
    declare sub m( )
end type
type D extends T
    k as long
end type
type C extern "c"
    c1 : 3 as long
end type
type W
    t as T
end type
namespace NS
    dim shared g as T
end namespace

#define SHOW( e ) scope : dim as typeof( e ) x : x = -1 : print #e; sizeof( typeof( e ) ); sizeof( x ); x : end scope

sub T.m( )
    SHOW( b1 )
    SHOW( (b1) )
    SHOW( this.b1 )
    SHOW( (this.b1) )
    SHOW( n )
    SHOW( this.n )
end sub

'' Read before Check runs: a result type, a parameter's, a field's, a type argument.
dim shared v as T
function F( byval x as typeof( v.b1 ) ) as typeof( v.b1 )
    return x - 1
end function
type H
    h1 as typeof( v.b1 )
    h2 as typeof( v.n )
end type
type Box( of TT )
    item as TT
end type

dim pv as T ptr = @v
dim dd as D, cc as C, ww as W
v.m( )
SHOW( v.b1 )
SHOW( (v.b1) )
SHOW( v.ub )
SHOW( pv->b1 )
SHOW( ww.t.b1 )
SHOW( NS.g.b1 )
SHOW( dd.b1 )
SHOW( cc.c1 )
SHOW( v.n )
print F( 0 )
print sizeof( H ); offsetof( H, h2 )
dim bx as Box( of typeof( v.b1 ) )
bx.item = -1
print bx.item
dim as typeof( v.s ) st = "text"
print st
dim as typeof( v.b1 ) ptr pb
print sizeof( *pb )
