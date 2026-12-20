'' An object in a field list that nothing converts to the field it stands for. Its bytes were copied
'' into the field. A line marked with a number is that error to fbc 1.10.1; the others it takes.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type P : x as long : y as long : end type
type DN extends N : end type
type AN : m( 0 to 1 ) as N : z as long : end type
type Cs : c as long : declare operator cast( ) as long : end type
operator Cs.cast( ) as long : return c : end operator
type Cn : c as long : declare operator cast( ) as N : end type
operator Cn.cast( ) as N : return type<N>( c, c + 1 ) : end operator
type Dc extends Cn : w as long : end type
type D extends V : declare constructor( ) : end type
dim shared as P pp
dim shared as DN dn1
dim shared as Dc dc1
dim shared as Cs cs1
dim shared as Cn cn1
constructor D( )
    base( 1, pp )                                   '' 24
end constructor

dim as V a1 = ( 1, pp )                             '' 24
dim as V a2 = type<V>( 1, dn1 )                     '' 24: a field takes no derived object
dim as V ptr a3 = new V( 1, dc1 )                   '' 24: nor an inherited cast
dim as V a4 = ( 1, ( 2, 3 ), { 4 }, cn1 )           '' 24: an N, for a long
dim as V a5 = ( 1, ( 2, pp ) )                      '' 24
dim as N a6( 0 to 1 ) = { cs1, cn1 }                '' 24: a variable's array takes whole elements
dim as AN a7 = ( { cn1, pp }, 7 )                   '' 7
dim as N b1( 0 to 1 ) = { dn1, cn1 }
dim as AN b2 = ( { dn1, cn1 }, 7 )
dim as V b3 = ( 1, cs1, 5, { 1, 2 }, cs1 )
dim as N b4 = ( dn1 )
