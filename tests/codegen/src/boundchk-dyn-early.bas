'' An index before the last one is checked as soon as it is evaluated, so 'late' is not
'' printed; and an array never dimensioned is named as that, not as one of 0 to 0.
dim shared m( any, any ) as long
function Late( ) as long
    print "late"
    return 0
end function
print m( 3, Late( ) )
