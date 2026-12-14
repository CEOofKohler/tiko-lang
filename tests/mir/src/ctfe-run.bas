'' H5 stage 1b: each value computed TWICE -- once while compiling (a constant, a shared or a
'' static initialised by a call) and once by the same call at run time -- and printed side by
'' side. The two columns must agree; tests/mir/ctfe-run.test holds the pairs, checked by hand.

function Fact( byval n as integer ) as integer
    if n <= 1 then return 1
    return n * Fact( n - 1 )
end function

function SumTo( byval n as integer ) as integer
    dim as integer s = 0
    for i as integer = 1 to n
        s += i
    next
    return s
end function

'' A local array, a while loop and a nested call: the number of primes below n.
function Primes( byval n as integer ) as integer
    dim as boolean composite( 0 to 199 )
    dim as integer count = 0, p = 2
    while p < n
        if composite( p ) = false then
            count += 1
            dim as integer k = p * p
            while k < n
                composite( k ) = true
                k += p
            wend
        end if
        p += 1
    wend
    return count
end function

function Twice( byval x as integer ) as integer
    return x + x
end function

function Pick( byval k as integer ) as integer
    select case k
    case 1 : return 10
    case 2, 3 : return 20
    case 4 to 9 : return 30
    case else : return -1
    end select
end function

function Half( byval d as double ) as double
    return d / 2
end function

function Third( byval f as single ) as single
    return f / 3
end function

'' Wraps at 32 bits, as the program does.
function Wrap32( byval x as long ) as long
    return x * 65536 * 65536 + x * 3
end function

function Shifty( byval x as ulong ) as ulong
    return (x shr 3) xor (x shl 29)
end function

const K_FACT = Fact( 10 )
const K_SUM = SumTo( 100 )
const K_PRIMES = Primes( 200 )
const K_TWICE = Twice( K_SUM )            '' one computed constant from another
const K_PICK = Pick( 5 ) + Pick( 2 )
const K_UB as ubyte = Twice( 200 )        '' 400, at the constant's own width: 144
const K_NEG as short = Twice( -20000 )    '' -40000 wraps to 25536
const K_HALF = Half( 7 )
const K_THIRD as single = Third( 1 )
const K_WRAP = Wrap32( 5 )
const K_SHIFT = Shifty( &hDEADBEEF )

dim shared g_fact as integer = Fact( 12 )
dim shared g_half as double = Half( 0.1 )
dim shared g_k as integer = K_TWICE + 1

function UsesConst( ) as integer
    return K_PRIMES * 2               '' a computed constant inside a procedure
end function

sub Statics( )
    static s as integer = SumTo( 10 )
    static d as double = Half( 3 )
    s += 1
    print "static"; s; d
end sub

print "fact"; K_FACT; Fact( 10 )
print "sum"; K_SUM; SumTo( 100 )
print "primes"; K_PRIMES; Primes( 200 )
print "twice"; K_TWICE; Twice( SumTo( 100 ) )
print "pick"; K_PICK; Pick( 5 ) + Pick( 2 )
dim as ubyte rtUb = Twice( 200 )
print "ubyte"; K_UB; rtUb
dim as short rtNeg = Twice( -20000 )
print "short"; K_NEG; rtNeg
print "half"; K_HALF; Half( 7 )
dim as single rtThird = Third( 1 )
print "third"; K_THIRD; rtThird
print "wrap"; K_WRAP; Wrap32( 5 )
print "shift"; K_SHIFT; Shifty( &hDEADBEEF )
print "shared"; g_fact; Fact( 12 )
print "shared double"; g_half; Half( 0.1 )
print "shared from const"; g_k; Twice( SumTo( 100 ) ) + 1
print "in a procedure"; UsesConst( ); Primes( 200 ) * 2
Statics( )
Statics( )
