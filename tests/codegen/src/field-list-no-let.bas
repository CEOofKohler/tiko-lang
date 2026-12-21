'' tests/codegen/field-list-no-let-run.test: a field list never calls a field's 'operator let'.
type VL
    as int32 n
    declare operator let( byval x as int32 )
end type
operator VL.let( byval x as int32 )
    print "let ";
    n = x * 100
end operator
type VLt
    as int32 a
    as VL x
    as int32 b
end type
type DV extends VLt
    declare constructor( )
end type
constructor DV( )
    base( 1, 6, 2 )
end constructor
type W
    as VLt r = ( 1, 6, 2 )
end type

sub Show( byref t as const string, byref r as VLt )
    print t; r.a; r.x.n; r.b
end sub

dim as VLt t1 = type<VLt>( 1, 6, 2 )
Show( "t", t1 )
dim as VLt d1 = ( 1, 6, 2 )
Show( "d", d1 )
dim as VLt ptr p1 = new VLt( 1, 6, 2 )
Show( "n", *p1 )
delete p1
dim as DV b1
Show( "b", b1 )
dim as W w1
Show( "f", w1.r )
dim as VLt q1 = type<VLt>( 1, ( 6 ), 2 )
Show( "p", q1 )
