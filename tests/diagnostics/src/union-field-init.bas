'' A field initialiser on a union member is fbc 1.10.1's error 163 -- in a named union, an
'' anonymous one in a TYPE, a TYPE nested in one, and over a fixed-length string. The field
'' beside the union, 'h', keeps its initialiser.
union U1
    a as long = 5
    b as long
end union
type T2
    union
        type
            c as long = 6
            d as long
        end type
        e as long
    end union
end type
type T3
    union
        f as long
        g as long = 7
    end union
    h as long = 8
end type
type T4
    union
        m as zstring * 8 = "abc"
        n as long
    end union
end type
dim u as U1
print u.a
