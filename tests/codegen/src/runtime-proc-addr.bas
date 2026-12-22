namespace N
    sub deallocate( byval p as any ptr )
        print "N.deallocate"
    end sub
    function allocate( byval n as uinteger ) as any ptr
        print "N.allocate"
        return 0
    end function
    function hex( byval n as long ) as long
        return n + 1
    end function
    sub inside( )
        var f = @deallocate
        var g = procptr( deallocate )
        var h = @hex
        f( 0 )
        g( 0 )
        print h( 5 )
    end sub
end namespace
type T
    declare static sub deallocate( byval p as any ptr )
    declare sub go( )
    x as long
end type
sub T.deallocate( byval p as any ptr )
    print "T.deallocate"
end sub
sub T.go( )
    var f = @deallocate
    var g = procptr( deallocate )
    f( 0 )
    g( 0 )
end sub
using N

dim shared s1 as any ptr = @deallocate
dim shared s2 as uinteger = cuint( @allocate )
dim shared s3( 1 ) as any ptr = { @callocate, procptr( reallocate ) }

var al = @allocate
var re = procptr( reallocate )
var ca = @callocate
var fr = @deallocate
dim p as long ptr = al( 16 )
p[0] = 77
p = re( p, 64 )
print p[0]
fr( p )
p = ca( 4, 4 )
print p[3]
dim q as sub cdecl( byval as any ptr ) = @deallocate
q( p )
var hx = @hex
print hx( 255 )
var wx = @whex
dim w as wstring * 20 = wx( 200 )
print w, len( wx( 17 ) ), "x" + wx( 7 ) + "y"
var own = @N.deallocate
own( 0 )
N.inside( )
dim z as T
z.go( )
print s1 = fr, s2 = cuint( al ), s3( 0 ) = ca, s3( 1 ) = re
