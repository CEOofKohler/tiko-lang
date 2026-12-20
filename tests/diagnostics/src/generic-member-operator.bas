type Bx( of T )
    v as T
end type
type Gt
    n as int32
    declare operator += ( of U )( byref x as const Bx( of U ) )
    declare operator let ( of U )( byref x as const Bx( of U ) )
    declare operator [] ( of U )( byref x as const Bx( of U ) ) as int32
private:
    declare operator -= ( of U )( byref x as const U )
end type
operator Gt.+= ( of U )( byref x as const Bx( of U ) )
    this.n += x.v
end operator
operator Gt.let ( of U )( byref x as const Bx( of U ) )
    this.n = x.v
end operator
operator Gt.[] ( of U )( byref x as const Bx( of U ) ) as int32
    return this.n + x.v
end operator
operator Gt.-= ( of U )( byref x as const U )
    this.n -= x
end operator
type Rt
    n as int32
    declare operator cast ( of U )( ) as U
    declare operator for ( of U )( )
end type
dim as Gt g
dim as int32 l = 4
dim as Bx( of int32 ) b
g += l
g = l
print g[ l ]
g[ b ] = 5
g -= l
