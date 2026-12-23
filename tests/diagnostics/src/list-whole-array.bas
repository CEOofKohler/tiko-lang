'' A whole array as one value of a list: fbc 1.10.1's 7, 24 or 181. (1.20 takes some and stores 0.)
type T : a as long : b as long : end type
type Y : s as string : b as long : end type
type V : a( 0 to 1 ) as long : b as long : end type
dim arr( 0 to 3 ) as long, sa( 0 to 1 ) as string
dim x as T
x = type( arr( ), 2 )
x = type( 2, arr( ) )
x = type( arr( ) )
dim x1 as T = type<T>( arr( ), 1 )
dim x2 as Y = ( sa( ), 1 )
dim x3 as V = ( arr( ), 1 )
dim x4( 0 to 1 ) as T = { ( arr( ), 1 ), ( 1, 2 ) }
dim x5 as T ptr = new T( arr( ), 1 )
