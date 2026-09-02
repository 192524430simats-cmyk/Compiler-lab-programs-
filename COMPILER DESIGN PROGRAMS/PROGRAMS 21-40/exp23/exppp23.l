%{
#include <stdio.h>

int line = 1;
%}

%%
\n      { line++; printf("\n%d ", line); }
.       { printf("%s", yytext); }
%%

int yywrap()
{
    return 1;
}

int main()
{
    yyin = fopen("sample.c", "r");

    if (yyin == NULL)
    {
        printf("Error: Cannot open sample.c\n");
        return 1;
    }

    printf("%d ", line);
    yylex();

    fclose(yyin);
    return 0;
}