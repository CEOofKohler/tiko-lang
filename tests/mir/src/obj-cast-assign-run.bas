'' An object's 'operator cast' where fbc 1.10.1 runs it (tests/mir/obj-cast-assign-run.test):
'' a cast to a type that owns a string, assigned to every kind of target, and 'this' read as
'' its object, through a numeric cast, in every position a value goes.

type S
    as string s
end type

type C1
    as int32 k
    declare operator cast( ) as S
end type

operator C1.cast( ) as S
    dim as S r
    r.s = "hello" & k
    return r
end operator

type H
    as S f
end type

dim shared as S gsh

sub ParmR( byref p as S, byref c as C1 )
    p = c
    print "parm [" & p.s & "]"
end sub

sub ParmV( byval p as S, byref c as C1 )
    p = c
    print "parmv [" & p.s & "]"
end sub

function Ret2( byref c as C1 ) as S
    function = c
end function

type TL
    as int32 v = 4
    declare operator cast( ) as int32
    declare sub M( )
    declare function R( ) as int32
    declare function R2( ) as int32
end type

operator TL.cast( ) as int32
    return v + 1
end operator

sub TakeL( byval x as int32 )
    print "arg"; x
end sub

sub TakeD( byval x as float64 )
    print "argd"; x
end sub

function TL.R( ) as int32
    return this
end function

function TL.R2( ) as int32
    function = this
end function

sub TL.M( )
    dim as int32 a = this
    print "dim"; a
    dim as int32 b
    b = this
    print "asg"; b
    TakeL( this )
    TakeD( this )
    dim as integer c = this
    print "int"; c
    dim as float64 e = this
    print "dbl"; e
end sub

type TS
    as int32 k = 7
    declare operator cast( ) as S
    declare sub M( )
end type

operator TS.cast( ) as S
    dim as S r
    r.s = "obj" & k
    return r
end operator

sub TS.M( )
    dim as S x
    x = this
    print "this asg [" & x.s & "]"
    dim as S y = this
    print "this dim [" & y.s & "]"
end sub

sub Main( )
    dim as C1 cst1
    cst1.k = 1
    dim as S t
    t = cst1
    print "local [" & t.s & "]"
    cst1.k = 2
    t = cst1
    print "again [" & t.s & "]"
    gsh = cst1
    print "shared [" & gsh.s & "]"
    dim as H h
    h.f = cst1
    print "field [" & h.f.s & "]"
    dim as S u
    ParmR( u, cst1 )
    print "after parm [" & u.s & "]"
    ParmV( u, cst1 )
    dim as S ar(1)
    ar(1) = cst1
    print "arr [" & ar(1).s & "]"
    dim as S ptr pp = new S
    *pp = cst1
    print "ptr [" & pp->s & "]"
    delete pp
    print "ret2 [" & Ret2( cst1 ).s & "]"
    print "cast [" & cast( S, cst1 ).s & "]"
    dim as TL tl1
    tl1.M( )
    print "ret"; tl1.R( )
    print "ret2"; tl1.R2( )
    dim as TS ts1
    ts1.M( )
end sub

Main( )
