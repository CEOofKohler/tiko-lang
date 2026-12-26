type T : as long x, y : end type
dim shared as long a = 7, b = 8, arr( 3 ) = { 1, 2, 3, 4 }
dim shared as T rec = ( 5, 6 )
dim shared as string s : s = "text"
dim shared byref m as long = *cptr( long ptr, 0 )
dim shared byref m2 as long = *cptr( long ptr, @b )
sub f( byval p as long ptr )
    static byref r as long = *cptr( long ptr, 0 )
    if p then @r = p
    print @r = 0;
    if @r then print r; : r += 1
    print
end sub
sub g( )
    static byref c as long = *cast( long ptr, 16 )
    static byref v as long = *@a
    static byref vp as long = *varptr( a )
    static byref e as long = *( @arr( 1 ) + 1 )
    static byref k as long = *iif( 1, @a, @b )
    static byref t as T = *cptr( T ptr, @rec )
    static byref st as string = *cptr( string ptr, 0 )
    static byref z as zstring = *cptr( zstring ptr, 0 )
    print cast( integer, @c ); v; vp; e; k; t.y; @st = 0; @z = 0
    @st = @s : print st
end sub
f( 0 ) : f( @a ) : f( 0 ) : print a
g( )
print @m = 0; m2 : @m = @a : m = 20 : print a
