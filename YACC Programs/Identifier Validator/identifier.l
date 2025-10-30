%{
    #include "y.tab.h"
%}

%%

[\n]                    { return '\n'; }
[A-Za-z_][A-Za-z0-9_]*  { return VALID; }
[^ \t\n]+               { return INVALID; }

%%

int yywrap() { return 1; }