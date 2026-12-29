'' RANDOMIZE uses the whole part of its seed: 1.9 seeds like 1, not like 2.
function SameSeq( byval seedA as double, byval seedB as double, byval algo as long ) as boolean
    dim as double got(0 to 2), v
    randomize seedA, algo
    for i as integer = 0 to 2
        got(i) = rnd
    next
    randomize seedB, algo
    for i as integer = 0 to 2
        v = rnd
        if v <> got(i) then return false
    next
    return true
end function

function YesNo( byval b as boolean ) as string
    if b then return "yes"
    return "no"
end function

'' 1.5 and 0.7 round up as 1.9 does; 2.5 rounds down to the even 2, where it belongs anyway
sub ShowAlgo( byref title as string, byval algo as long )
    print title; ": 1.9 like 1 "; YesNo( SameSeq( 1.9, 1, algo ) ); ", like 2 "; YesNo( SameSeq( 1.9, 2, algo ) ); _
        ", 1.5 like 1 "; YesNo( SameSeq( 1.5, 1, algo ) ); ", 0.7 like 0 "; YesNo( SameSeq( 0.7, 0, algo ) ); _
        ", 2.5 like 2 "; YesNo( SameSeq( 2.5, 2, algo ) ); ", 2 like 2 "; YesNo( SameSeq( 2, 2, algo ) )
end sub

ShowAlgo "default", 0
ShowAlgo "c library", 1
ShowAlgo "fast", 2
ShowAlgo "mersenne twister", 3
