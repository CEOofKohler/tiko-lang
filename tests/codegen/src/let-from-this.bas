'' 'x = this' and 'w.h = this' in a method call the type's 'operator let', as 'x = a' outside
'' does -- fbc-modern 1.10 counts 2 lets in the method, 3 in all. tiko took 'this' as the pointer
'' it is held in, matched no 'let' and copied the object bit for bit (found in 0022 P7: a channel
'' handle copied that way was freed under its owner). An initialiser already read it right.
type H
    as long v
    declare operator let( byref r as H )
    declare function Wrap( ) as long
end type
dim shared as long lets_
operator H.let( byref r as H )
    lets_ += 1
    v = r.v
end operator
type W
    as H h
end type
function H.Wrap( ) as long
    dim as W w
    w.h = this
    dim as H x
    x = this
    return w.h.v + x.v
end function
dim as H a
a.v = 3
print a.Wrap( ); lets_
dim as W w2
w2.h = a
print lets_
