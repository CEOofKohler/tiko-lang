'' A '( a, b )' list, a 'type( a, b )' and a tuple value where an ordinary type is wanted. Each marked
'' line is refused by fbc 1.10.1 and 1.20 with the error it names.
type Plain
    x as long
    y as long
end type
type Def
    x as long
    y as long = -1
end type
type Cn
    k as long
    declare constructor( )
end type
constructor Cn( )
end constructor
type HasCn
    x as long
    c as Cn
end type
type Bs
    x as long = 2
end type
type Dv extends Bs
    y as long
end type
type Ct
    x as long
    y as long
    declare constructor( )
    declare constructor( byval a as long, byval b as long )
end type
constructor Ct( )
end constructor
constructor Ct( byval a as long, byval b as long )
end constructor
type Lt
    x as long
    y as long
    declare operator let( byval a as long )
end type
operator Lt.let( byval a as long )
end operator
type Hold
    p as Plain
    d as Def
end type
sub takeP( byref z as const Plain )
end sub
sub takeD( byval z as Def )
end sub

dim as Plain p
dim as Def d
dim as HasCn h
dim as Dv v
dim as Ct c
dim as Lt l
dim as Hold o
dim as Def a( 0 to 1 )
dim as Def ptr pd = @d
dim as long k = 1
d = ( 1, 2 )                    '' 63: 7
d = ( k, 2 )                    '' 64: 7
d = type( 1, 2 )                '' 65: 7
d = type<Def>( 1, 2 )           '' 66: 7
o.d = ( 1, 2 )                  '' 67: 7
a( k ) = ( 1, 2 )               '' 68: 7
*pd = type( 1, 2 )              '' 69: 7
with o
    .d = ( 1, 2 )               '' 71: 7
end with
h = ( 1, 2 )                    '' 73: 7
h = type( 1, 2 )                '' 74: 99
v = type( 1, 2 )                '' 75: 99
p = ( 1, 2 )                    '' 76: 7
c = ( 1, 2 )                    '' 77: 7
l = ( 1, 2 )                    '' 78: 7
takeP( ( 1, 2 ) )               '' 79: 7
takeD( type( 1, 2 ) )           '' 80: 7
function rp( ) as Plain
    return ( 1, 2 )             '' 82: 7
end function
function rf( ) as Plain
    function = ( 1, 2 )         '' 85: 7
end function
function rd( ) as Def
    return type( 1, 2 )         '' 88: 7
end function
sub dflt( byval z as Def = type( 1, 2 ) )   '' 90: 7
end sub
dim as Def e( 0 to 0 ) = { ( 1, 2 ) }       '' 92: 7
'' 1.20 only: a tuple's value.
dim as (long, long) t = ( 1, 2 )
p = t                           '' 95: 181
dim as Plain w = t              '' 96: 24
'' Taken: the variable's own list, the type's own literal, a constructor call, tuples.
dim as Plain q = ( 1, 2 )
p = type( 1, 2 )
p = type<Plain>( 1, 2 )
c = type( 1, 2 )
c = type<Ct>( 1, 2 )
l = type( 1, 2 )
t = ( 3, 4 )
(k, p.x) = (p.x, k)
