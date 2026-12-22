'' 'UP', 'BC' and 'PC' are also globals of the terminal library, whose tgetent writes them.
sub up( ) : print "up" : end sub
sub bc( ) : print "bc" : end sub
common shared pc as integer
pc = 7
up( ) : bc( ) : print "pc"; pc
