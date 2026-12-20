'' An 'extern "c"' record's signed bitfield read through a type that extends it: C's sign extension,
'' as through a pointer to the record. The derived type's own bitfield keeps fbc's zero extension.
type TC extern "c"
    c1 : 3 as long
    c2 : 5 as long
end type
type TX extends TC
    x1 : 3 as long
end type
type TY extends TX
    z as long
end type
dim v as TX, w as TY
dim p as TC ptr = cast( TC ptr, @v )
v.c1 = -1 : v.c2 = -2 : v.x1 = -1
print v.c1; " "; v.c2; " "; p->c1; " "; p->c2; " "; v.x1
w.c1 = -2 : w.c2 = 7 : w.c2 -= 9 : w.x1 = -2
print w.c1; " "; w.c2; " "; w.x1
