'' fbc's warnings 4, 5 and 3 where a value fills a list, a field or a parameter.
dim shared d as double, l as long
type P1
    a as long ptr
    b( 1 ) as long ptr
    n as integer
end type
type P2
    a as long ptr = @d                                      '' 4
    b as integer = cptr( long ptr, 8 )                      '' 5
    c( 1 ) as long ptr = { @l, @d }                         '' 4
    static s( 1 ) as long ptr
end type
type C1
    x as long ptr
    declare constructor( p as long ptr )
end type
constructor C1( p as long ptr ) : end constructor
type C2
    x as long ptr
    declare constructor( p as long ptr = @d )               '' 4
    declare constructor( p as string )
    declare sub m( p as long ptr = @d )                     '' 4
end type
constructor C2( p as long ptr = @d ) : end constructor      '' 4
constructor C2( p as string ) : end constructor
sub C2.m( p as long ptr = @d ) : end sub                    '' 4
dim P2.s( 1 ) as long ptr = { 0, @d }                       '' 4
dim shared a1( 1 ) as long ptr = { @d, 0 }                  '' 4
dim a2( 1, 1 ) as long ptr = { { 0, @d }, _
    { 5, @l } }                                             '' 4, and 4 above
dim a3( 1 ) as integer = { @l, 0 }                          '' 5
dim u1 as P1 = ( @d, { @l, @l }, 0 )                        '' 4
dim u2 as P1 = ( @l, { @l, @d }, 0 )                        '' 4
dim u3 as P1 = type( @l, { @l, @l }, @d )                   '' 5
dim u4( 0 ) as P1 = { ( @d, { @l, @l }, 0 ) }               '' 4
u1 = type<P1>( @d, { @l, @l }, 0 )                          '' 4
var n1 = new P1( @d, { @l, @l }, 0 )                        '' 4
var n2 = new long ptr( @d )                                 '' 4
dim t1 as (long ptr, long) = ( @d, 1 )                      '' 4, fbc 1.20
declare function f1( p as long ptr = @d ) as long           '' 4
function f1( p as long ptr = @d ) as long                   '' 4
    return 0
end function
sub f2( n as long, p as long ptr = 5, q as long ptr = @d )  '' 4 4
end sub
dim fp as sub( p as long ptr = @d )                         '' 4
l = f1( )                                                   '' 3
l = f1                                                      '' 3
f2 1                                                        '' 3
f2( 1, @l )                                                 '' 3
dim c3 as C1 = C1( @d )                                     '' 3
dim c4 as C1 = type( @d )                                   '' 3
dim c5( 0 ) as C1 = { type<C1>( @d ) }                      '' 3
var c6 = new C1( @d )                                       '' 3
dim c7 as C2                                                '' 3
dim c8( 3 ) as C2                                           '' 3
c7.m( )                                                     '' 3
'' Nothing here.
dim v as any ptr, b as byte, ul as ulong
dim o1( 4 ) as long ptr = { @l, @ul, v, 0, cptr( long ptr, 5 ) }
dim o2( 1 ) as zstring ptr = { @b, @"abc" }
dim o3 as P1 = ( v, { 0, @l }, cast( integer, @d ) )
dim o4 as P2
sub f3( p as any ptr = @d ) : end sub
f3( )
l = f1( @l )
dim c9 as C1 = C1( @l )
dim c0 as C2 = C2( "a" )
