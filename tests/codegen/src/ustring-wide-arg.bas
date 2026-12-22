'' A ustring handed to every kind of wide parameter: UTF-16 whatever the target's wchar is.
type C
    as long k
    declare operator cast( ) as ustring
end type
operator C.cast( ) as ustring : return "castvalue" : end operator
type G
    as long k
    as ustring f
    declare constructor( byval p as wstring ptr )
    declare sub m( byref w as wstring )
end type
constructor G( byval p as wstring ptr ) : k = len( *p ) : end constructor
sub G.m( byref w as wstring ) : print "m"; len( w ); w[len( w ) - 1] : end sub
type R
    as long k
    declare constructor( byref w as wstring )
end type
constructor R( byref w as wstring ) : k = len( w ) : end constructor
sub byRefW( byref w as wstring ) : print "ref"; len( w ); w[0]; w[len( w ) - 1] : end sub
sub byPtrW( byval w as wstring ptr ) : print "ptr"; len( *w ); (*w)[0]; (*w)[len( *w ) - 1] : end sub
function mk( ) as ustring : return "made" : end function
dim as ustring u = "a longer unicode text here"
dim as ustring * 9 fu = "fixed"
dim as C cc
byRefW( u ) : byPtrW( u )
byRefW( u & "x" ) : byRefW( mk( ) ) : byPtrW( mk( ) )
byRefW( cc ) : byRefW( left( u, 2 ) )
dim as G gg = G( u )
gg.f = "field" : gg.m( gg.f )
dim as R rr = u
print "ctor"; gg.k; rr.k
dim as long bad = 0
for i as long = 1 to 1000
    dim as ustring t = string( i mod 40 + 1, "z" )
    dim as G q = G( t )
    if q.k <> i mod 40 + 1 then bad += 1
next
print "bad"; bad
