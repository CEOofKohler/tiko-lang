'' 'cast( boolean, v )' asks whether v is zero, whatever its low byte holds.
#macro sh( n, v )
    b = cast( boolean, v )
    print n; " "; b; " "; cbool( v ); " "; iif( cast( boolean, v ), "yes", "no" ); cint( cast( boolean, v ) )
#endmacro
dim as boolean b
dim as long n = 256
sh( "256", n )
n = 0
sh( "0", n )
n = 5
sh( "5", n )
dim as double d = 0.25
sh( "quarter", d )
d = 0
sh( "zero", d )
dim as ulongint big = 1ull shl 40
sh( "big", big )
dim as ulong flags = &h180
print "bit "; cast( boolean, flags and &h100 )
b = cast( boolean, n )
print "boolean "; cast( boolean, b ); cint( cast( boolean, b ) )
