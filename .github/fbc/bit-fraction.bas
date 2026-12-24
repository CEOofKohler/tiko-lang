' a fraction into a boolean bitfield, by every way there is
type T
    a : 1 as boolean
    b : 1 as boolean
    c : 1 as boolean
end type
type P
    a : 1 as boolean = 0.5
    b : 1 as boolean = 1.5
    c : 1 as boolean = 0.7
end type
dim as double half = 0.5, more = 0.7, two = 2.5, neg = -0.5
dim as single hs = 0.5
#macro sh( what, x )
    print what & " " & x.a & " " & x.b & " " & x.c
#endmacro
dim as T x
x.a = half : x.b = more : x.c = two : sh( "assign", x )
x.a = neg : x.b = hs : x.c = 0.5 : sh( "assign 2", x )
dim as T y = ( half, more, two ) : sh( "list", y )
dim as T w = ( 0.5, 0.7, 2.5 ) : sh( "list const", w )
dim shared as T sx = ( 0.5, 0.7, 2.5 ) : sh( "shared", sx )
dim as P q : sh( "init", q )
x.a = false : x.b = false : x.c = false
x.a += 0.5 : x.b += 0.7 : x.c or= 4 : sh( "compound", x )
x.a = true : x.b = true : x.c = true
x.a *= 0.5 : x.b *= 0.7 : x.c -= 0.5 : sh( "compound 2", x )
