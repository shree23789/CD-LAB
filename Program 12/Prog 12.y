
%{
#include <stdio.h>
%}

%token NUMBER
%left '+' '-'
%left '*' '/'

%%
E : E '+' E  { $$ = $1 + $3; }
  | E '-' E  { $$ = $1 - $3; }
  | E '*' E  { $$ = $1 * $3; }
  | E '/' E  {
                if($3 == 0)
                {
                    printf("Division by zero error\n");
                    YYABORT;
                }
                $$ = $1 / $3;
             }
  | NUMBER   { $$ = $1; }
  ;
%%

int main()
{
    printf("Enter an expression: ");

    if(yyparse() == 0)
        printf("Result = %d\n", yylval);

    return 0;
}

int yyerror(char *s)
{
    printf("Invalid Expression\n");
    return 0;
}
