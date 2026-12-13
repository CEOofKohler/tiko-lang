type Money
    as int64 cents
    declare operator let( byref o as Money )
end type
operator Money.let( byref o as Money )
    cents = o.cents
end operator
operator < ( byref a as Money, byref b as Money ) as boolean
    return a.cents < b.cents
end operator
type Pt
    as int32 x, y
end type
interface IShape
    declare function Area( ) as float64
end interface
type Sq
    implements IShape
    as float64 s
    declare function Area( ) as float64 implements IShape.Area
end type
function Sq.Area( ) as float64
    return s * s
end function

function Smaller( of T as Ordered )( byref a as T, byref b as T ) as T
    if a < b then return a
    return b
end function
function Twice( of T as Arithmetic )( byval a as T ) as T
    return a + a
end function
function Kind( of T )( byref a as T ) as string
    when T is Plain andalso T is Equatable
        return "plain+eq"
    elsewhen T is Plain
        return "plain"
    elsewhen T is Ordered
        return "ordered"
    elsewhen T is IShape
        return "shape"
    else
        return "other"
    end when
end function
dim as int32 i = 3, j = 2
print Smaller( i, j ), Twice( i )
dim as Money m1, m2
m1.cents = 5 : m2.cents = 9
print Smaller( m1, m2 ).cents
dim as Pt p
dim as string s
dim as Sq q
type Animal extends object
    as int32 legs
end type
type Dog extends Animal
    as int32 tail
end type
function K( of T )( byref a as T ) as string
    when T is IShape
        return "shape " & str( a.Area( ) )
    elsewhen T is Animal
        return "animal " & str( a.legs )
    else
        return "neither"
    end when
end function
q.s = 3
dim as Dog dg : dg.legs = 4
print Kind( i ); " "; Kind( p ); " "; Kind( m1 ); " "; Kind( s ); " "; Kind( q )
print K( q ); " / "; K( dg ); " / "; K( i )
