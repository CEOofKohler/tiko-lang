'' A misspelled sibling is still undeclared, though the real one is defined later.
type Box( of T )
    v as T
    declare sub Show( )
    declare sub Later( )
end type

sub Box( of T ).Show( )
    Latr( )
end sub

sub Box( of T ).Later( )
    print v
end sub

dim a as Box( of integer )
a.Show( )
dim b as Box( of double )
b.Show( )
