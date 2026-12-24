' A module's own variable gives way to the C function of its name; one that links by its name
' does not, because another object file looks for that spelling.
extern "c"
    extern ceil as long
end extern
dim ceil as long = 9
dim shared floor as long = 3
dim shared truncf as long = 4
dim shared floors as long = 5
print floor, truncf, floors, ceil
