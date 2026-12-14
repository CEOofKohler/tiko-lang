'' H5 stage 1b: a constant whose call cannot be computed while compiling is TKO1386 -- at the
'' call, with the reason and where the evaluation stopped. fbc refuses every one of these
'' as error 11, like any call in a constant.
declare function ext( byval n as integer ) as integer
function Inf( byval n as integer ) as integer
    while n > 0
        n += 1
    wend
    return n
end function
function Deep( byval n as integer ) as integer
    return Deep( n + 1 ) + 1
end function
function Div( byval n as integer ) as integer
    return 100 \ n
end function
function Out_( byval n as integer ) as integer
    dim as integer a( 0 to 3 )
    return a( n )
end function
dim shared gv as integer = 5
function ReadsG( ) as integer
    return gv
end function
function Prints( ) as integer
    print "hi"
    return 1
end function
function Sn( byval d as double ) as double
    return sin( d )
end function
function Outer( byval n as integer ) as integer
    return Div( n - 2 )
end function
function CallsExt( ) as integer
    return ext( 1 ) + 1
end function
function WritesLit( ) as integer
    dim as ubyte ptr p = cast( ubyte ptr, @"ab" )
    p[0] = 65
    return p[0]
end function
const R1 = Inf( 1 )             '' TKO1386: the step limit
const R2 = Deep( 0 )            '' TKO1386: the depth limit
const R3 = Div( 0 )             '' TKO1386: a trap
const R4 = Out_( 9 )            '' TKO1386: out of bounds
const R5 = ReadsG( )            '' TKO1386: a variable
const R6 = Prints( )            '' TKO1386: the runtime
const R7 = Sn( 1 )              '' TKO1386: sin
const R8 = Outer( 2 )           '' TKO1386: two frames deep
const R9 = CallsExt( )          '' TKO1386: no body to run
const R10 = WritesLit( )        '' TKO1386: a string literal written
dim shared gs as integer = Div( 0 )                 '' TKO1386: a shared too
sub P( )
    static ss as double = Sn( 2 )                   '' TKO1386: and a static
end sub
print R1, R2, R3, R4, R5, R6, R7, R8, R9, R10
'' Stage 3: a UDT whose value holds an address -- a local's, from the sandbox -- or that reads one
'' of the program's variables to make it.
type WithPtr
    as integer ptr p
    as long n
end type
function MkLocalAddr( ) as WithPtr
    dim as integer y
    dim as WithPtr w
    w.p = @y
    return w
end function
function MkStaticAddr( ) as WithPtr
    static as integer x
    dim as WithPtr w
    w.p = @x
    return w
end function
dim shared wl as WithPtr = MkLocalAddr( )           '' TKO1386: an address in the value
dim shared ws as WithPtr = MkStaticAddr( )          '' TKO1386: a variable
dim shared wt( 1 ) as long = { Div( 0 ), 1 }        '' TKO1386: a { } list too
print wl.n, ws.n, wt( 0 )
