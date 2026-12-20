%{
#include <stdio.h>
#include <string.h>
int complex = 0;
%}

%%
[ \t\n]+       ;
"because"      { complex = 1; }
"although"     { complex = 1; }
"when"         { complex = 1; }
"while"        { complex = 1; }
"if"           { complex = 1; }
"since"        { complex = 1; }
"unless"       { complex = 1; }
.              ;
%%

int main()
{
    printf("Enter a sentence:\n");
    yylex();

    if(complex)
        printf("Complex Sentence\n");
    else
        printf("Simple Sentence\n");

    return 0;
}

int yywrap()
{
    return 1;
}
