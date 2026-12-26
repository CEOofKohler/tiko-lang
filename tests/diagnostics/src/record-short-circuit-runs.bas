type T
    as long x
    declare operator cast( ) as long
    declare operator let( byval r as long )
end type
operator T.cast( ) as long : return this.x : end operator
operator T.let( byval r as long ) : this.x = r : end operator
type Dbl
    as double x
    declare operator cast( ) as double
    declare operator let( byval r as double )
end type
operator Dbl.cast( ) as double : return this.x : end operator
operator Dbl.let( byval r as double ) : this.x = r : end operator
dim shared as long calls
function g( ) as long : calls += 1 : return 4 : end function
function i( ) as long : calls += 1 : return 1 : end function
dim as T a, b( 2 )
a andalso= g( ) : print a.x; calls
a orelse= g( ) : print a.x; calls
a orelse= g( ) : print a.x; calls
a andalso= g( ) : print a.x; calls
b( 1 ).x = 3 : calls = 0
b( i( ) ) andalso= 1 : print b( 1 ).x; calls
b( 0 ) orelse= b( 1 ) : print b( 0 ).x
dim as T ptr p = @b( 1 )
*p andalso= 0 : print p->x
dim as Dbl e : e.x = 0.5
e andalso= 0.25 : print e.x
e.x = 0 : e andalso= 3 : print e.x
'' a number takes one
dim as long n = 5
n andalso= a : print n
n orelse= b( 2 ) : print n
