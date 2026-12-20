'' 'redim d( ... )' in a method, where d is a dynamic array of a BASE. tiko stopped with TKO0751
'' for the bare form, and with 'as T' written sized a local and left the field alone. Every line
'' below is fbc 1.10.1's, plain, with -exx and with -O 2.
type Elem
    v as long
    declare constructor( )
    declare destructor( )
end type
dim shared as long made, gone
constructor Elem( )
    made += 1 : v = 100 + made
end constructor
destructor Elem( )
    gone += 1
end destructor

type Root
    d( any ) as long
    s( any ) as string
    elem( any ) as Elem
    two( any, any ) as long
    hid( any ) as long
    b as long
    static st( any ) as long
    declare sub Hidden( )
    private:
    pv( any ) as long
end type
dim Root.st( any ) as long
sub Root.Hidden( )
    print "private"; ubound( pv )
end sub
type Middle extends Root
    m as long
end type
type Leaf extends Middle
    hid( any ) as string
    declare sub Bare( )
    declare sub Keep( )
    declare sub Strings( byval n as long )
    declare sub Objects( )
    declare sub Typed( )
    declare sub OtherType( )
    declare sub LocalName( )
    declare sub Param( d( ) as string )
    declare sub Hides( )
    declare sub Priv( byval again as boolean )
    declare sub Statics( )
    declare static sub NoObject( )
end type

'' Shared names outside the type lose to the inherited ones.
dim shared d( any ) as long
dim shared s( any ) as long

sub Leaf.Bare( )
    redim d( 0 to 2 )
    d( 2 ) = 7
    print "bare"; ubound( d ); d( 2 );
    erase d
    print ubound( d );
    if ubound( d ) < 0 then redim d( 1 to 4 ), two( 0 to 2, 1 to 3 )
    print lbound( d ); ubound( d ); ubound( two, 2 )
end sub
sub Leaf.Keep( )
    d( 1 ) = 11 : d( 4 ) = 44
    redim preserve d( 1 to ubound( d ) + 2 )
    print "preserve"; ubound( d ); d( 1 ); d( 4 ); d( 6 )
end sub
sub Leaf.Strings( byval n as long )
    redim s( 0 to n )
    s( 0 ) = "a" : s( n ) = "long " & string( 20, "x" )
    redim preserve s( 0 to n + 1 )
    print "string"; ubound( s ); " "; s( 0 ); " "; s( n ); len( s( n + 1 ) )
end sub
sub Leaf.Objects( )
    redim elem( 0 to 2 )
    redim preserve elem( 0 to 4 )
    print "objects"; ubound( elem ); elem( 0 ).v; elem( 4 ).v; made; gone;
    erase elem
    print ubound( elem ); made; gone
end sub
sub Leaf.Typed( )
    redim d( 0 to 2 ) as long
    d( 1 ) = 9
    redim preserve d( 0 to 3 ) as long
    print "typed"; ubound( d ); d( 1 ); ubound( this.d )
end sub
sub Leaf.OtherType( )
    redim d( 0 to 5 ) as string
    d( 5 ) = "local"
    redim s( 0 to 8 ) as long
    print "other type"; ubound( d ); " "; d( 5 ); ubound( this.d ); ubound( s ); ubound( this.s )
end sub
sub Leaf.LocalName( )
    redim d( 0 to 6 )
    dim d( any ) as string
    redim d( 0 to 1 )
    print "local"; ubound( d ); ubound( this.d )
end sub
sub Leaf.Param( d( ) as string )
    redim d( 0 to 9 )
    print "parameter"; ubound( d ); ubound( this.d )
end sub
sub Leaf.Hides( )
    redim hid( 0 to 1 )
    hid( 1 ) = "own"
    print "hides"; ubound( hid ); " "; hid( 1 ); ubound( base.hid )
end sub
'' fbc refuses a use of the private name, not its REDIM.
sub Leaf.Priv( byval again as boolean )
    if again then redim pv( 0 to 4 ) as long else redim pv( 0 to 2 )
end sub
sub Leaf.Statics( )
    redim st( 0 to 2 )
    print "static array"; ubound( Root.st );
    redim st( 0 to 5 ) as long
    print ubound( Root.st )
end sub
sub Leaf.NoObject( )
    redim st( 0 to 7 )
    redim d( 0 to 3 ) as long
    print "static method"; ubound( Root.st ); ubound( d )
end sub

scope
    dim x as Leaf
    dim p( any ) as string
    x.Bare( )
    x.Keep( )
    x.Strings( 3 )
    x.Objects( )
    x.Typed( )
    x.OtherType( )
    x.LocalName( )
    x.Param( p( ) )
    x.Hides( )
    x.Priv( false ) : x.Hidden( )
    x.Priv( true ) : x.Hidden( )
    x.Statics( )
    Leaf.NoObject( )
    print "outside"; ubound( x.d ); ubound( x.s ); ubound( p ); ubound( x.hid ); x.b; x.m
end scope
print "shared"; ubound( d ); ubound( s ); made - gone
