type GT( of T ) extends object
    declare function Pub( byval a as T ) as T
    declare function Bar( byval a as T ) as T
    private:
    declare function M( byval a as T ) as T
    as T f
    declare static function SM( byval a as T ) as T
    declare function Bar( ) as T
    protected:
    declare function PM( byval a as T ) as T
end type
function GT( of T ).M( byval a as T ) as T
    return a
end function
function GT( of T ).SM( byval a as T ) as T
    return a
end function
function GT( of T ).PM( byval a as T ) as T
    return a
end function
function GT( of T ).Bar( ) as T
    return f
end function
function GT( of T ).Bar( byval a as T ) as T
    return a + Bar( )
end function
function GT( of T ).Pub( byval a as T ) as T
    return M( a ) + this.M( a ) + SM( a ) + GT( of T ).SM( a ) + f + PM( a ) + Bar( )
end function
type Derived extends GT( of int32 )
    declare function Q( ) as int32
end type
function Derived.Q( ) as int32
    return PM( 2 ) + this.PM( 3 )
end function
type GTL as GT( of int32 )
dim as GT( of int32 ) g
dim as GT( of float64 ) h
dim as Derived dv
print g.Pub( 1 ), h.Pub( 1.5 ), dv.Q( ), g.Bar( 4 )
print g.M( 1 )
print h.f
print GTL.SM( 1 )
print h.SM( 1.5 )
print g.PM( 1 )
print h.Bar( )
