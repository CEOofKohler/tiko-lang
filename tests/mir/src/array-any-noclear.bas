'' 'dim a( 0 to n ) as T = any' LEAVES THE ELEMENTS AS THE ALLOCATOR GAVE THEM, and the request
'' belongs to the DECLARATION: every later REDIM and REDIM PRESERVE of the array, wherever it is
'' written, leaves them too. Measured on fbc 1.10.1 over each shape below: argument 3 of
'' fb_ArrayRedimEx is 0, where an array without the 'any' has -1.
''
'' tiko emitted -1 for all of them, so an output buffer about to be overwritten was zeroed first,
'' and it refused the two with no bounds (TKO0612), which fbc takes.
type C
    as ubyte f( any ) = any
    as ubyte g( any )
end type

dim shared as ubyte s( any ) = any

sub Grow( byval n as integer, byref v as C )
    dim as ubyte a( 0 to n ) = any
    dim as string * 4 t( 0 to n ) = any
    dim b( ) as ubyte = any
    redim b( 0 to n )
    redim preserve b( 0 to n * 2 )
    redim preserve s( 0 to n )
    redim v.f( 0 to n )

    '' Cleared, as before: not declared 'any'.
    dim as ubyte z( 0 to n )
    redim v.g( 0 to n )
end sub

dim as C v
Grow( 3, v )
