'' 'async' and 'await' are names everywhere but where they are keywords (0022 section 15.1):
'' 'async' only before 'sub' or 'function', 'await' only inside an async body.
dim as integer async = 1, await = 2
sub await_( )
end sub
type Holder
    as integer async
    as integer await
end type
dim as Holder h
h.async = async : h.await = await
print h.async + h.await
function NotAsync( ) as integer
    return await missing
end function
