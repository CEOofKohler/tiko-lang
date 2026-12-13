function Need( of T )( byref v as T ) as T
    when T is Arithmetic
        return v + 1
    else
        static_fail "Need wants a number"
    end when
end function
dim as int32 x = 1
print Need( x )
dim as string s = "a"
print Need( s )
sub Bad( byval n as int32 )
    when n > 1
        print n
    end when
end sub
