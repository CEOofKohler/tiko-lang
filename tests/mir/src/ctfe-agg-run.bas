'' H5 stage 3: a UDT or fixed array computed WHILE COMPILING -- a shared, a static, a namespace
'' variable initialised by a call, a { } list or a field list holding calls, fbc's error 11 -- and
'' emitted as the global's byte image, printed beside the same calls made at run time. The two
'' columns must agree; the layout is the frontend's, so padding and field offsets are the ones the
'' run-time copy has.

type CrcTable
    as ulong t( 0 to 255 )
end type

function MakeCrc( ) as CrcTable
    dim as CrcTable r
    for n as integer = 0 to 255
        dim as ulong c = n
        for k as integer = 0 to 7
            if c and 1 then c = &hEDB88320 xor (c shr 1) else c = c shr 1
        next
        r.t( n ) = c
    next
    return r
end function

'' Mixed widths, so the fields sit at padded offsets; a fixed string field left empty.
type Mixed
    as byte b
    as double d
    as short s
    as longint q
    as zstring * 5 z
    as ubyte u
end type

function MakeMixed( byval k as integer ) as Mixed
    dim as Mixed m
    m.b = -k : m.d = k / 4 : m.s = k * 1000 : m.q = k * 10000000000 : m.u = 200 + k
    return m
end function

type P
    as long a, b
end type

function MkP( byval k as long ) as P
    return type<P>( k, k * 2 )
end function

function Sq( byval n as integer ) as integer
    return n * n
end function

function Grid( byval i as integer, byval j as integer ) as integer
    return i * 10 + j
end function

union U
    as long l
    as single f
end union

function MkU( ) as U
    dim as U u
    u.f = 1.5
    return u
end function

type WithPtr
    as integer ptr p
    as long n
end type

function MkNull( ) as WithPtr
    dim as WithPtr w
    w.n = 9
    return w
end function

dim shared crc as CrcTable = MakeCrc( )
dim shared mx as Mixed = MakeMixed( 3 )
dim shared arr( 0 to 3 ) as long = { Sq( 1 ), Sq( 2 ), 7, Sq( 4 ) }
dim shared pp as P = ( Sq( 5 ), 2 )
dim shared ps( 0 to 1 ) as P = { MkP( 1 ), MkP( 2 ) }
dim shared g2( 1, 1 ) as integer = { { Grid( 0, 0 ), Grid( 0, 1 ) }, { Grid( 1, 0 ), Grid( 1, 1 ) } }
dim shared uu as U = MkU( )
dim shared wn as WithPtr = MkNull( )
namespace NS
    dim as P np = MkP( 4 )
end namespace

sub Statics( )
    static as P sp = ( Sq( 6 ), Sq( 7 ) )
    static as long sa( 1 ) = { Sq( 8 ), 1 }
    print "static"; sp.a; sp.b; sa( 0 ); sa( 1 ), Sq( 6 ); Sq( 7 ); Sq( 8 ); 1
    sp.a += 1
end sub

dim as CrcTable rc = MakeCrc( )
dim as integer same = 0
for i as integer = 0 to 255
    if crc.t( i ) = rc.t( i ) then same += 1
next
print "crc"; same; " "; hex( crc.t( 1 ) ); " "; hex( rc.t( 1 ) ); " "; hex( crc.t( 255 ) ); " "; hex( rc.t( 255 ) )
dim as Mixed rm = MakeMixed( 3 )
print "mixed"; mx.b; mx.d; mx.s; mx.q; " "; mx.u; len( mx.z ), rm.b; rm.d; rm.s; rm.q; " "; rm.u; len( rm.z )
print "list"; arr( 0 ); arr( 1 ); arr( 2 ); arr( 3 ), Sq( 1 ); Sq( 2 ); 7; Sq( 4 )
print "fields"; pp.a; pp.b, Sq( 5 ); 2
print "udt list"; ps( 0 ).a; ps( 0 ).b; ps( 1 ).a; ps( 1 ).b, MkP( 1 ).a; MkP( 1 ).b; MkP( 2 ).a; MkP( 2 ).b
print "2-d"; g2( 0, 0 ); g2( 0, 1 ); g2( 1, 0 ); g2( 1, 1 ), Grid( 0, 0 ); Grid( 0, 1 ); Grid( 1, 0 ); Grid( 1, 1 )
print "union"; uu.l; uu.f, MkU( ).l; MkU( ).f
print "null ptr"; wn.p = 0; wn.n, MkNull( ).p = 0; MkNull( ).n
print "namespace"; NS.np.a; NS.np.b, MkP( 4 ).a; MkP( 4 ).b
Statics( )
Statics( )
