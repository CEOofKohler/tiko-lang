type T
    z as integer
    w( 3 ) as long
end type
sub F( )
end sub
dim shared v as long
dim shared t1 as T
dim shared n as long
dim shared arr( 3 ) as long
dim shared e1 as uinteger = cuint( @F ) + 1
dim shared e2 as uinteger = not cuint( @F )
dim shared e3 as any ptr = cptr( byte ptr, @v ) + 1
dim shared e4 as uinteger = cuint( @t1.z )
dim shared e5 as uinteger = cuint( @arr( n ) )
dim shared e6 as integer = @arr( 1 ) - @arr( 0 )
dim shared e7( 1 ) as uinteger = { cuint( @F ), cuint( @F ) + 0 }
dim shared e8 as long = cuint( @F )
dim shared e9 as uinteger = clng( cuint( @F ) )
sub L( byval x as long )
    dim y as long
    static s1 as uinteger = cuint( @x )
    static s2 as uinteger = cuint( @y )
end sub
