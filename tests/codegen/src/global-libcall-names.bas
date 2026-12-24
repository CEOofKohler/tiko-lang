' Variables of the module named like C functions that LLVM calls by itself, for an intrinsic with
' no instruction on the target or for a big copy. Each still holds its own value beside the call.
dim shared as long floor, floorf, nearbyint, sinf, cosf, expf, logf, memcpy, memset

type Block
    v( 0 to 999 ) as long
end type

sub CopyBlock( byref a as Block, byref b as Block )
    a = b
end sub

floor = 3 : floorf = 4 : nearbyint = 5 : sinf = 6 : cosf = 7 : expf = 8 : logf = 9
memcpy = 10 : memset = 11
dim as double d = val( "2.5" )
dim as single s = val( "2.5" ), nul = val( "0" ), one = val( "1" )
print int( d ); floor
print int( s ); floorf
print clng( d ); nearbyint
print sin( nul ); sinf
print cos( nul ); cosf
print exp( nul ); expf
print log( one ); logf
dim as Block p, q
q.v( 999 ) = 12
CopyBlock( p, q )
print p.v( 999 ); memcpy; memset
