type I : a as long : b as long : end type
type T : x as long : y as long : in as I : ar( 3 ) as long : end type
dim shared as long n( 5 ) = { 0, 1, 2, 3, 4, 5 }
dim shared byref m as long = cptr( T ptr, 0 )->y
dim shared byref m2 as long = *( cptr( long ptr, @n( 0 ) ) + 2 )
sub s( )
    static byref a as long = cptr( T ptr, 0 )->y
    static byref b as long = cptr( T ptr, 0 )->in.b
    static byref c as long = cptr( T ptr, 0 )->ar( 2 )
    static byref d as long = cptr( T ptr, 0 )[ 1 ].y
    static byref e as long = *( cptr( long ptr, 0 ) + 2 )
    static byref f as long = *( cptr( long ptr, 16 ) - 2 )
    static byref g as long = *( 2 + cast( long ptr, 0 ) )
    print cast( integer, @a ); cast( integer, @b ); cast( integer, @c ); cast( integer, @d ); cast( integer, @e ); cast( integer, @f ); cast( integer, @g )
    @a = @n( 3 ) : a += 10
end sub
s( )
print n( 3 ); cast( integer, @m ); m2
