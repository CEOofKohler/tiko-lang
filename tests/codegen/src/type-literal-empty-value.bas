'' 'type<T>( )', 'type( )' and 'T( )' over a type that declares no constructor, in every place a
'' value goes. fbc writes the constructor when T holds, anywhere in it, a '= value', a string or
'' a constructed member. Expected output is fbc 1.10.1's, plain, -exx and -O 2.
type MI : q as long = 42 : end type
type MC
    q as long
    declare constructor( )
end type
constructor MC( )
    this.q = 7
end constructor
type MS : s( 0 to 1 ) as string : end type
type MN : s as string = "a text" : end type
dim shared calls as long
function Tick( ) as long
    calls += 1
    return calls
end function

type TValue : y as long : m as MI : z as long : end type
type TValues : y as long : m( 0 to 2 ) as MI : z as long : end type
type TMades : y as long : m( 0 to 2 ) as MC : z as long : end type
type TTexts : y as long : s( 0 to 2 ) as string : z as long : end type
type TNote : y as long : m as MN : z as long : end type
type TDeep : y as long : m as MS : z as long : end type
type TBits : y as long : a : 4 as ulong : b : 4 as ulong = 6 : z as long : end type
type TBitsIn : y as long : m as TBits : z as long : end type
type TAny : y as long : a as long = any : z as long : end type
type TBase extends TValues : w as long : end type
type TCall : y as long : m( 0 to 1 ) as long = { Tick( ), Tick( ) } : z as long : end type
type TTable extends object : y as long : z as long : end type

'' Leaves a pattern where the next call's locals go, so an unbuilt value shows.
sub Dirty( )
    dim a( 0 to 1023 ) as ubyte
    for i as integer = 0 to 1023 : a( i ) = &hA5 : next
    if a( 9 ) = 0 then print "x"
end sub

function Show overload( byref v as const TValue ) as string
    return v.y & " " & v.m.q & " " & v.z
end function
function Show( byref v as const TValues ) as string
    return v.y & " " & v.m( 0 ).q & " " & v.m( 2 ).q & " " & v.z
end function
function Show( byref v as const TMades ) as string
    return v.y & " " & v.m( 0 ).q & " " & v.m( 2 ).q & " " & v.z
end function
function Show( byref v as const TTexts ) as string
    return v.y & " [" & v.s( 0 ) & v.s( 2 ) & "] " & v.z
end function
function Show( byref v as const TNote ) as string
    return v.y & " [" & v.m.s & "] " & v.z
end function
function Show( byref v as const TDeep ) as string
    return v.y & " [" & v.m.s( 0 ) & v.m.s( 1 ) & "] " & v.z
end function
function Show( byref v as TBits ) as string
    return v.y & " " & v.a & " " & v.b & " " & v.z
end function
function Show( byref v as TBitsIn ) as string
    return v.y & " " & v.m.b & " " & v.z
end function
function Show( byref v as const TAny ) as string
    return v.y & " " & v.z
end function
function Show( byref v as const TBase ) as string
    return v.m( 2 ).q & " " & v.w & " " & v.z
end function
function Show( byref v as const TTable ) as string
    return v.y & " " & v.z
end function
function Show( byref v as const TCall ) as string
    return v.y & " " & (v.m( 1 ) - v.m( 0 )) & " " & v.z
end function

#macro TryType( T )
    dim shared g##T as T = T( )
    dim shared h##T as T = type<T>( )
    dim shared u##T as T = type( )
    function Make##T( ) as T
        return type<T>( )
    end function
    sub Take##T( byval v as T, byref r as T = type( ) )
        print Show( v ); " |"; Show( r );
    end sub
    sub Try##T( )
        dim a as T = type<T>( )
        dim b as T = type( )
        dim c as T = T( )
        var d = type<T>( )
        static s as T = type<T>( )
        dim e( 0 to 1 ) as T = { type<T>( ), T( ) }
        print #T; " "; Show( a ); " |"; Show( b ); " |"; Show( c ); " |"; Show( d ); " |"; Show( s );
        print " |"; Show( e( 0 ) ); " |"; Show( e( 1 ) ); " |"; Show( g##T ); " |"; Show( h##T ); " |"; Show( u##T )
        a.y = 5 : b.y = 5 : c.y = 5 : e( 1 ).y = 5 : g##T.y = 5
        dim p as T ptr = @b
        a = type( ) : *p = type( ) : c = T( ) : e( 1 ) = type( ) : g##T = type<T>( )
        print "    "; Show( a ); " |"; Show( b ); " |"; Show( c ); " |"; Show( e( 1 ) ); " |"; Show( g##T );
        print " |"; Show( Make##T( ) ); " |"; type<T>( ).z; " |"; T( ).y; " |";
        Take##T( type<T>( ) )
        print " |";
        Take##T( type( ), type( ) )
        print
    end sub
    Dirty( )
    Try##T( )
#endmacro

TryType( TValue )
TryType( TValues )
TryType( TMades )
TryType( TTexts )
TryType( TNote )
TryType( TDeep )
TryType( TBits )
TryType( TBitsIn )
TryType( TAny )
TryType( TBase )
TryType( TTable )
TryType( TCall )

'' A value of a derived type, cut to its base; and each literal evaluates an initialiser once.
dim cut as TValues = type<TBase>( )
print Show( cut )
calls = 0
sub Once( byref v as TCall )
    print calls;
end sub
Once( type( ) ) : Once( type<TCall>( ) ) : Once( TCall( ) )
dim k as TCall = type<TCall>( )
print calls

'' 'x = type( )' goes through 'operator let', as 'x = type<T>( )' does.
dim shared lets as long
type TLet
    y as long
    m as MI
    declare operator let( byref r as const TLet )
end type
operator TLet.let( byref r as const TLet )
    lets += 1
    this.y = r.y : this.m.q = r.m.q + 1
end operator
sub Assign( )
    dim a as TLet, b( 0 to 1 ) as TLet
    a.y = 9
    a = type( ) : b( 1 ) = type( ) : a = type<TLet>( ) : a = TLet( )
    print lets; a.y; a.m.q; b( 1 ).m.q
end sub
Assign( )

'' A field's default value, which is built once; and redundant parentheses.
type OType : z as long : f as TCall = type<TCall>( ) : end type
type OBare : z as long : f as TNote = type( ) : end type
type OCall : z as long : f as TNote = TNote( ) : end type
type OTick : z as long : f as TCall = TCall( ) : end type
function Note( ) as TNote
    dim n as TNote
    n.y = 3
    return n
end function
sub Fields( )
    calls = 0
    dim a as OType, b as OBare, c as OCall, d as OTick
    print Show( a.f ); " |"; Show( b.f ); " |"; Show( c.f ); " |"; Show( d.f ); calls
    dim e as TNote = (type<TNote>( )), f as TNote = (type( )), g as TNote = (TNote( ))
    dim h as TNote = (Note( )), i as TNote = (h)
    f.y = 5 : f = (type( ))
    print Show( e ); " |"; Show( f ); " |"; Show( g ); " |"; Show( h ); " |"; Show( i )
end sub
Dirty( )
Fields( )

'' 'function = type( )' assigns a result built at entry: each object built is destroyed.
dim shared live as long
type MG
    q as long
    declare constructor( )
    declare destructor( )
end type
constructor MG( )
    live += 1 : this.q = 4
end constructor
destructor MG( )
    live -= 1
end destructor
type TGone : y as long : m as MG : end type
function Gone( ) as TGone
    function = type( )
end function
function Let2( ) as TLet
    function = type( )
end function
sub Results( )
    scope
        dim a as TGone = Gone( ), b as TGone = (type( )), c as TGone = (TGone( ))
        a = type( )
        print live; a.m.q; b.m.q; c.m.q;
    end scope
    print live;
    lets = 0
    dim d as TLet = (TLet( ))
    print lets; Let2( ).m.q; lets
end sub
Results( )
