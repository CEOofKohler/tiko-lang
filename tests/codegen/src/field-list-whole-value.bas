'' The neighbours of field-list-whole-value (diagnostics) that fbc 1.10.1 accepts, and what it prints:
'' a number for a type with an 'operator let( byval as K )' fills its first field and calls no let,
'' in every form; a whole object of the type itself is copied; a string fills a 'string * 8' at the
'' top of 'type<T>( )'; '*zp' is the first character of the string, at the top of a list too.
type K : v as int32 : end type
type VL
    n as int32
    declare operator let( byval x as K )
end type
operator VL.let( byval x as K )
    print "let";
    n = x.v
end operator
type Q : a as int32 : b as int32 : c as int32 : end type
type NM : a as int32 : x as string * 8 : b as int32 : end type
type O : a as int32 : x as VL : end type
type DV extends VL : declare constructor( ) : end type
constructor DV( )
    base( 5 )
end constructor
type WV : r as VL = ( 5 ) : end type
dim as zstring ptr zp = @"H"
dim as VL r1 = ( 5 )
dim as VL r2 = type<VL>( 5 )
dim as VL ptr r3 = new VL( 5 )
dim as DV r4
dim as WV r5
dim as VL r6( 0 to 1 ) = { ( 5 ), ( 3 ) }
dim as O r7 = ( 1, ( 5 ) )
dim as VL v0 = ( 9 )
dim as VL r8 = ( v0 )
dim as NM m1 = type<NM>( 1, "ab", 2 )
dim as Q q1 = type<Q>( *zp, 2, 3 )
dim as Q ptr q2 = new Q( *zp, 2, 3 )
print r1.n; r2.n; r3->n; r4.n; r5.r.n
print r6( 0 ).n; r6( 1 ).n; r7.a; r7.x.n; r8.n
print m1.a; left( m1.x, 2 ); m1.b
print q1.a; q1.b; q1.c; q2->a
