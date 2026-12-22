'' 'typeof( expr )' as the type of 'type<>', 'cast' and 'cptr'; 'type<W1>( w )' copy-constructs, and
'' nothing else is built; a type literal's values are its constructor's arguments.
dim shared as int32 made, gone
type T
    s as int32
    declare constructor( )
    declare constructor( byref o as T )
    declare destructor( )
end type
constructor T( ) : made += 1 : end constructor
constructor T( byref o as T ) : made += 1 : s = o.s : end constructor
destructor T( ) : gone += 1 : end destructor
type W1 : t as T : end type
type W2 extends W1 : k as int32 : end type
type U
    v as int32
    declare constructor( p as int32 ptr, n as int32 )
    declare constructor( n as int32, s as string )
end type
constructor U( p as int32 ptr, n as int32 ) : v = *p + n : end constructor
constructor U( n as int32, s as string ) : v = n * 10 + len( s ) : end constructor

sub Tally( byref what as string )
    print what; made; gone
    made = 0 : gone = 0
end sub
sub Take( byref w as W1 ) : print w.t.s; : end sub
sub TakeVal( byval w as W1 ) : print w.t.s; : end sub
function Ret( byref w as W1 ) as W1 : return type( w ) : end function
function Res( byref w as W1 ) as W1 : function = type( w ) : end function

sub Copies( )
    dim w as W1 : w.t.s = 5
    dim v as W2 : v.t.s = 6
    Tally( "start" )
    print type<W1>( w ).t.s; : Tally( " read" )
    print type<W1>( v ).t.s; : Tally( " derived" )
    Take( type<W1>( w ) ) : Tally( " byref" )
    TakeVal( type( w ) ) : Tally( " byval" )
    scope
        dim x as W1 = type<W1>( w ) : print x.t.s;
    end scope
    Tally( " dim" )
    print Ret( w ).t.s; : Tally( " return" )
    print Res( w ).t.s; : Tally( " function=" )
    w = type( v ) : print w.t.s; : Tally( " assign" )
end sub

dim as short s = 5
print type<typeof( 1 )>( 3 ); cast( typeof( 1 ), 3.7 ); type<typeof( s )>( 300000 ); cast( typeof( s ), 70000 )
print sizeof( cast( typeof( s ), 1 ) ); cptr( typeof( @s ), @s )[0]; type<int32>( 2.7 )
Copies( )
dim shared as int32 l = 5
dim a as U = type( @l, 1 )
dim b( 1 ) as U = { type( 2, "ab" ), type<U>( @l, 3 ) }
print a.v; type<U>( @l, 2 ).v; b( 0 ).v; b( 1 ).v
