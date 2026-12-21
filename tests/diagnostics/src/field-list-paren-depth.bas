'' A list in parentheses of its own reaching one number, in a field list: fbc 1.10.1's error 7 for
'' each marked line alone. 'base( )' stopped on TKO0994; the other forms said TKO0618 already.
type N : p as int32 : q as int32 : end type
type NN : n as N : end type
type N3 : n as N : z as int32 : end type
type P3 : a as int32 : b as int32 : c as int32 : end type
type D1 extends NN : declare constructor( ) : end type
type D2 extends N3 : declare constructor( ) : end type
type D3 extends P3 : declare constructor( ) : end type
type D4 extends N3 : declare constructor( ) : end type
type W : r as NN = ( ( ( 1, 2 ) ) ) : end type        '' 7
constructor D1( )
    base( ( ( 1, 2 ) ) )                              '' 7
end constructor
constructor D2( )
    base( ( ( 1, 2 ) ), 5 )                           '' 7
end constructor
constructor D3( )
    base( ( ( 1, 2, 3 ) ) )                           '' 7
end constructor
constructor D4( )
    base( ( ( 1, 2 ), 5 ) )                           '' tiko's: the whole list, as in 'type<N3>( )'
end constructor
dim as NN a1 = ( ( ( 1, 2 ) ) )                       '' 7
dim as NN a2 = type<NN>( ( ( 1, 2 ) ) )               '' 7
dim as NN ptr a3 = new NN( ( ( 1, 2 ) ) )             '' 7
dim as NN b1 = ( ( 1, 2 ) )
