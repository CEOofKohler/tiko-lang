type T
    as long a
    declare constructor( )
    declare constructor( byval i as integer )
    declare destructor( )
end type
type c1 as sub cdecl( byref as T, byval as integer )
type c2 as sub cdecl( byref as T )
#if typeof( c1 ) = typeof( procptr( T.constructor, sub( byval as integer ) ) )
#print sig same
#endif
#if typeof( c2 ) = typeof( procptr( T.destructor ) )
#print dtor same
#endif
