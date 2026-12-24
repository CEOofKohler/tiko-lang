type M : z as long : declare sub g( byref x as long ) : declare sub p( byval x as long ptr ) : end type
sub M.g( byref x as long ) : x = 1 : end sub
sub M.p( byval x as long ptr ) : end sub
type NC : z as short : declare operator cast( ) byref as short : end type
operator NC.cast( ) byref as short : return z : end operator
sub tg( byref x as long ) : x = 1 : end sub
sub tb( byref x as boolean ) : x = true : end sub
sub td( byref x as double ) : x = 1 : end sub
sub tp( byval x as long ptr ) : end sub
sub ov overload( byref x as long ) : end sub
sub ov( byval x as string ) : end sub
sub two overload( byval a as long, byval b as long ) : end sub
sub two( byval a as string, byval b as string ) : end sub
dim shared as short s( 0 to 1 ) : dim shared as long l, la( 0 to 1 ) : dim shared as longint li : dim shared as ulong ul
dim shared as double d : dim shared as boolean bo : dim shared as byte by : dim shared as M m1 : dim shared as NC nc1
tg s( 0 )
tg( s( 0 ) )
tg bo
tg li
tb l
td l
m1.g s( 0 )
ov s( 0 )
tg nc1
dim as sub( byref x as long ) pv = @tg : pv( s( 0 ) )
tp l
tp( l )
tp d
m1.p l
two , 1
two( 1, )
tg l : tg ul : tg la( 1 ) : tg 5 : tg l + 1 : tg s( 0 ) + 1 : tb by : td 1 : ov 5 : ov "a" : tp 0 : tp @l : tp varptr( l )
