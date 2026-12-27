' '@s' is where the record is, whatever its own cast answers.
dim shared as wstring * 8 gw : gw = "bc"
dim shared as zstring * 8 gz : gz = "de"
#macro cases( TT, castAs, answer )
type TT
    x as long
    declare operator cast( ) castAs
end type
operator TT.cast( ) castAs
    return answer
end operator
type H##TT
    z as long
    f as TT
    a( 2 ) as TT
end type
sub take##TT( byval p as TT ptr, byref r as const TT, byval q as any ptr )
    print ( p = q ); ( @r = q );
end sub
scope
    dim as TT s, d
    dim as H##TT h
    dim as TT ptr p = @s, q
    dim as any ptr v = @h.a( 1 )
    q = @h.f
    print ( p = varptr( s.x ) ); ( q = varptr( h.f.x ) ); ( v = varptr( h.a( 1 ).x ) ); ( @*p = p ); ( @p[ 1 ] = p + 1 );
    take##TT( @s, s, varptr( s.x ) )
    s.x = 5
    d = *@s
    print d.x; ( @s )->x
end scope
#endmacro
cases( WP, as wstring ptr, @gw )
cases( WR, byref as wstring, gw )
cases( ZP, as zstring ptr, @gz )
cases( ZR, byref as zstring, gz )
cases( AP, as any ptr, @gz )
cases( ST, as string, "zz" )
' the casts themselves still run
dim as WP w1
dim as WR w2
dim as ZP z1
dim as wstring ptr w = w1
dim as string s2 = w2
print str( *w ); " "; s2; " "; *cast( zstring ptr, z1 )
dim as wstring * 9 z = "abc"
w = @z[ 1 ]
print str( *w )
