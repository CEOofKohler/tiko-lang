'' 0022 generators: 'yield' and 'generator' are names like any other outside a generator body;
'' 'yield' used as a statement there is undeclared, with a note saying why.
dim shared as int32 generator = 1

function F( ) as int32
    dim as int32 yield = 2
    return generator + yield
end function

sub G( )
    yield 3
end sub
