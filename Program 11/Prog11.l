
%{
#include "y.tab.h"
%}

%%
A       { return A; }
B       { return B; }
\n      { return 0; }
.       { return yytext[0]; }
%%

int yywrap()
{
    return 1;
}
