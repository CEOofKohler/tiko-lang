'' 'name :' IS A CALL ONLY WHEN fbc SEES A PROCEDURE 'name' THERE -- parser-label.bas looks
'' the name up, so a procedure in a namespace the cursor is not in, reached by no 'using',
'' leaves 'name :' a label. Each case below was compiled with fbc 1.10.1 (gas64) and run:
''
''   declared in an included file                     call   (fbc: "Argument count mismatch")
''   in namespace ns, 'name :' outside it             LABEL
''   in namespace sib, 'name :' in namespace other    LABEL
''   a TYPE's static member, 'name :' outside it      LABEL
''   in namespace ns, 'name :' in ns reopened, in
''     ns.inner, in the body of 'sub ns.T( )'         call
''   in namespace ns, 'name :' after 'using ns'       call
''
'' (fbc says LABEL for the last when a 'goto name' comes before it: the GOTO's label symbol
'' is found ahead of the one 'using' reaches. tiko says call there; not reproduced.)
#include "label-vs-ns-proc.bi"
namespace ns
    declare sub nsout( )
    declare sub nsin( )
    declare sub nsinner( )
    declare sub nsqual( )
    declare sub nsusing( )
    declare sub T( )
    namespace inner
        declare sub U( )
    end namespace
end namespace
namespace sib
    declare sub sibfail( )
end namespace
type UT
    as long x_
    declare static sub utfail( )
end type
namespace other
    sub V( )
        sibfail : print "a label: sib's procedure is not seen in other"
    end sub
end namespace
sub W( )
    nsout : print "a label: ns's procedure is not seen outside ns"
    utfail : print "a label: a static member is not a bare name"
    incfail : print "a call: the included declaration is seen"
end sub
namespace ns
    sub X( )
        nsin : print "a call: inside ns, reopened"
    end sub
    sub inner.U( )
        nsinner : print "a call: inside ns.inner"
    end sub
end namespace
sub ns.T( )
    nsqual : print "a call: the body of 'sub ns.T'"
end sub
sub Y( )
    using ns
    nsusing : print "a call: after 'using ns'"
end sub
