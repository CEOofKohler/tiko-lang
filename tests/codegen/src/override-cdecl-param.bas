'' A parameter of another calling convention is another signature: nothing is overridden.
type T extends object
    declare virtual sub f( p as sub cdecl( ) )
    declare virtual sub g( p as sub( ) )
end type
sub T.f( p as sub cdecl( ) ) : print "T.f" : end sub
sub T.g( p as sub( ) ) : print "T.g" : end sub
type U extends T
    declare sub f( p as sub( ) )
    declare sub g( p as sub( ) )
end type
sub U.f( p as sub( ) ) : print "U.f" : end sub
sub U.g( p as sub( ) ) : print "U.g" : end sub
dim p as T ptr = new U
p->f( 0 )
p->g( 0 )
delete p
