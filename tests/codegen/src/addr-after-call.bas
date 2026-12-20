'' A call that REDIMs the array, or moves the pointer, that the rest of its statement goes
'' through. Every line but the last two is fbc 1.10.1's, the same with -exx and without.
type Rec
    n as long
    f( 0 to 3 ) as long
    b as long
end type
type Bits
    lo : 5 as long
    hi : 11 as long
    z as long
end type
type Txt
    s as string
end type
type Own
    n as long
    declare constructor( )
    declare operator let( byval v as long )
    declare property P( byval v as long )
    declare function Add( byval v as long ) as long
end type
constructor Own( ) : end constructor
operator Own.let( byval v as long ) : n = v : end operator
property Own.P( byval v as long ) : n = v : end property
function Own.Add( byval v as long ) as long : return n + v : end function

dim shared a( any ) as long
dim shared d( any ) as double
dim shared s( any ) as string
dim shared w( any ) as wstring * 8
dim shared z( any ) as zstring * 8
dim shared r( any ) as Rec
dim shared k( any ) as Bits
dim shared t( any ) as Txt
dim shared o( any ) as Own
dim shared m( any, any ) as long
dim shared p as Rec ptr
dim shared two( 0 to 1 ) as Rec
dim shared trace as string

sub Start( )
    redim a( 0 to 3 ), d( 0 to 3 ), s( 0 to 3 ), w( 0 to 3 ), z( 0 to 3 )
    redim r( 0 to 3 ), k( 0 to 3 ), t( 0 to 3 ), o( 0 to 3 ), m( 0 to 1, 0 to 1 )
    for i as long = 0 to 3
        a( i ) = i + 1 : d( i ) = i + 1 : s( i ) = "s" & i : w( i ) = "w" & i : z( i ) = "z" & i
        r( i ).n = i + 1 : r( i ).f( 2 ) = i + 1 : k( i ).lo = i + 1 : k( i ).hi = i + 1
        t( i ).s = "t" & i : o( i ).n = i + 1
    next
    p = @two( 0 ) : two( 0 ).n = 10 : two( 1 ).n = 20 : trace = ""
end sub

'' Every array moves, its elements kept.
sub Move( byval n as long )
    redim preserve a( 0 to n ) : redim preserve d( 0 to n ) : redim preserve s( 0 to n )
    redim preserve w( 0 to n ) : redim preserve z( 0 to n ) : redim preserve r( 0 to n )
    redim preserve k( 0 to n ) : redim preserve t( 0 to n ) : redim preserve o( 0 to n )
    redim m( 0 to 1, 0 to n ) : p = @two( 1 )
end sub
function G( byval v as long ) as long : trace &= "G" : Move( 60000 ) : return v : end function
function Gstr( ) as string : trace &= "S" : Move( 60000 ) : return "+" : end function
function Grec( ) as Rec : Move( 60000 ) : dim v as Rec : v.n = 7 : v.f( 2 ) = 8 : return v : end function
function Gtxt( ) as Txt : Move( 60000 ) : dim v as Txt : v.s = "new" : return v : end function
function I( byval v as long ) as long : trace &= "I" : return v : end function
function Pair( byval x as long, byref y as long ) as long : y += x : return y : end function
function Cat( byval x as long, byref y as string ) as string : return y & x : end function

Start( ) : a( 1 ) = G( 7 )              : print "let"; a( 1 )
Start( ) : a( I( 1 ) ) = G( 7 )         : print "let index"; a( 1 ); " "; trace
Start( ) : a( 1 ) += G( 7 )             : print "op"; a( 1 )
Start( ) : a( 1 ) shl= G( 2 )           : print "shl"; a( 1 )
Start( ) : d( 1 ) /= G( 4 )             : print "double"; d( 1 )
Start( ) : m( 1, 1 ) = G( 7 )           : print "rank 2"; m( 1, 1 )
Start( ) : r( 1 ).n = G( 7 )            : print "field"; r( 1 ).n
Start( ) : r( 1 ).f( 2 ) = G( 7 )       : print "field element"; r( 1 ).f( 2 )
Start( ) : r( 1 ).f( G( 2 ) ) = 9       : print "field index"; r( 1 ).f( 2 )
Start( ) : print "read"; r( 1 ).f( G( 2 ) )
Start( ) : k( 1 ).hi = G( 7 )           : print "bits"; k( 1 ).lo; k( 1 ).hi
Start( ) : k( 1 ).hi += G( 7 )          : print "bits op"; k( 1 ).lo; k( 1 ).hi
Start( ) : r( 1 ) = Grec( )               : print "udt"; r( 1 ).n; r( 1 ).f( 2 )
Start( ) : t( 1 ) = Gtxt( )               : print "udt string "; t( 1 ).s
Start( ) : o( 1 ) = G( 7 )              : print "operator let"; o( 1 ).n
Start( ) : o( 1 ).P = G( 7 )            : print "property"; o( 1 ).n
Start( ) : print "method"; o( 1 ).Add( G( 7 ) )
Start( ) : s( 1 ) = Gstr( )               : print "string "; s( 1 )
Start( ) : s( 1 ) += Gstr( )              : print "string op "; s( 1 )
Start( ) : s( 2 ) = s( 1 ) & Gstr( )      : print "chain "; s( 2 )
Start( ) : s( 1 ) = Gstr( ) & s( 1 )      : print "self chain "; s( 1 )
Start( ) : print "terms "; s( 1 ) & Gstr( ) & s( 2 )
Start( ) : print "compare"; ( s( 1 ) = Gstr( ) ); ( s( 1 ) > Gstr( ) )
Start( ) : w( 1 ) = Gstr( )               : s( 0 ) = w( 1 ) : print "wstring "; s( 0 )
Start( ) : w( 1 ) += Gstr( )              : s( 0 ) = w( 1 ) : print "wstring op "; s( 0 )
Start( ) : z( 1 ) = Gstr( )               : print "zstring "; z( 1 )
Start( ) : mid( s( 1 ), 1 ) = Gstr( )     : print "mid "; s( 1 )
Start( ) : mid( z( 1 ), 1 ) = Gstr( )     : print "mid zstring "; z( 1 )
Start( ) : lset s( 1 ), Gstr( )           : print "lset "; s( 1 ); "."
Start( ) : s( 1 )[ 0 ] = G( 65 )        : print "char "; s( 1 )
Start( ) : swap a( 1 ), a( G( 2 ) )     : print "swap"; a( 1 ); a( 2 )
Start( ) : swap s( 1 ), s( G( 2 ) )     : print "swap string "; s( 1 ); s( 2 )
Start( ) : poke long, @a( 1 ), G( 7 )   : print "poke"; a( 1 )
Start( ) : a( 1 ) = iif( p <> 0, G( 7 ), 0 ) : print "iif"; a( 1 )
Start( ) : print "byref"; Pair( G( 7 ), a( 1 ) ); a( 1 )
Start( ) : print "byref string "; Cat( G( 7 ), s( 1 ) )
Start( ) : print "string( ) "; string( G( 3 ), s( 1 ) )
Start( ) : p->n = G( 7 )                : print "arrow"; two( 0 ).n; two( 1 ).n
Start( ) : p->n += G( 7 )               : print "arrow op"; two( 0 ).n; two( 1 ).n
Start( ) : ( *p ).n = G( 7 )            : print "deref"; two( 0 ).n; two( 1 ).n
Start( ) : p[ 0 ].n = G( 7 )            : print "pointer index"; two( 0 ).n; two( 1 ).n
'' fbc takes these two addresses before G and writes to the freed array.
Start( ) : a( I( 1 ) ) += G( 7 )        : print "op index"; a( 1 ); " "; trace
Start( ) : s( I( 1 ) ) += Gstr( )         : print "string op index "; s( 1 ); " "; trace
