'' 'type<T>( )', 'type( )' and 'T( )' over a type with nothing to construct: fbc 1.10.1's error 9, and
'' 42 for 'T( )'. The last one has a constructor, and none that takes no argument: its 1.
type Plain : y as long : end type
type Over : y as long : m( 0 to 1 ) as Plain : end type
type Bits : y as long : a : 4 as ulong : end type
type Text : y as long : s as string * 8 : end type
type Stat : y as long : static s as string : end type
dim Stat.s as string
type Ptrs : y as long : p as string ptr : end type
type Gone : y as long : declare destructor( ) : end type
destructor Gone( )
end destructor
type Needs : y as long : declare constructor( byval a as long ) : end type
constructor Needs( byval a as long )
end constructor
sub Take( byref t as Text )
end sub
dim a1 as Over = type<Over>( )
dim a2 as Bits = type<Bits>( )
dim a3 as Text = type<Text>( )
dim a4 as Stat = type<Stat>( )
dim a5 as Ptrs = type<Ptrs>( )
dim b1 as Plain = type( )
dim b2 as Gone = type( )
dim b3 as Text = type( )
b1 = type( )
Take( type( ) )
dim c1 as Over = Over( )
dim c2 as Bits = Bits( )
dim c3 as Stat = Stat( )
dim d1 as Needs = type<Needs>( )
dim d2 as Needs = type( )
