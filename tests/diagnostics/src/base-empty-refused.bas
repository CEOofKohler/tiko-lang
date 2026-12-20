'' 'base( )' over a base with nothing to construct. Each is fbc's error 9.
type BText : y as long : s as zstring * 8 : end type
type BPtr : y as long : p as string ptr : end type
type BStatic : y as long : static s as string : end type
dim BStatic.s as string
type BGone : y as long : declare destructor( ) : end type
destructor BGone( )
end destructor
type Plain : y as long : end type
type BMember : y as long : m( 0 to 1 ) as Plain : end type
type BOver extends Plain : x as long : end type
type D1 extends BText : declare constructor( ) : end type
constructor D1( )
    base( )
end constructor
type D2 extends BPtr : declare constructor( ) : end type
constructor D2( )
    base( )
end constructor
type D3 extends BStatic : declare constructor( ) : end type
constructor D3( )
    base( )
end constructor
type D4 extends BGone : declare constructor( ) : end type
constructor D4( )
    base( )
end constructor
type D5 extends BMember : declare constructor( ) : end type
constructor D5( )
    base( )
end constructor
type D6 extends BOver : declare constructor( ) : end type
constructor D6( )
    base( )
end constructor
