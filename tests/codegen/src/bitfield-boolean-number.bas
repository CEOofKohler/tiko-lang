'' A boolean bitfield asks of a number whether it is zero, and leaves its neighbours alone.
type Flags
    ready : 1 as boolean
    busy : 1 as boolean
    idle : 1 as boolean
    n : 4 as long
end type
type Preset
    on_ : 1 as boolean = 4
    off_ : 1 as boolean = 0
    n : 4 as long = 3
end type
type Holder
    set_ : 1 as boolean
    n : 4 as long
    declare sub Take( byval v as long )
end type
sub Holder.Take( byval v as long )
    set_ = v
end sub
#macro sh( what, f )
    print what & " " & f.ready & " " & f.busy & " " & f.idle & " " & f.n
#endmacro

dim as Flags f
f.n = 9
dim as long bits = 6, none = 0
f.ready = bits and 4
f.busy = 2
f.idle = 256
sh( "assign", f )
'' a fraction is rounded first, as for a field of any other type
dim as double half = 0.5
f.ready = half : f.busy = 0.7 : f.idle = -2.5
sh( "fraction", f )
f.ready = bits and 8 : f.busy = none : f.idle = 0.0
sh( "zero", f )
dim as boolean yes = true
f.ready = yes : f.busy = (bits = 5) : f.idle = (bits = 6)
sh( "boolean", f )

dim as Flags g = ( bits, none, 8, 5 )
sh( "list", g )
dim as Preset p
print "field " & p.on_ & " " & p.off_ & " " & p.n

g.ready = false
g.ready or= 4
sh( "or=", g )
g.ready and= none
sh( "and=", g )

dim as Holder s
s.n = 6
s.Take( 256 )
print "method " & s.set_ & " " & s.n

g.ready = 2 : g.busy = 0
swap g.ready, g.busy
sh( "swap", g )
