'' 'new Box( of T )( )' and 'type<Box( of T )>( )' over an instance with nothing to construct, inside
'' Box's own method and written out: refused per instance, as fbc-modern 1.20's error 9 is. An
'' instance holding a string has an implicit constructor, and the generic's own text is not judged.
type T0 : x as long : end type
type TS : s as string : end type
type Box( of T )
    v as T
    declare sub m( )
end type
sub Box( of T ).m( )
    dim r as Box( of T ) ptr = new Box( of T )( )
    delete r
end sub
dim b as Box( of T0 )
b.m( )
dim b2 as Box( of TS )
b2.m( )
dim p as Box( of T0 ) ptr = new Box( of T0 )( )
dim q as Box( of TS ) ptr = new Box( of TS )( )
dim r as Box( of T0 ) = type<Box( of T0 )>( )
dim s as Box( of TS ) = type<Box( of TS )>( )
