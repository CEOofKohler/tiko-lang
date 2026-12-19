'' null-calls-fb.bas -- FreeBASIC code under -exx, as fbc 1.10.1 compiles it (measured): a null
'' procedure pointer is checked before the call, the object of 'p->M( )' is not.
type Node
    as long v
    declare sub Plain( )
end type
sub Node.Plain( )
end sub
sub Method( byval p as Node ptr )
    p->Plain( )
    print "method ran"
end sub
sub Through( byval f as sub( ) )
    f( )
    print "wrong"
end sub
Method( 0 )
Through( 0 )
