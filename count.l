%{
#include <stdio.h>
int characters = 0, words = 0, spaces = 0, lines = 0;
%}

%%
[^\t\n ]+    { words++; characters += yyleng; }
" "          { spaces++; characters++; }
"\t"         { characters++; }
\n           { lines++; characters++; }
%%

int main()
{
    yyin = fopen("input.txt", "r");

    if(yyin == NULL)
    {
        printf("File not found\n");
        return 1;
    }

    yylex();

    printf("Characters = %d\n", characters);
    printf("Words = %d\n", words);
    printf("Spaces = %d\n", spaces);
    printf("Lines = %d\n", lines);

    fclose(yyin);
    return 0;
}

int yywrap()
{
    return 1;
}
