'' tests/codegen/field-list-str-leaf-run.test: a string in a field list fills the first leaf of a
'' field whose type has 'operator let( byval as string )', and the let is not called.
type VZ
    z as zstring * 8
    declare operator let( byval x as string )
end type
operator VZ.let( byval x as string )
    print "let ";
    z = "LET"
end operator
type VZt
    a as int32
    x as VZ
    b as int32
end type
type VW
    n as int32
    z as zstring * 8
    declare operator let( byval x as string )
end type
operator VW.let( byval x as string )
    print "let ";
end operator
type VWt
    a as int32
    x as VW
    b as int32
end type
dim shared as string s1
s1 = "abc"
type DV extends VZt
    declare constructor( )
end type
constructor DV( )
    base( 1, s1, 2 )
end constructor
type W
    r as VZt = ( 1, s1, 2 )
end type

sub Show( byref t as const string, byref r as VZt )
    print t; r.a; " "; r.x.z; r.b
end sub

dim as VZt t1 = type<VZt>( 1, s1, 2 )
Show( "t", t1 )
dim as VZt d1 = ( 1, s1, 2 )
Show( "d", d1 )
dim as VZt ptr p1 = new VZt( 1, s1, 2 )
Show( "n", *p1 )
delete p1
dim as DV b1
Show( "b", b1 )
dim as W w1
Show( "f", w1.r )
dim as VZt q1 = type<VZt>( 1, "xyz", 2 )
Show( "l", q1 )
dim as VWt v1 = type<VWt>( 1, ( 5, s1 ), 2 )
print "w"; v1.a; v1.x.n; " "; v1.x.z; v1.b
