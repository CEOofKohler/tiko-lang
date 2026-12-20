'' A '{ ... }' list on a field that is no array (fbc's 63), in 'type<T>( ... )', 'dim ... = ( ... )' and
'' 'new T( ... )'.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type P : x as long : y as long : end type
type VV : v as V : t as long : end type
type DV extends V : q as long : end type
type AN : m( 0 to 1 ) as N : z as long : end type
type UA : union : i as long : f( 0 to 1 ) as long : end union : t as long : end type
type FZ : s as zstring * 8 : fx( 0 to 1 ) as long : end type
dim shared k as long = 6
dim shared w as V = ( 1, ( 2, 3 ), { 4, 5 }, 6 )
sub Take( byref z as V ) : end sub
sub Bad( )
    dim a1 as V = type<V>( 1, { 2, k }, { k, 4 }, 9 )
    dim a2 as V = type<V>( { 1 }, ( 2, k ), { k, 4 }, 9 )
    dim a3 as V = ( 1, { 2, k }, { k, 4 }, 9 )
    dim a4 as V = ( 1, ( { 2 }, k ), { k, 4 }, 9 )
    dim a5 as V = ( 1, ( 2, k ), { k, 4 }, { 9 } )
    dim b1 as V ptr = new V( 1, { 2, k }, { k, 4 }, 9 )
    dim b2 as P ptr = new P( { 1 }, 2 )
    dim b3 as P ptr = new P( 1, { 2 } )
    dim c1 as VV = ( w, { 7 } )
    dim c2 as DV = ( w, { 7 } )
    dim c3 as AN = ( { { 1, 2 }, ( 3, 4 ) }, 5 )
    dim c4 as UA = ( { 1, k }, 5 )
    dim c5 as FZ = ( { "abc" }, { k, 4 } )
    dim c6( 0 to 1 ) as V = { w, ( 1, { 2, k }, { k, 4 }, 9 ) }
    var c7 = type<V>( 1, { 2, k }, { k, 4 }, 9 )
    c7 = type<V>( 1, { 2, k }, { k, 4 }, 9 )
    Take( type<V>( 1, { 2, k }, { k, 4 }, 9 ) )
end sub
