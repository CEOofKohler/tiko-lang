'' A SUB has no size, and a FUNCTION's bare name is a call without its arguments: fbc's 17 and 1.
declare sub F0( )
declare function F1( byval a as long ) as short
declare function F2( ) as short
declare function F3( byval a as long = 1 ) as short
enum E
    k = sizeof( F0 )
end enum
print sizeof( F0 )
print len( (F0) )
dim a as long = len( F0( ) )
const C = sizeof( F0 )
type G
    f( sizeof( F0 ) ) as byte
end type
#assert sizeof( F0 ) = 0
print sizeof( F1 )
dim shared b as long = len( F1 )
type H
    f( sizeof( F1 ) ) as byte
end type
'' Fine.
print sizeof( F2 ); len( F3 ); sizeof( F1( 1 ) ); sizeof( F2( ) ); sizeof( @F0 ); sizeof( procptr( F1 ) )
