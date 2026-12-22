namespace N
    sub deallocate( byval p as any ptr )
        print "N.deallocate"
    end sub
    function allocate( byval n as long ) as long
        return n + 1
    end function
    sub close( byval n as long )
        print "N.close"; n
    end sub
    sub len( byval n as long )
        print "N.len"; n
    end sub
    sub test( )
        deallocate 0
        print allocate( 5 )
        close 6
        len 7
    end sub
    namespace Inner
        sub test( )
            deallocate( 0 )
            close 8
        end sub
    end namespace
    sub early( )
        mutexdestroy( mutexcreate( ) )
        reset
    end sub
    sub reset( )
        print "N.reset"
    end sub
end namespace

type T
    as long x
    as sub( byval as any ptr ) reallocate
    declare sub deallocate( byval p as any ptr )
    declare sub kill( byref f as const string )
    declare sub test( )
end type
sub T.deallocate( byval p as any ptr )
    print "T.deallocate"
end sub
sub T.kill( byref f as const string )
    print "T.kill "; f
end sub
type U extends T
    declare sub test2( )
end type
sub T.test( )
    deallocate 0
    reallocate = @N.deallocate
    reallocate( 0 )
    kill "a"
end sub
sub U.test2( )
    deallocate( 0 )
end sub

sub imported( )
    using N
    dim as any ptr p = allocate( 100 )
    deallocate p
    close 5
    reset
    print "imported"; p <> 0
end sub

dim shared as long y
namespace M
    dim shared as long z
end namespace

sub dots( )
    const k = 4
    enum E : e1 = 9 : end enum
    type L
        as long a, b
    end type
    dim as .L v
    print .k; ..k; .e1; .E.e1; sizeof( .L ); sizeof( v )
    for .y = 1 to 2 : print .y; : next y
    for ..y = 3 to 4 : print y; : next
    for M.z = 5 to 6 : print M.z; : next
    print
end sub

const w = 16
function narrow( byval a as integer<w> ) as uinteger<w * 2>
    return a
end function
type S
    as integer<8> a
    as integer<w> b
    as integer<sizeof( long ) * 8> c
end type

function callf( ) as double
    print "f";
    return 1.5
end function
sub stmts( byref txt as string, byval i as long, byval d as double )
    dim as long dy( )
    len( txt ) : asc( txt ) : cvi( txt ) : cint( txt ) : chr( i ) : str( i ) : sgn( i ) : fix( d ) : ubound( dy )
    cint( callf( ) ) : cast( long, callf( ) ) : (callf( )) : ( cint( callf( ) ) ) : cuint( cint( callf( ) ) )
    print
end sub

N.test( )
N.Inner.test( )
N.early( )
dim as T a : a.test( )
dim as U b : b.test2( )
imported( )
dots( )
dim as integer<w>ptr q
dim as integer<w> q0= 70000 - 65536
q = @q0
print sizeof( S ); offsetof( S, c ); sizeof( *q ); *q; narrow( 7 ); cint<w>( 5 ); sizeof( cuint<w \ 2>( 1 ) )
print offsetof( typeof( a ), reallocate )
print .open( "no\such\dir\x" for input as #1 ) <> 0; .close( 1 ); .len( "abc" ); ..hex( 255 )
restore
dim as long r = 5
read r
print r
stmts( "abc", 1, 2.5 )
print "done"
