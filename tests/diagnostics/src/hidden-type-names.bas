type C
    as long a
end type
namespace N
    dim shared as long z
end namespace
dim as N q1
dim as N ptr q2
sub p1( byval a as N ) : end sub
print sizeof( N )
type F : as N x : end type
type D
    as C C
    as C again
    declare sub m( )
end type
sub D.m( )
    dim as C v
    dim as any ptr p = cptr( C ptr, 0 )
end sub
type B extends D
    as C third
end type
namespace M
    dim shared as C before
    dim shared as short C
    dim shared as C after
    sub s( byval x as C ) : end sub
    dim shared as ..C dotted
end namespace
sub locals( byval C as long )
    dim as C v
end sub
dim as C fine
type Big
    as long a
end type
dim shared as short Big
sub usesBig( )
    dim as Big v
end sub
dim shared as long y
dim shared as string st
namespace O
    sub s( )
        for .y = 1 to 2 : next
    end sub
end namespace
for .st = 1 to 2 : next
sub k1( )
    scope
        const k = 1
    end scope
    print .k
end sub
