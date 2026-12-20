%{
#include <stdio.h>
%}

%%
"//".*                  { printf("%s\n", yytext); }
"/*"([^*]|\*+[^*/])*\*+"/"  { printf("%s\n", yytext); }
.|\n                    ;
%%

int main()
{
    printf("Enter the program:\n");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}
