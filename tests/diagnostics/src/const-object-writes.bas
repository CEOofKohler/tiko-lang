'' A CONST OBJECT IS CONST ALL THE WAY DOWN, whatever statement writes it: a plain assignment to one of
'' its fields was the only one asked.
type Part
    n as integer
    declare sub Reset( )
    declare const function Peek( ) as integer
end type
sub Part.Reset( )
    n = 0
end sub
const function Part.Peek( ) as integer
    return n
end function
type T
    n as integer
    s as string
    list( 0 to 1 ) as integer
    p as Part
    q as Part ptr
end type
dim as T w
dim as integer m = 7
dim as string g = "abc"
w.q = new Part

sub Refused( byref k as const T )
    dim as integer x = 7
    dim as string z = "abc"
    swap k.n, x                             '' 29
    swap x, k.list( 0 )                     '' 30
    swap k.p.n, x                           '' 31
    read k.n                                '' 32
    input k.list( 1 )                       '' 33
    line input k.s                          '' 34
    lset k.s, z                             '' 35
    k.s[0] = 65                             '' 36
    mid( k.s, 1, 1 ) = "x"                  '' 37
    k.p.Reset( )                            '' 38
end sub

sub Fine( byref k as const T, byref o as T )
    dim as integer x = 7
    swap k.q->n, x                          '' the pointee is not const
    k.q->Reset( )
    x = k.p.Peek( ) + k.list( 0 ) + k.s[0]
    line input k.s, o.s                     '' k.s is the prompt
    swap o.n, x
    swap o.p.n, x
    read o.list( 0 )
    lset o.s, k.s
    o.s[0] = 65
    mid( o.s, 1, 1 ) = "x"
    o.p.Reset( )
end sub
swap w.n, m
lset w.s, g
data 1
