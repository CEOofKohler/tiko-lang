'' A bitfield given to a byref parameter of a constructor, an operator, a method or a property:
'' fbc 1.10.1's error 58 on every line marked 'no', measured 2026-12-20 -- and 181 for 'z = v.b1'
'' through a constructor. Each one compiled, and the procedure got a copy.
type T
    b1 : 3 as long
    n as uinteger
end type
dim shared v as T

type C
    d as integer
    declare constructor( )
    declare constructor( byref x as uinteger )
    declare constructor( byval a as string, byref x as uinteger )
    declare sub m( byref x as uinteger )
    declare static sub s( byref x as uinteger )
    declare property p( byref x as uinteger ) as long
    declare property w( byref x as const uinteger )
    declare property i( byref x as uinteger, byval y as long )
    declare operator []( byref x as uinteger ) as long
    declare operator +=( byref x as uinteger )
end type
constructor C( )
end constructor
constructor C( byref x as uinteger )
end constructor
constructor C( byval a as string, byref x as uinteger )
end constructor
sub C.m( byref x as uinteger )
end sub
sub C.s( byref x as uinteger )
end sub
property C.p( byref x as uinteger ) as long
    return 1
end property
property C.w( byref x as const uinteger )
end property
property C.i( byref x as uinteger, byval y as long )
end property
operator C.[]( byref x as uinteger ) as long
    return 1
end operator
operator C.+=( byref x as uinteger )
end operator
operator +( byref a as C, byref x as uinteger ) as long
    return 1
end operator

type L
    d as integer
    declare operator let( byref x as uinteger )
end type
operator L.let( byref x as uinteger )
end operator

'' 'let' by value beside a byref constructor: an assignment runs the 'let'.
type M
    d as integer
    declare constructor( )
    declare constructor( byref x as uinteger )
    declare operator let( byval x as uinteger )
end type
constructor M( )
end constructor
constructor M( byref x as uinteger )
end constructor
operator M.let( byval x as uinteger )
end operator

sub TakeC( byval x as C )
end sub
function MakeC( ) as C
    return v.b1                         '' no
end function

dim z1 as C = C( v.b1 )                 '' no
dim z2 as C = v.b1                      '' no
dim z3 as C = (v.b1)                    '' no
dim z4 as C = type<C>( v.b1 )           '' no
dim z5 as C = type( v.b1 )              '' no
dim z6 as C ptr = new C( v.b1 )         '' no
dim z7( 0 ) as C = { v.b1 }             '' no
dim z as C
z = C( "a", v.b1 )                      '' no
z = v.b1                                '' no: no conversion, TKO0738
TakeC( v.b1 )                           '' no
z.m( v.b1 )                             '' no
z.m v.b1                                '' no
C.s( v.b1 )                             '' no
print z.p( v.b1 )                       '' no
z.w = v.b1                              '' no
z.i( v.b1 ) = 1                         '' no
print z[v.b1]                           '' no
z += v.b1                               '' no
print z + v.b1                          '' no
type F
    f1 as C = v.b1                      '' no
    f2 as C = C( v.b1 )                 '' no
    f3 as C = C( v.n )                  '' ok
end type
dim byref r as uinteger = (v.b1)        '' no, as without the parentheses
dim k as L
k = v.b1                                '' no
dim q as M
q = v.b1                                '' ok
z = C( v.n )                            '' ok
z.m( v.n )                              '' ok
