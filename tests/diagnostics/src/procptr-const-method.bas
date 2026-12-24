'' See ../procptr-const-method.test.
type T
	as long v
	declare const sub m( )
	declare sub n( )
	declare const function f( ) as integer
end type
sub T.m( ) : end sub
sub T.n( ) : end sub
function T.f( ) as integer : return 1 : end function
type CS as sub( byref as const T )
sub tk( byval p as sub( byref as const T ) ) : end sub
dim as sub( byref as const T ) q = procptr( T.m )
q = @T.m
dim as CS q2 = @T.m
dim as function( byref as const T ) as integer q3 = procptr( T.f )
dim as sub( byref as T ) q4 = procptr( T.m )
tk( procptr( T.m ) )
tk @T.m
q = procptr( T.n )
tk( @T.n )
