sub f overload( byval a as string ) : end sub
sub f( byval a as const long ) : end sub
sub one( byval a as const long ) : end sub
dim p as any ptr
p = procptr( f, sub( byval as long ) )
p = procptr( one, sub( byval as long ) )
p = procptr( cls, sub( byval as long ) )
