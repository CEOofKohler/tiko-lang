type OldNode
    as long v
end type
declare function OldRound( byval d as double ) as long
private function Cents( byval d as double ) as long
    return d * 100
end function
