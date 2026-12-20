
%{
#include <stdio.h>
%}

%token LETTER DIGIT

%%
S : LETTER A { printf("Valid Identifier\n"); }
  ;

A : LETTER A
  | DIGIT A
  |
  ;
%%

int main()
{
    printf("Enter an identifier: ");
    yyparse();
    return 0;
}

int yyerror(char *s)
{
    printf("Invalid Identifier\n");
    return 0;
}
