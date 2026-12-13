'' A sum whose variants share a line (sumline-run.test): 'Empty, Disk( r as float64 )' was read as
'' a plain enum, because only a line's FIRST member was looked at for 'Name(', and Disk's call then
'' stopped the build (TKO0994, 0.2.1). Every member of a line counts now; a plain enum written on
'' one line stays plain.

enum Shape
    Empty, Disk( r as float64 )
    Rect( w as int32, h as int32 ), Dot, Pt( x as int32 )
end enum

enum Plain
    A, B = 5, C
end enum

function Name_( byref s as Shape ) as string
    return match s
        Empty        => "empty"
        Disk( r )    => "disk " & r
        Rect( w, h ) => "rect " & (w * h)
        Dot          => "dot"
        Pt( x )      => "pt " & x
    end match
end function

dim as Shape s = Disk( 2.5 )
print Name_( s )
s = Rect( 3, 4 )
print Name_( s )
s = Shape.Pt( 7 )
print Name_( s )
s = Dot
print Name_( s )
dim as Shape e
print Name_( e )
print A; B; C
