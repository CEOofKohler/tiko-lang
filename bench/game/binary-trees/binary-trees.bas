'' binary-trees: allocate, walk and free many perfect binary trees.

#ifdef __FB_WIN32__
#include once "crt/io.bi"
#include once "crt/fcntl.bi"
#endif

type Node
    as Node ptr lft, rgt
end type

function BottomUp( byval depth as long ) as Node ptr
    dim as Node ptr t = new Node
    if depth > 0 then
        t->lft = BottomUp( depth - 1 )
        t->rgt = BottomUp( depth - 1 )
    else
        t->lft = 0
        t->rgt = 0
    end if
    return t
end function

function Check( byval t as Node ptr ) as long
    if t->lft = 0 then
        return 1
    end if
    return 1 + Check( t->lft ) + Check( t->rgt )
end function

sub DeleteTree( byval t as Node ptr )
    if t->lft <> 0 then
        DeleteTree( t->lft )
        DeleteTree( t->rgt )
    end if
    delete t
end sub

#ifdef __FB_WIN32__
_setmode( _fileno( stdout ), _O_BINARY )
#endif

dim as long n = iif( len( command( 1 ) ) > 0, valint( command( 1 ) ), 10 )
dim as long minDepth = 4
dim as long maxDepth = iif( n > minDepth + 2, n, minDepth + 2 )
dim as long stretch = maxDepth + 1

dim as Node ptr t = BottomUp( stretch )
print "stretch tree of depth " & stretch & !"\t check: " & Check( t ) & !"\n";
DeleteTree( t )

dim as Node ptr longLived = BottomUp( maxDepth )
for depth as long = minDepth to maxDepth step 2
    dim as long iterations = 1 shl ( maxDepth - depth + minDepth )
    dim as long sum = 0
    for i as long = 1 to iterations
        t = BottomUp( depth )
        sum += Check( t )
        DeleteTree( t )
    next
    print iterations & !"\t trees of depth " & depth & !"\t check: " & sum & !"\n";
next
print "long lived tree of depth " & maxDepth & !"\t check: " & Check( longLived ) & !"\n";
DeleteTree( longLived )
