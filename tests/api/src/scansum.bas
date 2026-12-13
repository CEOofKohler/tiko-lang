'' A sum in the scan (scan-sum.test).
enum Shape
    Empty
    Disk( r as float64 )
    Rect( w as int32, h as int32 )
end enum

dim as Shape a = Rect( 3, 4 )
