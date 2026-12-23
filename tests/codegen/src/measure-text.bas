'' 'sizeof' OF TEXT: a constant one is (characters + 1) * the character's bytes, wide as a whole for
'' one wide part; a run-time one is a STRING's descriptor, and 0 where it is wide. The same in a
'' 'const' as at run time.
#macro Both( n, x )
    scope
        const S_ = sizeof( x ), L_ = len( x )
        print n; sizeof( x ); len( x ); iif( (S_ = sizeof( x )) and (L_ = len( x )), "", " differs" )
    end scope
#endmacro
#macro Size( n, x )
    scope
        const S_ = sizeof( x )
        print n; sizeof( x ); iif( S_ = sizeof( x ), "", " differs" )
    end scope
#endmacro
const KI = 7, KD = 1.25, KS = "abc", KS2 = "abc" & 5, KW = "abc" & wchr( 65 ), KB = str( true )
enum E
    k = 10
end enum
dim shared v as long = 3, s as string, w as wstring * 9, z as zstring * 9
s = "ab" : w = "cd" : z = "ef"

Both( "literal", "ab" )
Both( "number", "a" & 5 )
Both( "numbers", 5 & 6 )
Both( "minus", "a" & -1 )
Both( "float", "a" & 1.5 )
Both( "named", "a" & KI & KD )
Both( "enum", "a" & k )
Both( "compare", "a" & (1 = 1) )
Both( "bool", str( true ) )
Both( "bool&", "a" & false )
Both( "single", str( 0.1f ) )
Both( "ubyte", str( cubyte( 300 ) ) )
Both( "chr", chr( 65, 66 ) )
Both( "const", KS )
Both( "const&", KS2 & "x" )
Both( "escape", !"a\n\065" )
Both( "str&", str( KD ) & str( KI ) )
Size( "wchr", wchr( 65 ) )
Size( "wide&", "a" & wchr( 66 ) )
Size( "wideconst", KW )
Size( "wstr", wstr( 1.5 ) )
Size( "wstr true", wstr( true ) )
Size( "nul", chr( 65, 0 ) )
Size( "wide nul", wchr( 0 ) )
Size( "run", s & "a" )
Size( "run num", "a" & v )
Size( "left", left( "abc", 2 ) )
Size( "vars", s )
Size( "zvar", z )
Size( "wvar", w )
Size( "wide run", wstr( v ) )
Size( "wide run&", w & "a" )
Size( "wide left", left( w, 1 ) )
const LW = len( wstr( "A" ) & wstr( !"\0b" ) )
print "wide cut"; LW; len( wstr( "A" ) & wstr( !"\0b" ) ); len( wchr( 65 ) & wchr( 0 ) & "b" ); len( "A" & !"\0b" )
print KB; " "; "[" & KB & "]"
