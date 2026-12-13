type NDC
    as int32 a
    declare constructor( byval n as int32 )
end type
constructor NDC( byval n as int32 ) : a = n : end constructor

enum Bad
    First( n as NDC )
    Second
end enum

function Fresh( of T as Defaultable )( ) as T
    dim as T x
    return x
end function
print Fresh( of NDC )( ).a

enum Opt( of T )
    None_
    Some_( v as T )
end enum
sub Show overload( byval o as Opt( of int32 ) ) : print "o" : end sub
sub Show overload( byval s as ustring ) : print "s" : end sub
Show( None_ )
