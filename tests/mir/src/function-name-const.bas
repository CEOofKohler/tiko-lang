'' 'const K = __function__' names the procedure K is declared in, wherever K is read; a pointer to the name
'' is as long as the name. tiko stopped on TKO0994 for the constant and said 1 for the size.
const K = __function__
namespace N
type T
    v as long
    declare constructor( )
    declare sub m( byval a as long )
end type
constructor T( )
    const C = __function__ & ": "
    print C; len( C ); sizeof( C ); K
end constructor
sub T.m( byval a as long )
    const WHO = __function__, ALT = "in " + WHO
    if a then print ALT; len( WHO ); asc( WHO )
    dim as string s = WHO : print s; "|"; ucase( WHO )
    dim as zstring ptr p = @WHO : print *p; K & WHO
    static as zstring * 20 z = WHO : print z
    print __function__ & "x"; len( __function__ ); __FUNCTION__
end sub
end namespace
dim as N.T t1
t1.m( 1 )
print K; len( K ); asc( K ); K & "a"; sizeof( K )
print sizeof( *@__function__ ); sizeof( __function__ ); len( __function__ )
