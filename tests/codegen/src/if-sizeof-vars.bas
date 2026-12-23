'' '#if' SIZES WHAT THE PROGRAM DECLARED ABOVE IT, as fbc's does: variables, fields, elements,
'' records, what a scope hides. Prints 'ok' and the number of each block that took its right branch.
type R
    a as byte
    z as zstring * 5
    n as double
    #if sizeof( long ) = 4
    in_ as short
    #endif
end type
type Alias_ as short
const KS = "abc"
dim shared v as long
dim shared fs as string * 7, zs as zstring * 9, ws as wstring * 4, s as string
dim shared p as long ptr, arr( 3 ) as short, rec as R, pr as R ptr, recs( 1 ) as R
dim shared al as Alias_
declare function F( byval a as long ) as short

#if (sizeof( v ) = 4) and (len( v ) = 4) and (sizeof( p ) = 8) and (sizeof( *p ) = 4)
print "ok 1"
#endif
#if (sizeof( fs ) = 7) and (sizeof( zs ) = 9) and (sizeof( ws ) = 4 * sizeof( wstring )) and (sizeof( s ) = 24)
print "ok 2"
#endif
#if (sizeof( arr ) = 2) and (sizeof( arr( 1 ) ) = 2) and (sizeof( al ) = 2) and (sizeof( Alias_ ) = 2)
print "ok 3"
#endif
#if (sizeof( R ) = 24) and (sizeof( rec ) = 24) and (sizeof( rec.z ) = 5) and (sizeof( pr->n ) = 8) and (sizeof( recs( 0 ).a ) = 1)
print "ok 4"
#endif
#if (sizeof( KS ) = 4) and (len( KS & "x" ) = 4) and (sizeof( F( 1 ) ) = 2) and (sizeof( v + 1 ) = 8)
print "ok 5"
#endif
'' 'long ptr' and 'zstring * 4' were 4 and 1, the first word's.
#if (sizeof( long ptr ) = 8) and (sizeof( zstring * 4 ) = 4) and (len( typeof( v ) ) = 4)
print "ok 6"
#endif

sub inner( byval v as byte, byref q as R )
    #if (sizeof( v ) = 1) and (sizeof( q ) = 24)
    print "ok 7"
    #endif
    if v = 1 then
        dim v as short
        #if sizeof( v ) = 2
        print "ok 8"
        #endif
    end if
    for v as double = 1 to 1
        #if sizeof( v ) = 8
        print "ok 9"
        #endif
    next
end sub
inner( 1, rec )
#if sizeof( v ) = 4
print "ok 10"
#endif

type M
    #if sizeof( v ) = 4
    declare sub go( )
    #endif
    v as short
    #if sizeof( rec ) = 24
    w as short
    #endif
end type
sub M.go( )
    #if (sizeof( v ) = 2) and (sizeof( this ) = 4)
    print "ok 11"
    #endif
end sub
dim mm as M
mm.go( )

enum E
    e0
    #if sizeof( v ) = 4
    e1
    #endif
    e2
end enum
if e2 = 2 then print "ok 12"

var inferred = 1.5f
dim pf as function( byval a as long ) as short
#if (sizeof( inferred ) = 4) and (sizeof( pf( 1 ) ) = 2)
print "ok 13"
#endif
'' Decided by the left side: the right one is not asked.
#if defined( nothere ) andalso (sizeof( nothere ) = 4)
print "not ok"
#elseif sizeof( v ) = 4
print "ok 14"
#endif

function F( byval a as long ) as short
    return a
end function
