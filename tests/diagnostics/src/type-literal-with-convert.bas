'' 'type<P1>.x' over a P1 with no constructor converts '.x', and only a P1 is one.
type P1 : x as long : end type
type P2 : a as long : b as long : end type
type W : x as long = 9 : y as long = 3 : end type
dim ww as W
with ww
    dim q as P1 = type<P1>.x
    dim r as P2 = type<P2>.y
end with
