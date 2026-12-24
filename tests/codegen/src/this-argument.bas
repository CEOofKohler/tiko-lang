'' 'this' as an argument is its object, in 'f( this )', 'f this' and through a pointer.
type A
    n as long
    declare sub q( )
end type
type T
    t as long
    declare constructor( byval x as A )
    declare constructor( )
end type
constructor T( ) : end constructor
constructor T( byval x as A ) : t = x.n * 10 : end constructor
type V : n as long : declare operator cast( ) as long : declare operator cast( ) as string : declare sub q( ) : end type
operator V.cast( ) as long : return n : end operator
operator V.cast( ) as string : return "v" & n : end operator
sub g( byref w as A ) : w.n += 1 : end sub
sub gc( byref w as const A ) : print "gc"; w.n : end sub
sub gv( byval w as A ) : print "gv"; w.n : end sub
sub g2 overload( byref w as A ) : print "g2A"; w.n : end sub
sub g2( byref w as string ) : print "g2s" : end sub
sub tt( byval x as T ) : print "tt"; x.t : end sub
sub tr( byref x as const T ) : print "tr"; x.t : end sub
sub l( byval x as long ) : print "l"; x : end sub
sub s( byref x as const string ) : print "s"; x : end sub
sub pp( byval x as A ptr ) : print "pp"; x->n : end sub
function f( byref w as A ) as long : return w.n : end function
sub A.q( )
    g( this ) : g this : gc this : gc( this ) : gv( this ) : gv this : g2( this ) : g2 this
    print f( this ); f( this )
    tt( this ) : tt this : tr( this )
    pp( @this ) : pp @this
    dim as sub( byref w as A ) h = @g : h( this )
    dim as sub( byval w as A ) h2 = @gv : h2( this )
    with this : gv( this ) : end with
end sub
sub V.q( )
    l( this ) : l this : s( this ) : s this
    dim as long i = this : print i : i = 1 : i += this : print i
    select case 7 : case this : print "case" : end select
end sub
dim as A a1 : a1.n = 4 : a1.q( )
dim as V v1 : v1.n = 7 : v1.q( )
