type T : x as long : y as long : p as long ptr : q as T ptr : end type
dim shared as long k
dim shared byref s0 as long = cptr( T ptr, 0 )->p[ 1 ]
dim shared byref s1 as long = *cptr( T ptr, 0 )->p
dim shared byref s2 as long = cptr( T ptr, 0 )->q->y
sub s( n as long )
    static byref a as long = cptr( T ptr, 0 )->p[ 1 ]
    static byref b as long = *cptr( T ptr, 0 )->p
    static byref c as long = cptr( T ptr, 0 )[ n ].y
    static byref d as long = *( cptr( long ptr, 0 ) + n )
    static byref e as long = *( cptr( long ptr, 0 ) + k )
end sub
s( 1 )
