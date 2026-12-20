type Bs
    n as int32
    declare operator += ( of U )( byref x as const U )
protected:
    declare function Prot( of T )( byval a as T ) as int32
private:
    declare function Priv( of T )( byval a as T ) as int32
end type
operator Bs.+= ( of U )( byref x as const U )
    this.n += x
end operator
function Bs.Prot( of T )( byval a as T ) as int32
    return 1
end function
function Bs.Priv( of T )( byval a as T ) as int32
    return 2
end function
type Dv extends Bs
    q as int32
    declare function Inside( byval l as int64 ) as int32
end type
function Dv.Inside( byval l as int64 ) as int32
    return this.Priv( l ) + Priv( l )
end function
dim as Dv d
dim as int64 l
print d.Prot( l )
print d.Priv( l )
d += l
