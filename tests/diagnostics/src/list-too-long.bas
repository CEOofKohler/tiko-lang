'' Lists longer than what they fill (fbc's 65, 7 and 67), in 'type<T>( ... )', 'dim ... = ( ... )' and
'' 'new T( ... )'.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type P : x as long : y as long : end type
dim shared k as long = 6
dim shared w as V = ( 1, ( 2, 3 ), { 4, 5 }, 6 )
sub Bad( )
    dim d1 as V = type<V>( 1, ( 2, k ), { k, 4, 5 }, 9 )
    dim d2 as V = ( 1, ( 2, k, 7 ), { k, 4 }, 9 )
    dim d3 as V ptr = new V( 1, ( 2, k ), { k, 4 }, 9, 10 )
    dim d4 as P ptr = new P( 1, 2, 3 )
    dim d5 as P = ( 1, 2, 3 )
    dim d6 as P = ( 1, ( 2, 3 ) )
    dim d7( 0 to 1 ) as V = { w, ( 1, ( 2, k ), { k, 4 }, 9, 10 ) }
    d1 = type<V>( 1, ( 2, k ), { k, 4 }, 9, 10 )
end sub
