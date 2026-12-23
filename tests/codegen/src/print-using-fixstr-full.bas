'' PRINT USING of a 'string * N' stops at its length: it has no terminator, and the bytes after
'' it were printed too. 'after' makes what follows the field known.
type T field = 1
    as string * 8 f
    as ubyte after( 0 to 3 )
end type
dim as T x
x.f = "fixed"
x.after( 0 ) = asc( "X" )
x.after( 1 ) = asc( "Y" )
print using "[&]"; x.f
print using "[\          \]"; x.f
print using "[&]"; "a" & chr( 0 ) & "b"
print using "[&]"; ""
