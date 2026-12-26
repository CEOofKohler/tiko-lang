'' The operators whose name fbc spells its own way.
namespace N
type U
    n as long
    declare operator -=( byval a as long )
    declare operator *=( byval a as long )
    declare operator \=( byval a as long )
    declare operator mod=( byval a as long )
    declare operator shl=( byval a as long )
    declare operator and=( byval a as long )
    declare operator &=( byval a as long )
    declare operator ^=( byval a as long )
    declare operator /=( byval a as long )
    declare operator new[]( byval n as uinteger ) as any ptr
    declare operator delete[]( byval pp as any ptr )
end type
operator U.-=( byval a as long ) : print __function__ : end operator
operator U.*=( byval a as long ) : print __function__ : end operator
operator U.\=( byval a as long ) : print __function__ : end operator
operator U.mod=( byval a as long ) : print __function__ : end operator
operator U.shl=( byval a as long ) : print __function__ : end operator
operator U.and=( byval a as long ) : print __function__ : end operator
operator U.&=( byval a as long ) : print __function__ : end operator
operator U.^=( byval a as long ) : print __function__ : end operator
operator U./=( byval a as long ) : print __function__ : end operator
operator U.new[]( byval n as uinteger ) as any ptr : print __function__ : return allocate( n ) : end operator
operator U.delete[]( byval pp as any ptr ) : print __function__ : deallocate pp : end operator
end namespace
type V : n as long : end type
operator not( byref a as V ) as long : print __function__ : return 1 : end operator
operator mod( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator and( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator shl( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator <>( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator >=( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator &( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator abs( byref a as V ) as long : print __function__ : return 1 : end operator
operator sgn( byref a as V ) as long : print __function__ : return 1 : end operator
operator *( byref a as V ) as long : print __function__ : return 1 : end operator
operator \( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator imp( byref a as V, byref b as V ) as long : print __function__ : return 1 : end operator
operator ->( byref a as V ) as N.U : print __function__ : return type<N.U>( 1 ) : end operator
dim as N.U u
u -= 1 : u *= 1 : u \= 1 : u mod= 1 : u shl= 1 : u and= 1 : u &= 1 : u ^= 1 : u /= 1
dim as N.U ptr p = new N.U[2] : delete[] p
dim as V a, b
print not a : print a mod b : print a and b : print a shl b : print a <> b : print a >= b : print a & b
print abs( a ) : print sgn( a ) : print *a : print a \ b : print a imp b : print a->n
