'' IN A CONST METHOD THE OBJECT IS CONST ALL THE WAY DOWN: a field of a field, an element of an array
'' field and a character of a string field, by any statement. Only 'n = 5' and 'this.n = 5' were asked.
type Part
    n as integer
end type
type Root
    r as integer
end type
type Whole extends Root
    n as integer
    s as string
    list( 0 to 1 ) as integer
    p as Part
    q as Part ptr
    declare const sub Look( )
    declare sub Change( )
end type

sub Whole.Look( )
    dim as integer x = 7
    dim as Whole other
    this.p.n = 5                            '' 22
    p.n = 5                                 '' 23
    list( 0 ) = 6                           '' 24
    this.list( 1 ) += 6                     '' 25
    s[0] = 65                               '' 26
    with this
        .p.n = 5                            '' 28
    end with
    r = 5                                   '' 30
    swap n, x                               '' 31
    read this.n                             '' 32
    lset s, "x"                             '' 33
    mid( s, 1, 1 ) = "x"                    '' 34
    '' fine: another object, what a pointer points at, and reading
    q->n = 5
    this.q->n = 5
    q[0].n = 5
    other.p.n = 5
    other.list( 0 ) = p.n
    with other
        .p.n = 5
    end with
    swap other.n, x
    x = p.n + list( 0 ) + s[0] + r
end sub

sub Whole.Change( )
    this.p.n = 5
    list( 0 ) = 6
    s[0] = 65
    r = 5
    swap n, p.n
end sub
data 1
