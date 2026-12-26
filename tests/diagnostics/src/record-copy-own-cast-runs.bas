dim shared as long cnt
type T1 : x as long : b as zstring * 4 : declare operator let( s as string ) : declare operator cast( ) as string : end type
operator T1.let( s as string ) : this.x = val( s ) + 100 : end operator
operator T1.cast( ) as string : cnt += 1 : return str( this.x ) : end operator
type T2 : x as long : b as zstring * 4 : t as string : declare operator let( byref s as const string ) : declare operator cast( ) as string : end type
operator T2.let( byref s as const string ) : this.x = val( s ) + 100 : end operator
operator T2.cast( ) as string : cnt += 1 : return str( this.x ) : end operator
type T3 : x as long : b as zstring * 4 : t as string : declare operator let( s as string ) : declare operator cast( ) as string : end type
operator T3.let( s as string ) : this.x = val( s ) + 100 : end operator
operator T3.cast( ) as string : cnt += 1 : return str( this.x ) : end operator
type T4 : x as long : b as zstring * 4 : declare operator let( s as zstring ptr ) : declare operator cast( ) as zstring ptr : end type
operator T4.let( s as zstring ptr ) : this.x = val( *s ) + 100 : end operator
operator T4.cast( ) as zstring ptr : cnt += 1 : return @this.b : end operator
type T5 : x as long : b as zstring * 4 : t as string : declare operator let( s as string ) : declare operator cast( ) byref as zstring : end type
operator T5.let( s as string ) : this.x = val( s ) + 100 : end operator
operator T5.cast( ) byref as zstring : cnt += 1 : return this.b : end operator
type T6 : x as long : b as zstring * 4 : t as string : declare operator let( byref s as const wstring ) : declare operator cast( ) as wstring ptr : end type
operator T6.let( byref s as const wstring ) : this.x = val( s ) + 100 : end operator
operator T6.cast( ) as wstring ptr : cnt += 1 : return @wstr( "7" ) : end operator
type OW : x as long : t as string : declare operator let( byref q as const OW ) : declare operator let( s as string ) : declare operator cast( ) as string : end type
operator OW.let( byref q as const OW ) : this.x = q.x + 1000 : end operator
operator OW.let( s as string ) : this.x = val( s ) + 100 : end operator
operator OW.cast( ) as string : return str( this.x ) : end operator
#macro go( TT )
type D##TT extends TT : declare sub m( ) : end type
type H##TT : f as TT : a( 1 ) as TT : end type
sub cp##TT( byref d as TT, byref q as const TT ) : d = q : end sub
sub pp##TT( byval v as TT ) : print v.x; : end sub
function ff##TT( byref q as const TT ) as TT : return q : end function
function gg##TT( byref q as const TT ) as TT : function = q : end function
scope
    dim as TT s, d : s.x = 5 : cnt = 0
    dim byref as const TT q = s : dim as const TT ptr p = varptr( s )
    cp##TT( d, s ) : print d.x; : d.x = 0 : d = *p : print d.x; : d.x = 0 : d = p[ 0 ] : print d.x;
    dim as TT w = q, z = s : print w.x; z.x; : pp##TT( q ) : pp##TT( s )
    w = ff##TT( s ) : print w.x; : w = gg##TT( s ) : print w.x; : dim as TT r = ff##TT( s ) : print r.x;
    dim as H##TT h, k : h.f.x = 6 : h.a( 1 ).x = 7 : dim byref as const H##TT c = h
    k = c : print k.f.x; k.a( 1 ).x; : k.f = c.a( 1 ) : k.a( 1 ) = c.f : print k.f.x; k.a( 1 ).x;
    dim as D##TT e : e.x = 8 : dim byref as const D##TT g = e : d = g : print d.x; : dim as TT i = g : print i.x;
    dim as TT ptr n = new TT( s ) : print n->x; : delete n
    print cnt
    d = "9" : print d.x
end scope
#endmacro
go( T1 )
go( T2 )
go( T3 )
go( T4 )
go( T5 )
go( T6 )
go( OW )
