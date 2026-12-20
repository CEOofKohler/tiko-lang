'' A '{ ... }' list in 'base( ... )' on a field that is no array (fbc's 63), and lists longer
'' than what they fill (fbc's 65, 7 and 67).
type N : a as long : b as long : end type
type V : x as long : n as N : fx( 0 to 1 ) as long : y as long : end type
type P : x as long : y as long : end type
type DP extends P : fx( 0 to 1 ) as long : end type
type UB : union : f( 0 to 1 ) as long : i as long : end union : t as long : end type
type S : t as string : fx( 0 to 1 ) as long : end type
type GV( of T ) : x as T : fx( 0 to 1 ) as T : end type
#macro Derived( NAME, PARENT )
    type NAME extends PARENT
        w as long
        declare constructor( )
    end type
#endmacro
Derived( D1, V ) : Derived( D2, V ) : Derived( D3, V ) : Derived( D4, V ) : Derived( D5, V )
Derived( D6, V ) : Derived( D7, V ) : Derived( D8, V ) : Derived( D9, V ) : Derived( D10, P )
Derived( D11, DP ) : Derived( D12, UB ) : Derived( D13, UB ) : Derived( D14, S )
type GD( of T ) extends GV( of T ) : declare constructor( ) : end type
constructor D1( ) : base( { 1 }, ( 2, 6 ), { 6, 4 }, 9 ) : end constructor
constructor D2( ) : base( 1, { 2, 6 }, { 6, 4 }, 9 ) : end constructor
constructor D3( ) : base( 1, ( 2, 6 ), { 6, 4 }, { 9 } ) : end constructor
constructor D4( ) : base( 1, ( { 2 }, 6 ), { 6, 4 }, 9 ) : end constructor
constructor D5( ) : base( 1, 2, { 6 }, { 6, 4 }, 9 ) : end constructor
constructor D6( ) : base( 1, ( 2, 6 ), { { 6 }, 4 }, 9 ) : end constructor
constructor D7( ) : base( 1, ( 2, 6 ), { 6, 4, 5 }, 9 ) : end constructor
constructor D8( ) : base( 1, ( 2, 6, 7 ), { 6, 4 }, 9 ) : end constructor
constructor D9( ) : base( 1, ( 2, 6 ), { 6, 4 }, 9, 10 ) : end constructor
constructor D10( ) : base( 1, { 2 } ) : end constructor
constructor D11( ) : base( ( 1, { 2 } ), { 6, 4 } ) : end constructor
constructor D12( ) : base( { 1, 6 }, { 5 } ) : end constructor
constructor D13( ) : base( { 1, 6 }, 5, 6 ) : end constructor
constructor D14( ) : base( "x", { 1, 2 } ) : end constructor
constructor GD( of T )( ) : base( { 1 }, { 2, 3 } ) : end constructor
dim g as GD( of long )
