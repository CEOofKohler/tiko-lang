type TN
  as long a
  declare constructor( byval x as long )
end type
constructor TN( byval x as long ) : a = x : end constructor
type TM
  as long a
  declare constructor( byval x as long )
  declare constructor( byval x as long, byval y as long, byval z as long )
end type
constructor TM( byval x as long ) : a = x : end constructor
constructor TM( byval x as long, byval y as long, byval z as long ) : a = x : end constructor
type P0
  as long a
end type
sub f( of T )( )
  dim p1 as TN ptr = new TN( 1, 2 )
  dim p2 as TM ptr = new TM( 1, 2 )
  dim p3 as P0 ptr = new P0( 1, 2 )
  dim v1 as TN = type<TN>( 1, 2 )
  dim v2 as TN = TN( 1, 2 )
  dim v3 as P0 = type<P0>( 1, 2 )
end sub
type Box( of T )
  as T q
  as TN ptr p = new TN( 1, 2 )
  type Inn
    as TN ptr r = new TN( 1, 2 )
  end type
  as Inn i
  declare sub m( )
end type
sub Box( of T ).m( )
  dim v as P0 = type<P0>( 1, 2 )
  dim p as TN ptr = new TN( 1, 2 )
end sub
f( of long )( )
f( of single )( )
dim b as Box( of long )
b.m( )
