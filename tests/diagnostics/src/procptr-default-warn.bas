dim shared d as double
type cb as sub( a as integer = 1, p as long ptr = @d )
sub S( a as integer, p as long ptr ) : end sub
dim fp as cb = @S
fp( )
fp( 2 )
fp( 2, 0 )
type I
    x as integer
    declare constructor( p as long ptr = @d )
end type
constructor I( p as long ptr ) : end constructor
type O
    y as integer
    m as I
end type
type E
    m as I
    declare constructor( )
end type
constructor E( ) : end constructor
