'' 'this' inside a method of a type with an 'operator cast' is its object, as fbc 1.10.1 has it
'' (tests/mir/this-cast-ops-run.test): a byval and a byref UDT argument reached through the cast,
'' and one through a constructor taking the cast's result; every arithmetic, comparison, bitwise
'' and unary operator; and a string cast assigned, initialised, printed and concatenated.

type ST
    as string s
end type

type D
    as string s
    declare constructor( byval v as ST )
end type

constructor D( byval v as ST )
    s = "D<" & v.s & ">"
end constructor

sub TakeS( byval v as ST )
    print "takes [" & v.s & "]"
end sub

sub TakeSR( byref v as ST )
    print "takesr [" & v.s & "]"
end sub

sub TakeD( byval dd as D )
    print "taked [" & dd.s & "]"
end sub

type CS
    as int32 k
    declare operator cast( ) as ST
    declare sub Go( )
end type

operator CS.cast( ) as ST
    dim as ST r
    r.s = "obj" & k
    return r
end operator

sub CS.Go( )
    TakeS( this )
    TakeSR( this )
    TakeD( this )
    dim as ST y = this
    print "dim [" & y.s & "]"
end sub

type CL
    as int32 k
    declare operator cast( ) as int32
    declare sub Go( )
end type

operator CL.cast( ) as int32
    return k
end operator

sub CL.Go( )
    print "add"; this + 10; 10 + this
    print "sub"; this - 1
    print "mul"; this * 2
    print "div"; this \ 2
    print "cmp"; this = 5; this < 9; this <> 5
    print "neg"; -this
    print "bit"; this and 4; this shl 1
    dim as int32 z = this + 1
    print "dim"; z
end sub

type CD
    as int32 k
    declare operator cast( ) as int32
    declare operator cast( ) as float64
    declare sub Go( )
end type

operator CD.cast( ) as int32
    return k
end operator

operator CD.cast( ) as float64
    return k + 0.5
end operator

sub CD.Go( )
    print "dadd"; this + 10
    print "dneg"; -this
    dim as float64 d = this
    print "ddim"; d
end sub

type CT
    as int32 k
    declare operator cast( ) as string
    declare sub Go( )
end type

operator CT.cast( ) as string
    return "obj" & k
end operator

sub CT.Go( )
    dim as string z
    z = this
    print "asg [" & z & "]"
    dim as string y = this
    print "sdim [" & y & "]"
    print this
    print "cat [" & this & "]"
end sub

type CU
    as int32 k
    declare sub Go( )
end type

operator + ( byref a as CU, byval b as int32 ) as int32
    return a.k * 100 + b
end operator

sub CU.Go( )
    print "uop"; this + 1
end sub

dim as CS cs1 = ( 7 )
cs1.Go( )
dim as CL cl1 = ( 5 )
cl1.Go( )
dim as CD cd1 = ( 5 )
cd1.Go( )
dim as CT ct1 = ( 7 )
ct1.Go( )
dim as CU cu1 = ( 4 )
cu1.Go( )
