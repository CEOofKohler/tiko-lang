'' H5 stage 3 computes a UDT initialised by a call -- but not one with a DESTRUCTOR, in the type,
'' a base or a field: its value would be the global's image, and an image registers no
'' destructor. Each stays TKO0778, fbc's error 11.
type TD
    a as long
    declare destructor( )
end type
destructor TD( ) : end destructor
type Holder
    as long n
    as TD inner                                     '' a field with one
end type
type Derived extends TD                             '' a base with one
    as long m
end type
function makd( ) as TD
    dim as TD r
    return r
end function
function makh( ) as Holder
    dim as Holder h
    return h
end function
function makdv( ) as Derived
    dim as Derived d
    return d
end function
dim shared as TD d1 = makd( )                       '' TKO0778
dim shared as Holder d2 = makh( )                   '' TKO0778
dim shared as Derived d3 = makdv( )                 '' TKO0778
print d1.a, d2.n, d3.m
