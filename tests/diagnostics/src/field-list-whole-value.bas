'' A WHOLE VALUE THAT NO FIELD TAKES, A STRING FOR A NUMBER AT THE TOP OF A LIST, AND A FIELD THAT
'' HOLDS A STRING AND HAS AN 'operator let'. Each marked line is refused by fbc 1.10.1 alone, with
'' the error it names, or ("drops") compiled with the initialiser thrown away: the value is not
'' evaluated and the object stays zero -- fbc's issue #519, which tiko refuses, as it does for
'' 'dim v as Vec = ( "A" )' (udt-init-string). tiko copied k1's bytes, stored a string's address in a
'' number, called the let, or stopped on TKO0994. src/symbols/objlist.tiko.
type K : v as int32 : end type
type VL
    n as int32
    declare operator let( byval x as K )
    declare operator let( byval x as string )
end type
operator VL.let( byval x as K )
    n = x.v
end operator
operator VL.let( byval x as string )
    n = len( x )
end operator
type Q : a as int32 : b as int32 : c as int32 : end type
type NM : a as int32 : x as string * 8 : b as int32 : end type
type SL
    t as string
    declare operator let( byval x as string )
end type
operator SL.let( byval x as string )
    t = x
end operator
type SLt : a as int32 : x as SL : b as int32 : end type
type SC
    t as string
    declare constructor( byval x as string )
    declare constructor( )
end type
constructor SC( byval x as string )
    t = x
end constructor
constructor SC( )
end constructor
type SCt : a as int32 : x as SC : b as int32 : end type
dim shared as K k1 = ( 7 )
dim shared as string s1
type DV extends VL : declare constructor( ) : end type
type DL extends SLt : declare constructor( ) : end type
type DC extends SCt : declare constructor( ) : end type
constructor DV( )
    base( k1 )                                          '' fbc: drops
end constructor
constructor DL( )
    base( 1, s1, 2 )                                    '' fbc: 1
end constructor
constructor DC( )
    base( 1, s1, 2 )                                    '' fbc: 1
end constructor
type WV : r as VL = ( k1 ) : end type                   '' fbc: drops
type WS : r as VL = ( s1 ) : end type                   '' fbc: drops
type WQ : r as Q = ( 1, 2, s1 ) : end type              '' fbc: 24
type WL : r as SLt = ( 1, s1, 2 ) : end type            '' fbc: 7
type WC : r as SCt = ( 1, s1, 2 ) : end type            '' fbc: 7
dim as VL r1 = ( k1 )                                   '' fbc: drops
dim as VL r2 = type<VL>( k1 )                           '' fbc: 9
dim as VL ptr r3 = new VL( k1 )                         '' fbc: 9
dim as VL r4( 0 to 1 ) = { k1, 3 }                      '' fbc: 24
dim as VL r5 = type<VL>( s1 )                           '' fbc: 9
dim as VL ptr r6 = new VL( s1 )                         '' fbc: 9
dim as Q q1 = type<Q>( s1, 1, 2 )                       '' fbc: 7
dim as Q ptr q2 = new Q( s1, 1, 2 )                     '' fbc: 7
dim as NM m1 = type<NM>( 1, 5, 2 )                      '' fbc: 24
dim as SLt t1 = ( 1, s1, 2 )                            '' fbc: 7
dim as SLt t2 = type<SLt>( 1, s1, 2 )                   '' fbc: 1
dim as SLt ptr t3 = new SLt( 1, s1, 2 )                 '' fbc: 1
dim as SL t4 = ( s1 )                                   '' fbc: 24
dim as SCt ptr c1 = new SCt( 1, s1, 2 )                 '' fbc: 1
