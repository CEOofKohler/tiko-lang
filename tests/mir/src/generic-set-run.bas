function G( of T )( byref x as T ) as string : return "T" : end function
function G( of T )( byval x as T ptr ) as string : return "T ptr" : end function
function G( of T )( byref x as T, byref y as T ) as string : return "T,T" : end function
function G( byval x as int32 ) as string : return "int32" : end function
function Sum( of T as Integral )( byval a as T ) as string : return "integral" : end function
function Sum( of T as Floating )( byval a as T, byval b as T = 0 ) as string : return "floating" : end function
dim as int32 a = 1, b = 2
dim as int64 l = 5
dim as float64 d = 1.5
print G( a ); " | "; G( @a ); " | "; G( a, b ); " | "; G( l ); " | "; G( @l )
print Sum( l ); " | "; Sum( d )
print G( of int64 )( l )
function G2( of T )( byref x as T ) as string : return "one " & str( x ) : end function
function G2( of T )( byref x as T, byref y as T ) as string : return "two " & str( x + y ) : end function
function K2_( of T )( byref x as T ) as string : return "K1" : end function
function K2_( of T, U )( byref x as T ) as string : return "K2 " & str( sizeof( U ) ) : end function
dim as int64 l2 = 5
print G2( l2 ); " | "; G2( l2, l )
print K2_( of int64 )( l2 ); " | "; K2_( of int64, int16 )( l2 )
function Kd( of T as Integral )( byval a as T ) as string : return "kd integral" : end function
function Kd( of T as Floating )( byval a as T ) as string : return "kd floating" : end function
print Kd( l2 ); " | "; Kd( 2.5 )
