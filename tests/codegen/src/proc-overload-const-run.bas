'' Two overloads differing in a const, and in byref against byval, given to a typed target.
sub f overload( byval a as integer ) : print "integer"; a : end sub
sub f( byval a as const long ) : print "const long"; a : end sub
sub f( byval a as short ) : print "short"; a : end sub

sub g overload( byval a as integer ) : print "integer"; a : end sub
sub g( byref a as const string ) : print "byref const string "; a : end sub

sub h overload( byval a as long ptr ) : print "long ptr"; *a : end sub
sub h( byval a as const long ptr ) : print "const long ptr"; *a : end sub

type T
    k as long
    declare static sub m overload( byval a as integer )
    declare static sub m( byval a as const long )
end type
static sub T.m( byval a as integer ) : print "T.m integer"; a : end sub
static sub T.m( byval a as const long ) : print "T.m const long"; a : end sub

type F1
    p as sub( byval as const long ) = @f
end type

sub take( byval p as sub( byval as const long ), byval v as long ) : p( v ) : end sub
function give( ) as sub( byval as const long ) : return @f : end function

dim lv as long = 5
dim as sub( byval as const long ) pc = @f
pc( 1 )
pc = procptr( f )
pc( 2 )
dim as sub( byval as short ) pn = @f
pn( 3 )
dim as F1 r1
r1.p( 4 )
take( @f, 5 )
take procptr( f ), 6
give( )( 7 )
dim as sub( byval as const long ) a1( 0 to 1 ) = { @f, procptr( f ) }
a1( 0 )( 8 ) : a1( 1 )( 9 )
pc = procptr( f, sub( byval as const long ) )
pc( 10 )

dim as sub( byref as const string ) ps = @g
ps( "a" )
dim as sub( byval as const string ) pv = @g
pv( "b" )
dim as sub( byval as const long ptr ) hc = @h
hc( @lv )
dim as sub( byval as long ptr ) hn = @h
hn( @lv )
dim as sub( byval as const long ) pt = @T.m
pt( 11 )
