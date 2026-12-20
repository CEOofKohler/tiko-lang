'' 'p[ Advance( ) ]', where Advance moves p. fbc 1.10.1 reads p after the call, and before it
'' under -exx, where the null check of p is made first. tiko follows it in each mode.
dim shared v( 0 to 5 ) as long = { 10, 11, 12, 13, 14, 15 }
dim shared p as long ptr
function Advance( ) as long
    p += 3
    return 1
end function
p = @v( 0 ) : print "read"; p[ Advance( ) ]
p = @v( 0 ) : p[ Advance( ) ] = 99 : print "write"; v( 1 ); v( 4 )
