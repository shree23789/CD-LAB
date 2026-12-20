%{
#include <stdio.h>
int integer = 0, floating = 0;
%}

%%
[0-9]+\.[0-9]+    { floating++; }
[0-9]+            { integer++; }
[ \t\n]+          ;
.                 ;
%%

int main()
{
    printf("Enter the input:\n");
    yylex();

    printf("Number of Integer numbers = %d\n", integer);
    printf("Number of Floating-point numbers = %d\n", floating);

    return 0;
}

int yywrap()
{
    return 1;
}
