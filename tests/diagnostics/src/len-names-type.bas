'' 'len( msg )' beside a TYPE of that name is the type's size -- fbc's warning 37 on lines 12 to 16.
type tagT
    a( 0 to 5 ) as integer
end type
type MSG as tagT
type X
    msg as string
end type
const tagT2 = 1
sub f( byref msg as string )
    dim tagT as string = "abc"
    print len( msg )
    print sizeof( msg )
    print len( tagT )
    dim q as string * len( msg )
    if len( msg ) = 0 then print "never"
    print len( (msg) ), len( msg & "x" ), len( msg[0] ), len( tagT2 )
    dim x1 as X
    print len( x1.msg )
end sub
sub g( )
    dim tagT as tagT
    print len( tagT ), len( tagT.a )
end sub
f( "abc" )
g( )
print len( MSG )
