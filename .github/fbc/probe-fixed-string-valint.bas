'' The number conversions of a full 'string * N' field use its N characters, as val( ) does.
type Rec
	id as string * 4
	qty as string * 4
	tail as zstring * 4
end type

dim as Rec r
r.id = "1234"
r.qty = "5678"
r.tail = ""

print val( r.id )
print valint( r.id )
print vallng( r.id )
print valuint( r.id )
print valulng( r.id )
print cint( r.id )
print clng( r.id )
