'' 'this' with an 'operator cast' is its object -- and where its casts cannot reach, refused as
'' fbc 1.10.1 refuses the same use of a plain object (tests/diagnostics/this-cast-refused.test).

type L
    as int32 k
    declare operator cast( ) as int32
    declare sub Go( )
end type

operator L.cast( ) as int32
    return k
end operator

sub L.Go( )
    dim as string z
    z = this
    dim as string y = this
    print "[" & this & "]"
    print this
end sub

type T
    as int32 k
    declare operator cast( ) as string
    declare sub Go( )
end type

operator T.cast( ) as string
    return "obj" & k
end operator

sub T.Go( )
    print this * 2
end sub
