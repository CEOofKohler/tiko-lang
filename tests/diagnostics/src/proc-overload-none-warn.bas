sub f overload( byval a as string ) : end sub
sub f( byval a as double ) : end sub
sub take( byval p as sub( byval as long ) ) : end sub
dim p as sub( byval as long )
p = procptr( f )
p = @f
dim q as sub( byval as long ) = @f
take( @f )
take @f
dim m as function( byval as long, byval as long, byval as long ) as long
m = procptr( getmouse )
dim s1 as sub( byval as string )
s1 = procptr( sleep )
dim c1 as sub( byval as string, byval as string )
c1 = @screencontrol
