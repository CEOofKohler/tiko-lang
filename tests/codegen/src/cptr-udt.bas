'' 'cptr( P1, v )' to a UDT from the type itself, a type that extends it, and one that casts to it.
type P1 : as long a, b : declare function sum( ) as long : end type
function P1.sum( ) as long : return a + b : end function
type D1 extends P1 : as long c : end type
type Q1 : as long z : declare operator cast( ) as P1 : end type
operator Q1.cast( ) as P1 : return type<P1>( z, z + 1 ) : end operator
sub bump( byref p as P1 ) : p.a += 10 : end sub
function mk( ) as D1 : dim as D1 d : d.a = 7 : d.b = 8 : return d : end function
dim as P1 p = ( 1, 2 )
dim as D1 d : d.a = 3 : d.b = 4 : d.c = 5
dim as Q1 q : q.z = 20
dim as P1 r
print cptr( P1, p ).b; cptr( P1, d ).b; cptr( P1, q ).b; cptr( P1, mk( ) ).b
print cptr( P1, d ).sum( ); sizeof( cptr( P1, d ) )
print @cptr( P1, d ) = @d
bump cptr( P1, d ) : print d.a
r = cptr( P1, d ) : print r.a; r.b
r = cptr( P1, q ) : print r.a; r.b
cptr( P1, d ).b = 9 : print d.b
with cptr( P1, d ) : print .a; .b : end with
