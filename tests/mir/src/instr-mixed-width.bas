'' INSTR and INSTRREV with one wide text and one narrow, in every fixed and var-len kind.
dim as wstring * 12 w = "xab5cab" : dim as wstring * 4 q = "ab" : dim as wstring ptr wp = @w
dim as string * 2 s = "ab" : dim as string * 4 p : p = "ab"      '' "ab  ", which is not in 'w'
dim as zstring * 4 z = "ab" : dim as string v = "ab"
dim as string * 7 h = "xab5cab" : dim as zstring * 8 hz = "xab5cab" : dim as string hv = "xab5cab"
print instr( w, s ); instr( w, p ); instr( w, z ); instr( w, v ); instr( *wp, s ); instr( 3, w, s )
print instr( w, any s ); instr( w, any p ); instr( w, any z ); instr( w, any v ); instr( 4, w, any v )
print instrrev( w, s ); instrrev( w, p ); instrrev( w, z ); instrrev( w, v ); instrrev( w, s, 5 )
print instrrev( w, any s ); instrrev( w, any p ); instrrev( w, any z ); instrrev( w, any v ); instrrev( w, any s, 5 )
print instr( h, q ); instr( hz, q ); instr( hv, wstr( "ab" ) ); instr( h, any q ); instr( hv, any q )
print instrrev( h, q ); instrrev( hz, q ); instrrev( hv, q ); instrrev( h, any q ); instrrev( hv, any q )
'' a narrow expression, evaluated right to left as fbc does
function g( n as int32 ) as string
    print n;
    return "ab"
end function
print instr( w, v & "5" ); instr( w, right( hv, 3 ) ); instr( w, str( 5 ) ); instr( w, "" ); instr( hv & "z", q )
print instr( w, g( 1 ) ); instr( g( 2 ), wstr( g( 3 ) ) )
if instr( w, s ) then print "found"
