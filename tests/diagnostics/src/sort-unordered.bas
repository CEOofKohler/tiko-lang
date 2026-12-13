'' std's comparer-less Sort requires Ordered: refused at the call, not inside sort.tiko.
#import "std/containers"
using containers
type NoLess
    as int32 v
end type
dim as Array( of NoLess ) n
Sort( n )
dim as LinkedList( of NoLess ) q
Sort( q )
