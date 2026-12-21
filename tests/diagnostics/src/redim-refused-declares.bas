'' A refused untyped REDIM still declares its name: fbc 1.10.1 reports its 147 on each REDIM
'' and nothing on the uses after it.
type T
    d( any ) as long
    declare static sub S( )
    declare sub M( )
end type
sub T.S( )
    redim d( 2 )
    print ubound( d )
end sub
sub T.M( )
    redim this.d( any )
    print ubound( d )
end sub
sub P( )
    redim d( 2 )
    print ubound( d )
    d( 1 ) = 3
end sub
