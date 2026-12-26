'' '__function__' in each kind of member, through a constant, and measured. fbc 1.20 and 1.10.1 agree.
type T
    n as long
    declare constructor( )
    declare constructor( byval a as long )
    declare destructor( )
    declare operator let( byval a as long )
    declare operator cast( ) as long
    declare operator +=( byval a as long )
    declare operator @( ) as T ptr
    declare operator [ ]( byval i as long ) as long
    declare property P( ) as long
    declare property P( byval a as long )
    declare static sub S( )
    declare operator for( )
    declare operator step( )
    declare operator next( byref e as T ) as integer
    declare operator new( byval n as uinteger ) as any ptr
    declare operator delete( byval pp as any ptr )
end type
constructor T( ) : print __function__ : end constructor
constructor T( byval a as long ) : print __function__ : end constructor
destructor T( ) : print __function__ : end destructor
operator T.let( byval a as long ) : print __function__ : end operator
operator T.cast( ) as long : print __function__ : return 1 : end operator
operator T.+=( byval a as long ) : print __function__ : end operator
operator T.@( ) as T ptr : print __function__ : return 0 : end operator
operator T.[]( byval i as long ) as long : print __function__ : return 1 : end operator
property T.P( ) as long : print __function__ : return 1 : end property
property T.P( byval a as long ) : print __function__ : end property
sub T.S( ) : print __function__ : end sub
operator T.for( ) : print __function__ : end operator
operator T.step( ) : print __function__ : n += 1 : end operator
operator T.next( byref e as T ) as integer : print __function__ : return n < 1 : end operator
operator T.new( byval n as uinteger ) as any ptr : print __function__ : return allocate( n ) : end operator
operator T.delete( byval pp as any ptr ) : print __function__ : deallocate pp : end operator
operator +( byref a as T, byref b as T ) as long : print __function__ : return 1 : end operator
operator -( byref a as T ) as long : print __function__ : return 1 : end operator
operator len( byref a as T ) as integer : print __function__ : return 1 : end operator
operator =( byref a as T, byref b as T ) as long : print __function__ : return 1 : end operator
sub Startup( ) constructor : print __function__ : end sub
namespace N : sub q : print __function__ : end sub
operator *( byref a as T, byref b as T ) as long : print __function__ : return 1 : end operator
end namespace
scope
    dim as T a, b = 5
    a = 5 : a += 1 : print clng( a ); a[1]; a.P : a.P = 2 : T.S( )
    print @a
    print a + b; -a; len( a ); a = b
    N.q( )
    dim as T ptr p = new T : delete p
    for i as T = 1 to b : next
end scope
using N
dim as T c, d : print c * d
print __function__
