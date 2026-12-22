dim shared as long v
print *cptr( v ptr, @v )
dim as v a
dim b as v ptr
print peek( v, @v )
print cast( v, 1 )
sub p( byval x as v )
end sub
function g( ) as v
    return 0
end function
type T1
    as v m
    as long f
end type
print *new v
const k = 1
dim as k c
enum
    e1
end enum
dim as e1 d
sub q( byval z as long )
    dim as z w
end sub
namespace N
    dim as long nv
end namespace
dim as N.nv nq
dim as unsigned v uv
type fw as v
dim as fw fq
'' Every line from here is fbc's too.
dim as typeof( v ) ok1
dim as typeof( N.nv ) ok2
type w as short
sub ok( byval w as long )
    dim as w s
    print sizeof( s ); sizeof( *cptr( w ptr, 0 ) ); peek( w, @s )
end sub
type fp as v ptr
dim as fp ok3
print sizeof( v ); len( v ); sizeof( N.nv )
type Box( of T )
    as T x
end type
dim as Box( of long ) T
dim as Box( of w ) bw
