type R
    a as long
    b as uinteger
    p as long ptr
    q as any ptr
end type
type T
    z as integer
    declare static sub S( )
end type
union UU
    b as uinteger
    c as long
end union
namespace N
    sub F( )
        print "N.F"
    end sub
    dim nv as long = 4
    dim nu as uinteger = cuint( @nv )
end namespace
sub T.S( )
    print "T.S"
end sub
sub F( )
    print "F"
end sub
private function PF( ) as long
    return 5
end function
declare sub ext cdecl alias "exit" ( byval n as long )

const K = 2
dim shared v as long = 7
dim shared arr( 3 ) as long = { 1, 2, 3, 4 }
dim shared low( 2 to 4 ) as long = { 20, 30, 40 }
dim shared two( 1, 1 to 2 ) as long = { { 11, 12 }, { 21, 22 } }
dim shared zs as zstring * 10 = "abcdefg"
dim shared ws as wstring * 10 = wstr( "abcdefg" )

'' every conversion as wide as a pointer, over each kind of procedure
dim shared f1 as integer = cint( @F )
dim shared f2 as uinteger = cuint( @N.F )
dim shared f3 as longint = clngint( @T.S )
dim shared f4 as ulongint = culngint( procptr( F ) )
dim shared f5 as integer = cast( integer, @F )
dim shared f6 as any ptr = cast( any ptr, cuint( @F ) )
dim shared f7 as any ptr = cptr( any ptr, @N.F )
dim shared f8 as sub( ) = cast( sub( ), cuint( @F ) )
dim shared f9 as uinteger = cuint( @PF )
dim shared f10 as sub cdecl( byval n as long ) = @ext      '' declared, and named nowhere else
print f1 = cint( @F ), f2 = cuint( @N.F ), f3 = clngint( @T.S ), f4 = culngint( @F ), f5 = f1
print f6 = @F, f7 = @N.F, f10 <> 0
f8( )
cptr( sub( ), f3 )( )
print cptr( function( ) as long, f9 )( )

'' variables, elements and texts
dim shared a1 as uinteger = cuint( @v )
dim shared a2 as uinteger = cuint( @arr( K ) )
dim shared a3 as uinteger = cuint( @low( 3 ) )
dim shared a4 as uinteger = cuint( @two( 1, 2 ) )
dim shared a5 as uinteger = cuint( varptr( arr( 1 ) ) )
dim shared a6 as zstring ptr = cast( zstring ptr, cuint( strptr( "text" ) ) )
dim shared a7 as uinteger = iif( K = 2, cuint( @arr( 3 ) ), 0 )
print *cptr( long ptr, a1 ), *cptr( long ptr, a2 ), *cptr( long ptr, a3 ), *cptr( long ptr, a4 )
print *cptr( long ptr, a5 ), *a6, *cptr( long ptr, a7 ), *cptr( long ptr, N.nu )

'' arithmetic on the pointer steps by the pointee
dim shared b1 as long ptr = @arr( 0 ) + K
dim shared b2 as uinteger = cuint( 1 + @arr( 0 ) )
dim shared b3 as uinteger = cuint( @arr( 3 ) - 1 )
dim shared b4 as any ptr = @zs + 2
dim shared b5 as any ptr = @ws + 2
dim shared b6 as any ptr = @zs[ 3 ]
print *b1, *cptr( long ptr, b2 ), *cptr( long ptr, b3 )
print cint( b4 ) - cint( @zs ), cint( b5 ) - cint( @ws ), cint( b6 ) - cint( @zs )

'' arrays, records and a union
dim shared c1( 1, 1 ) as uinteger = { { cuint( @arr( 1 ) ), 4 }, { 5, cuint( @v ) } }
dim shared c2( 2 ) as long ptr = { @arr( 1 ), 0, @arr( 0 ) + 3 }
dim shared c3( 1 ) as R = { ( 5, cuint( @arr( 2 ) ), @arr( 1 ) + 1, @F ), ( 6, 3, 0, @v ) }
dim shared c4 as UU = ( cuint( @v ) )
print *cptr( long ptr, c1( 0, 0 ) ), c1( 0, 1 ), c1( 1, 0 ), *cptr( long ptr, c1( 1, 1 ) )
print *c2( 0 ), c2( 1 ), *c2( 2 )
print c3( 0 ).a, *cptr( long ptr, c3( 0 ).b ), *c3( 0 ).p, c3( 0 ).q = @F
print c3( 1 ).a, c3( 1 ).b, c3( 1 ).p, *cptr( long ptr, c3( 1 ).q )
print *cptr( long ptr, c4.b )

sub locals( )
    static own( 2 to 4 ) as long = { 7, 8, 9 }
    static s( 1 ) as uinteger = { cuint( @own( 3 ) ), cuint( @F ) }
    print *cptr( long ptr, s( 0 ) )
    cptr( sub( ), s( 1 ) )( )
end sub
locals( )
