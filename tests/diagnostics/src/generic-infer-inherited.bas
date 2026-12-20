type G
    k as int32
protected:
    prot as int32
private:
    priv as int32
    declare function Pf( ) as int32
end type
function G.Pf( ) as int32
    return 4
end function
type D extends G
    q as int32
    declare sub M( )
end type
function Id( of T )( byval a as T ) as int32
    return sizeof( T )
end function
sub D.M( )
    print Id( prot ) + Id( this.prot )
    print Id( priv )
    print Id( this.priv )
    print Id( Pf( ) )
end sub
dim as D gg
print Id( gg.prot )
print Id( gg.priv )
