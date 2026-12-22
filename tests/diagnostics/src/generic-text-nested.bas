'' A plain type nested in a generic one: judged for each instance of the outer, in its frame.
type N1
    as long a
    declare constructor( byval x as long )
end type
constructor N1( byval x as long )
    a = x
end constructor
type P0
    as long a, b
end type

type Box( of T )
    as T v
    type Inn
        as N1 ptr p = new N1( )
        as P0 ptr q = new P0( )
        as long z
    end type
    type Lit
        as P0 q = type<P0>( )
        as N1 r = type<N1>( )
    end type
    as Inn i
end type
dim as Box( of long ) b
dim as Box( of single ) c

'' no instance: silent
type Cup( of T )
    as T v
    type Inn
        as N1 ptr p = new N1( )
    end type
end type
