'' A PRIVATE OR PROTECTED CONSTRUCTOR THAT TAKES ARGUMENTS, called from outside: only a constructor
'' with none, a copy and a 'dim' over the type's own call were asked. The type itself still calls it.
type Key
    as integer n
    declare static function Make( byval v as integer ) as Key
    declare static function MakePtr( byval v as integer ) as Key ptr
    declare constructor( byval s as string )
    private:
    declare constructor( byval v as integer )
    declare constructor( byval a as integer, byval b as integer )
end type
constructor Key( byval s as string ) : this.n = len( s ) : end constructor
constructor Key( byval v as integer ) : this.n = v : end constructor
constructor Key( byval a as integer, byval b as integer ) : this.n = a + b : end constructor
function Key.Make( byval v as integer ) as Key
    return Key( v, 1 )                      '' fine: inside the type
end function
function Key.MakePtr( byval v as integer ) as Key ptr
    dim as Key k = type<Key>( v )           '' fine, all three
    k = Key( v )
    return new Key( v )
end function

type Root
    as integer n
    declare constructor( )
    protected:
    declare constructor( byval v as integer )
    private:
    declare constructor( byval a as integer, byval b as integer )
end type
constructor Root( ) : end constructor
constructor Root( byval v as integer ) : this.n = v : end constructor
constructor Root( byval a as integer, byval b as integer ) : this.n = a + b : end constructor
type Leaf extends Root
    declare constructor( byval v as integer )
    declare constructor( byval a as integer, byval b as integer )
end type
constructor Leaf( byval v as integer )
    base( v )                               '' fine: protected
end constructor
constructor Leaf( byval a as integer, byval b as integer )
    base( a, b )                            '' 43: private
end constructor

sub Show( byref k as const Key ) : print k.n : end sub
function FromText( byval v as integer ) as string : return str( v ) : end function

sub Refused( )
    dim as Key ptr p = new Key( 5 )         '' 50
    p = new Key( 5, 1 )                     '' 51
    Show( Key( 7 ) )                        '' 52
    Show( type<Key>( 7 ) )                  '' 53
    dim as Key a = Key( 5, 1 )              '' 54
    dim as Key b = type<Key>( 5 )           '' 55
    dim as Key c = 5                        '' 56
    dim as Root d = Root( 5 )               '' 57
end sub

sub Fine( )
    dim as Key ptr p = new Key( "abc" )
    delete p
    Show( Key( "abc" ) )
    Show( type<Key>( "abc" ) )
    dim as Key a = Key( "abc" )
    dim as Key b = "abc"
    dim as Key c = FromText( 5 )            '' a string, whatever FromText takes
    dim as Key d = Key.Make( 5 )
    dim as Leaf e = Leaf( 5 )
end sub
