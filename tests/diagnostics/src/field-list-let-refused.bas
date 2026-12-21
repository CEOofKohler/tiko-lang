'' A field whose type has an 'operator let', given an object or a string in a field list: the let is
'' not called. fbc 1.10.1 refuses each marked line alone with error 24 -- VL's first field, a long,
'' takes neither -- and fills a 'zstring * 8' first field with the string (field-list-str-leaf-run).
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
type VLt : a as int32 : x as VL : b as int32 : end type
type PL : n as int32 : end type
type PLt : a as int32 : x as PL : b as int32 : end type
dim shared as K k1 = ( 7 )
dim shared as string s1
type DK extends VLt : declare constructor( ) : end type
type DS extends VLt : declare constructor( ) : end type
type WK : r as VLt = ( 1, k1, 2 ) : end type             '' 24
type WS : r as VLt = ( 1, s1, 2 ) : end type             '' 24
constructor DK( )
    base( 1, k1, 2 )                                     '' 24
end constructor
constructor DS( )
    base( 1, s1, 2 )                                     '' 24
end constructor
dim as VLt a1 = ( 1, k1, 2 )                             '' 24
dim as VLt a2 = type<VLt>( 1, k1, 2 )                    '' 24
dim as VLt ptr a3 = new VLt( 1, k1, 2 )                  '' 24
dim as VLt a4 = ( 1, s1, 2 )                             '' 24
dim as VLt a5 = type<VLt>( 1, s1, 2 )                    '' 24
dim as VLt ptr a6 = new VLt( 1, s1, 2 )                  '' 24
dim as VLt a7 = type<VLt>( 1, "abc", 2 )                 '' 24
dim as VLt a8 = type<VLt>( 1, ( s1 ), 2 )                '' 24
dim as VLt a9 = type<VLt>( 1, ( k1 ), 2 )                '' 24
dim as PLt c1 = type<PLt>( 1, s1, 2 )                    '' 24: and with no let
dim as VLt b1 = type<VLt>( 1, 6, 2 )
