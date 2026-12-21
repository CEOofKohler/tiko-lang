'' A field list judged by the type it fills, where tiko judged none: an untyped 'type( ... )' in an
'' assignment, a parameter default, 'new T( )' and a value for a dynamic array. Each line is refused
'' alone by fbc 1.10.1.
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type T0 : x as long : end type
type TD : d( any ) as long : end type
type TD2 : x as long : d( any ) as long : end type
dim shared k as long = 6
sub f1( byval z as V = ( 1, { 2, k }, { 4, 5 }, 6 ) ) : end sub
sub f2( byval z as V = ( 1, ( 2, 3 ), { 4, 5 }, 6, 7 ) ) : end sub
sub f3( byref z as V = ( 1, ( 2, 3 ), { 4, 5, 6 } ) ) : end sub
sub Bad( )
    dim x as V
    x = type( 1, { 2, k }, { k, 4 }, 9 )
    x = type( 1, ( 2, k ), { k, 4 }, 9, 10 )
    dim p0 as T0 ptr = new T0( )
    dim p1 as TD ptr = new TD( 0 )
    dim p2 as TD2 ptr = new TD2( 1, 2 )
    dim d1 as TD = type<TD>( 0 )
    dim d2 as TD = ( 0 )
end sub
'' Legal, and left alone:
sub Good( byval z as V = ( 1, ( 2, 3 ), { 4, 5 }, 6 ) )
    dim x as V
    x = type( 1, ( 2, k ), { k, 4 }, 9 )
    dim p0 as T0 ptr = new T0
    dim p1 as TD ptr = new TD( )
end sub
