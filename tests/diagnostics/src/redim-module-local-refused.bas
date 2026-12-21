'' A REDIM through an object needs bounds; a static method has no object for a field; and a DIM
'' after a REDIM's own local is a duplicate. Each is fbc's error here, 1.10.1 and 1.20 alike.
type S
    g( any ) as long
    declare static sub Resize( )
    declare sub Through( )
end type

sub S.Resize( )
    redim g( 2 )
end sub

sub S.Through( )
    redim this.g( any )
    redim this.g( )
end sub

sub Twice( )
    redim h( 2 ) as long
    dim h( any ) as string
end sub
