type P1 extends object : i as integer : end type
function F( ) as const P1 ptr : return 0 : end function
dim as P1 o
dim as P1 ptr p = @o
dim as const P1 ptr co = @o
*cptr( const P1 ptr, p ) = 123
*F( ) = 123
*co = 123
co[0] = 123
*co = "a"
*co = *p
peek( const P1, p ) = 123
*p = 123
