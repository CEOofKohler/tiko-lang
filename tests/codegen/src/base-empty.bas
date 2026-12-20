'' 'base( )' over a base that declares no constructor: fbc writes it one for a field with
'' '= value', a string, a dynamic array, a member or a base that needs constructing, a vtable.
'' 'runs' counts the initialisers, so a base built twice, or not at all, shows.
dim shared runs as long

function Init( byval v as long ) as long
    runs += 1
    return v
end function

type Made
    q as long
    declare constructor( )
end type
constructor Made( )
    runs += 1
    q = 41
end constructor

type Given
    q as long = 42
end type

#macro DERIVE( B )
type B##D extends B
    z as long = Init( 8 )
    declare constructor( byval n as long )
end type
constructor B##D( byval n as long )
    base( )
    z += n
end constructor
#endmacro

type BValue : y as long = 7 : end type
DERIVE( BValue )
type BCall : y as long = Init( 6 ) : end type
DERIVE( BCall )
type BAny : y as long = any : x as long = 3 : end type
DERIVE( BAny )
type BArray : y as long : a( 0 to 2 ) as long = { 1, 2 } : end type
DERIVE( BArray )
type BFixed : s as zstring * 8 = "abc" : end type
DERIVE( BFixed )
type BText : y as long : s as string : t as string = "hi" : end type
DERIVE( BText )
type BTexts : y as long : s( 0 to 2 ) as string : end type
DERIVE( BTexts )
type BDyn : y as long : d( any ) as long : end type
DERIVE( BDyn )
type BMade : y as long : m as Made : end type
DERIVE( BMade )
type BMades : y as long : m( 0 to 2 ) as Made : end type
DERIVE( BMades )
type BGiven : y as long : m as Given : end type
DERIVE( BGiven )
type BGivens : y as long : m( 0 to 2 ) as Given : end type
DERIVE( BGivens )
type BOverMade extends Made : y as long : end type
DERIVE( BOverMade )
type BOverGiven extends Given : y as long : end type
DERIVE( BOverGiven )
type BTable extends object
    y as long = 7
    declare virtual function W( ) as long
end type
function BTable.W( ) as long
    return y
end function
DERIVE( BTable )
type BBits
    y : 4 as long = 3
    x : 4 as long
    declare function Both( ) as long
end type
function BBits.Both( ) as long
    return this.y * 10 + this.x
end function
DERIVE( BBits )
type BGone
    y as long = 7
    declare destructor( )
end type
destructor BGone( )
    print "gone"; y
end destructor
DERIVE( BGone )

'' Leaves the stack dirty, so what is not initialised does not read as zero.
sub Dirty( )
    dim as ubyte a( 0 to 511 )
    for i as long = 0 to 511
        a( i ) = 170
    next
    if a( 3 ) = 0 then print "x"
end sub

#macro SHOW( B, what )
scope
    runs = 0
    dim v as B##D = B##D( 2 )
    print #B; what; v.z; runs
end scope
#endmacro

sub Go( )
    SHOW( BValue, v.y )
    SHOW( BCall, v.y )
    SHOW( BAny, v.x )
    SHOW( BArray, v.y * 100 + v.a( 1 ) * 10 + v.a( 2 ) )
    SHOW( BFixed, v.s )
    SHOW( BText, v.s & v.t & v.y )
    SHOW( BTexts, "[" & v.s( 1 ) & "]" & v.y )
    SHOW( BDyn, ubound( v.d ) )
    SHOW( BMade, v.m.q + v.y )
    SHOW( BMades, v.m( 2 ).q + v.y )
    SHOW( BGiven, v.m.q + v.y )
    SHOW( BGivens, v.m( 2 ).q + v.y )
    SHOW( BOverMade, v.q + v.y )
    SHOW( BOverGiven, v.q + v.y )
    SHOW( BTable, v.W( ) )
    SHOW( BBits, v.Both( ) )
    SHOW( BGone, v.y )
end sub
Dirty( )
Go( )
runs = 0
dim p as BCallD ptr = new BCallD( 5 )
print p->y; p->z; runs
delete p
