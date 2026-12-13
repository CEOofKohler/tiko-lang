type Pt
    as int32 x, y
end type

function Describe( of T )( byref v as T ) as string
    when typeof( T ) = typeof( string )
        return "string " & v
    elsewhen T is Integral
        return "int " & str( v ) & " size " & str( sizeof( T ) )
    elsewhen T is Floating
        return "float " & str( v )
    else
        dim as string s = "udt of " & str( sizeof( T ) )
        return s
    end when
end function

const LEVEL = 2
sub Top( )
    when LEVEL > 1
        print "level high"
    else
        print undefined_thing( 3 )
    end when
end sub

dim as string s = "hi"
dim as int32 i = 7
dim as float64 d = 1.5
dim as Pt p
print Describe( s )
print Describe( i )
print Describe( d )
print Describe( p )
Top( )
when sizeof( integer ) = 8
    dim as int32 z = 5
    print "64-bit "; z
end when
dim as integer when = 3
when = when + 1
print when
sub elsewhen( ) : print "e" : end sub
elsewhen
