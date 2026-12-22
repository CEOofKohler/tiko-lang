type FF as FF_
sub g( of T )( byref r as FF = 0 )
  dim v as FF
  dim p as FF ptr = new FF
  delete p
  print sizeof( FF )
  dim h as sub( byval x as FF )
  for k as FF ptr = 0 to 3 : next
end sub
type Fwd( of T )
  as T q
  as FF w
  declare sub m( byref r as FF = 0 )
end type
sub use_( byref x as long )
  g( of long )( )
end sub
dim b as Fwd( of long )
