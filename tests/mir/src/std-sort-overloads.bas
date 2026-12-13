#import "std/containers"
using containers
type NoLess
    as int32 v
end type
dim as Array( of int32 ) a
a.Push( 3 ) : a.Push( 1 ) : a.Push( 2 )
Sort( a )
print a[0]; a[1]; a[2]
Sort( a, function( byref x as int32, byref y as int32 ) as boolean
    return x > y
end function )
print a[0]; a[1]; a[2]; IsSorted( a ); IsSorted( a, function( byref x as int32, byref y as int32 ) as boolean
    return x > y
end function )
dim as LinkedList( of string ) q
q.PushBack( "b" ) : q.PushBack( "c" ) : q.PushBack( "a" )
Sort( q )
for each s in q : print s; : next : print
a.Push( 0 )
a.Sort( )
print a[0]; a[1]; a[2]; a[3]
StableSort( a ) : SortBy( a, function( byref x as int32, byref y as int32 ) as boolean
    return x > y
end function )
print a[0]
dim as Array( of NoLess ) n
n.Push( type<NoLess>( 1 ) )
print "noless count"; n.Count( )
