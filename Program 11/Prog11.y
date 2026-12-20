
%{
#include <stdio.h>
%}

%token A B

%%
S : A S B
  | A B
  ;
%%

int main()
{
    printf("Enter the string: ");
    if(yyparse() == 0)
        printf("Valid String\n");

    return 0;
}

int yyerror(char *s)
{
    printf("Invalid String\n");
    return 0;
}
