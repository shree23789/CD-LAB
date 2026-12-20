
%{
#include <stdio.h>
%}

%token NUMBER

%%
E : E '+' E
  | E '-' E
  | E '*' E
  | E '/' E
  | NUMBER
  ;
%%

int main()
{
    printf("Enter an expression: ");
    if(yyparse() == 0)
        printf("Valid Expression\n");

    return 0;
}

int yyerror(char *s)
{
    printf("Invalid Expression\n");
    return 0;
}
