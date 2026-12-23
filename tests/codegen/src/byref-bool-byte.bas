sub o1 overload( byref b as byte ) : print "byte"; b : b = 7 : end sub
sub o1( byref b as string ) : print "str" : end sub
sub o2 overload( byref b as boolean ) : print "bool"; b : b = false : end sub
sub o2( byref b as string ) : print "str" : end sub
sub o3 overload( byref b as byte ) : print "byte"; b : end sub
sub o3( byref b as long ) : print "long"; b : end sub
dim as boolean k = true
dim as byte y = 5
o1 k : o2 y : print k; y
o3 k
type T
	as long v
	declare constructor( byref b as byte )
	declare sub m( byref b as ubyte )
	declare function g( byref b as boolean ) as long
end type
constructor T( byref b as byte ) : v = b : b = 9 : end constructor
sub T.m( byref b as ubyte ) : print "m"; b : b = 9 : end sub
function T.g( byref b as boolean ) as long : print "g"; b; : b = false : return 3 : end function
sub sb( byref b as byte ) : print "sb"; b : b = 9 : end sub
sub sk( byref b as boolean ) : print "sk"; b : b = false : end sub
dim as T t1 = T( k ) : print t1.v; k
dim as T ptr t2 = new T( k ) : print t2->v; k : delete t2
t1.m( k ) : print k
print t1.g( y ); y
sb( k ) : sb k : print k
sk( y ) : sk y : print y
sb( y ) : print y
sk( k ) : print k
