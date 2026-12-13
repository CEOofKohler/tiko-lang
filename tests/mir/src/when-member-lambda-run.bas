type NoLess
    as int32 v
end type
type Box( of T )
    as T items( 0 to 2 )
    declare function Smallest( ) as T
end type
function Box( of T ).Smallest( ) as T
    when T is Ordered
        dim as function( byref as T, byref as T ) as boolean less = _
            function( byref x as T, byref y as T ) as boolean
                return x < y
            end function
        dim as T m = items( 0 )
        for i as int32 = 1 to 2
            if less( items( i ), m ) then m = items( i )
        next
        return m
    else
        error 5
        return items( 0 )
    end when
end function
dim as Box( of int32 ) b
b.items( 0 ) = 5 : b.items( 1 ) = 2 : b.items( 2 ) = 9
print b.Smallest( )
dim as Box( of NoLess ) n
n.items( 0 ).v = 4
print "noless ok"; n.items( 0 ).v
