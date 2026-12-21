'' A static generic method called through a TYPE ALIAS, as through the type's own name.
type G
    k as int32
    declare static function ST( of T )( byval a as T ) as string
    declare function NS( of T )( byval a as T ) as string
end type
function G.ST( of T )( byval a as T ) as string
    return "st" & sizeof( T )
end function
function G.NS( of T )( byval a as T ) as string
    return "ns" & sizeof( T ) & k
end function

type GA as G
type GAA as GA

namespace N
    type H
        z as int32
        declare static function HT( of T )( byval a as T ) as string
    end type
    function H.HT( of T )( byval a as T ) as string
        return "ht" & sizeof( T )
    end function
    type HA as H
end namespace
type HB as N.HA

dim as int64 l
dim as int16 w
dim as GA x
x.k = 3
var e = GAA.ST( w )
print G.ST( l ); " "; GA.ST( l ); " "; GAA.ST( 1.5 ); " "; e
print GA.ST( of int16 )( 2 ); " "; x.NS( l )
print N.HA.HT( l ); " "; HB.HT( w )
