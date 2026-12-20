%{
#include <stdio.h>
int plus = 0, minus = 0;
%}

%%
"+"     { plus++; }
"-"     { minus++; }
\n      ;
.       ;
%%

int main()
{
    printf("Enter an expression:\n");
    yylex();

    printf("Number of + operators = %d\n", plus);
    printf("Number of - operators = %d\n", minus);

    return 0;
}

int yywrap()
{
    return 1;
}
