' a chain of constants, each made from the last, is constant however long it is
const C0 = 100
const C1 = C0 + 1
const C2 = C1 + 1
const C3 = C2 + 1
const C4 = C3 + 1
const C5 = C4 + 1
const C6 = C5 + 1
const C7 = C6 + 1
const C8 = C7 + 1
const C9 = C8 + 1
const C10 = C9 + 1
const C11 = C10 + 1
const C12 = C11 + 1
const C13 = C12 + 1
const C14 = C13 + 1
const C15 = C14 + 1
const C16 = C15 + 1
const C17 = C16 + 1
const C18 = C17 + 1
const C19 = C18 + 1
const C20 = C19 + 1
const C21 = C20 + 1
const C22 = C21 + 1
const C23 = C22 + 1
const C24 = C23 + 1
const C25 = C24 + 1
const C26 = C25 + 1
const C27 = C26 + 1
const C28 = C27 + 1
const C29 = C28 + 1
const C30 = C29 + 1
const C31 = C30 + 1
const C32 = C31 + 1
const C33 = C32 + 1
const C34 = C33 + 1
const C35 = C34 + 1
const C36 = C35 + 1
const C37 = C36 + 1
const C38 = C37 + 1
const C39 = C38 + 1
const C40 = C39 + 1
enum Ids
    First = C40
    Second
end enum
type Buffer
    as ubyte b(0 to C40)
end type
print "chain"; C40; cint( First ); cint( Second ); sizeof( Buffer )
dim as string * C20 txt
print "text"; len( txt )
dim as integer id = 140
select case as const id
case C40  : print "case C40"
case else : print "case else"
end select
dim shared as double half = C40 / 8
print "half "; half

const as double D0 = 0.5
const as double D1 = D0 + 0.25
const as double D2 = D1 + 0.25
const as double D3 = D2 + 0.25
const as double D4 = D3 + 0.25
const as double D5 = D4 + 0.25
const as double D6 = D5 + 0.25
const as double D7 = D6 + 0.25
const as double D8 = D7 + 0.25
const as double D9 = D8 + 0.25
const as double D10 = D9 + 0.25
const as double D11 = D10 + 0.25
const as double D12 = D11 + 0.25
const as double D13 = D12 + 0.25
const as double D14 = D13 + 0.25
const as double D15 = D14 + 0.25
const as double D16 = D15 + 0.25
const as double D17 = D16 + 0.25
const as double D18 = D17 + 0.25
const as double D19 = D18 + 0.25
const as double D20 = D19 + 0.25
dim shared as double deep = D20
print "deep "; deep; D20
