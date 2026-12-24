'' A number stored into a boolean bitfield is true when it is not zero.
type Flags
    ready : 1 as boolean
    busy  : 1 as boolean
    done_ : 1 as boolean
end type
dim as Flags f
dim as long bits = 6
f.ready = bits and 4
print f.ready
f.busy = 2
print f.busy
f.done_ or= 4
print f.done_
