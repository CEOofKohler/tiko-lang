type Bx( of T ) : w as T : declare constructor( ) : declare constructor( n as T ) : declare destructor( ) : declare sub s( ) : end type
namespace N : type Cx( of T ) : w as T : declare constructor( ) : end type : end namespace
constructor Bx( )
    this.w = 5
end constructor
constructor Bx( n as long )
    this.w = n
end constructor
destructor Bx( )
    print "gone"
end destructor
constructor Bx( of T )( n as T )
    this.w = n
end constructor
sub Bx( of T ).s( )
    print this.w
end sub
