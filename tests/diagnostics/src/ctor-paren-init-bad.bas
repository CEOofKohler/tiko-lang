type U
    v as integer
    declare constructor( )
    declare constructor( n as integer )
end type
constructor U( ) : end constructor
constructor U( n as integer ) : v = n : end constructor
type P
    v as integer
    declare constructor( p as long ptr, n as integer )
end type
constructor P( p as long ptr, n as integer ) : v = *p + n : end constructor
dim shared d as double = 2.5
dim shared l as long = 5
dim u1 as U = ( @d )
dim shared u2 as U = ( @d )
dim u3 as U = ( "a" )
sub m( )
    dim u4 as U = ( @d )
end sub
dim p1 as P = type( @l )
dim p2 as P = type( @l, 1, 2 )
dim p3 as P = type( "a", 1 )
dim ok1 as U = ( 5 )
dim ok2 as P = type( @l, 1 )
