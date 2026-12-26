type T
    static as long r
    as long x
    declare sub m( )
    declare static sub s( )
    declare constructor( )
end type
dim T.r as long
sub T.m( )
    base.r = 1
    print base.x
end sub
sub T.s( )
    base.r = 1
end sub
constructor T( )
    base( )
end constructor
sub f( )
    base.r = 1
end sub
print base.r
'' none of these
type B : as long v : end type
type D extends B : declare sub m( ) : end type
sub D.m( ) : base.v = 1 : end sub
type F : as long base : end type
dim as F f1 : f1.base = 1
