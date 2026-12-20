'' Generic member operators of an ordinary type -- see ../generic-member-operator-run.test.
type Gt
    n as int32
    via as ustring
    slots( 0 to 3 ) as int32
    declare operator += ( of U )( byref x as const U )
    declare operator += ( of U )( byval x as U ptr )
    declare operator += ( byval x as float64 )
    declare operator mod= ( of U )( byref x as const U )
    declare operator let ( of U )( byref x as const U )
    declare operator [] ( of U )( byref i as const U ) byref as int32
    declare sub Twice( )
end type
operator Gt.+= ( of U )( byref x as const U )
    this.n += cast( int32, x ) : this.via = "generic"
end operator
operator Gt.+= ( of U )( byval x as U ptr )
    this.n += cast( int32, *x ) : this.via = "pointer"
end operator
operator Gt.+= ( byval x as float64 )
    this.n += 100 : this.via = "ordinary"
end operator
operator Gt.mod= ( of U )( byref x as const U )
    this.n = this.n mod x
end operator
operator Gt.let ( of U )( byref x as const U )
    this.n = cast( int32, x ) * 2
end operator
operator Gt.[] ( of U )( byref i as const U ) byref as int32
    return this.slots( cast( int32, i ) )
end operator
sub Gt.Twice( )
    this += this.n
end sub
type Hold
    g as Gt
end type
function Inner( byref h as Hold ) byref as Gt
    return h.g
end function
sub AddTo( of T, V )( byref a as T, byref b as V )
    a += b
end sub

dim as Gt g, h
dim as int32 l = 4
dim as int64 q = 5
'' The cost pick: a generic, the more specialised one, an ordinary on its exact match.
g += l : print g.n; " "; g.via
g += q : print g.n; " "; g.via
g += @l : print g.n; " "; g.via
g += 1.5 : print g.n; " "; g.via
g mod= l : print g.n
'' 'let' from another type is the generic; from its own type it is still the copy.
g = l : h = g : print g.n; h.n
'' '[]' is a place: stored to, added to, its address taken, bound.
g[ l - 2 ] = 7 : g[ 2 ] += 5 : g[ q - 4 ] = 3
dim as int32 ptr p = @g[ 3 ]
dim byref as int32 r = g[ 0 ]
*p = 12 : r = 11
print g[ 0 ]; g[ 1 ]; g[ 2 ]; g[ 3 ]
'' Any target: this, a field, an array's element, through a pointer, a byref result, a T.
dim as Hold hh, ha( 0 to 1 )
dim as Hold ptr ph = @hh
g.Twice( ) : hh.g += l : ha( 1 ).g += l : ph->g += l : Inner( hh ) += l : AddTo( g, l )
print g.n; hh.g.n; ha( 1 ).g.n
