'' 'type( a, b )' into every kind of target, over a plain type, one with a destructor, one with a 'let'
'' from another type and one with a constructor. Each value is bracketed by neighbours it must not touch.
dim shared as long dd
type P
    x as long
    y as long
end type
type D
    x as long
    y as long
    declare destructor( )
end type
destructor D( )
    dd += 1
end destructor
type L
    x as long
    y as long
    declare operator let( byval a as long )
end type
operator L.let( byval a as long )
    x = a
end operator
type C
    x as long
    y as long
    declare constructor( )
    declare constructor( byval a as long, byval b as long )
end type
constructor C( )
end constructor
constructor C( byval a as long, byval b as long )
    x = a * 10 : y = b * 10
end constructor

#macro shapes( T )
type H##T
    a as long
    m as T
    b as long
end type
sub byr##T( byref z as T )
    z = type( 7, 8 )
end sub
function rt##T( ) as T
    return type( 9, 10 )
end function
function fn##T( ) as T
    function = type( 11, 12 )
end function
sub df##T( byval z as T = type( 13, 14 ) )
    print z.x; z.y;
end sub
sub run##T( )
    dim as H##T h( 0 to 2 )
    dim as long i = 1
    for j as long = 0 to 2
        h( j ).a = 100 : h( j ).b = 200
    next
    dim as T ptr p = @h( 1 ).m
    *p = type( 1, 2 )             : print h( 1 ).m.x; h( 1 ).m.y;
    p[0] = type( 3, 4 )           : print h( 1 ).m.x; h( 1 ).m.y;
    h( i ).m = type( 5, 6 )       : print h( 1 ).m.x; h( 1 ).m.y;
    byr##T( h( i ).m )            : print h( 1 ).m.x; h( 1 ).m.y;
    h( 1 ).m = rt##T( )           : print h( 1 ).m.x; h( 1 ).m.y;
    h( 1 ).m = fn##T( )           : print h( 1 ).m.x; h( 1 ).m.y;
    df##T( )
    dim byref as T w = h( 1 ).m
    w = type( 15, 16 )            : print h( 1 ).m.x; h( 1 ).m.y;
    with h( 1 )
        .m = type( 17, 18 )
    end with
    print h( 1 ).m.x; h( 1 ).m.y; " |"; h( 0 ).a; h( 0 ).b; h( 1 ).a; h( 1 ).b; h( 2 ).a; h( 2 ).b
end sub
#endmacro
shapes( P )
shapes( D )
shapes( L )
shapes( C )
runP( )
runD( )
runL( )
runC( )
