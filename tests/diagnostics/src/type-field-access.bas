'' A FIELD NAMED THROUGH ITS TYPE -- fbc's error 209, "Illegal non-static member access", and 214 for a
'' property (fbc 1.10.1). tiko used a default-constructed temporary, so a write was lost and a read gave
'' the default. Lines 29 to 42 are refused, 44 on accepted.
type Inner
    h as integer
    declare sub Hit( )
end type
sub Inner.Hit( )
end sub
type T
    a as Inner
    n as integer = 4
    static s as integer
    const K = 9
    declare constructor( )
    declare property P( ) as integer
    declare property P( byval v as integer )
    declare sub M( )
end type
dim T.s as integer
constructor T( )
end constructor
property T.P( ) as integer
    return n
end property
property T.P( byval v as integer )
end property
sub T.M( )
    T.n = 1
end sub
type Al as T
T.n = 7
print T.n
T.n += 1
T.a.h = 1
T.a.Hit( )
print @T.n
print Al.n
print len( (T.n) )
print str( T.n )
T.P = 3
print T.P

T.s = T.K
print T.s
print len( T.n ), sizeof( T.a.h ), offsetof( T, n )
dim as typeof( T.n ) x = 2
print x, (T).n, T( ).n
with T
    .n += 3
    print .n
end with
dim as any ptr q = procptr( T.M )
q = procptr( T.P )
q = @T.P
q = @T.P( )
