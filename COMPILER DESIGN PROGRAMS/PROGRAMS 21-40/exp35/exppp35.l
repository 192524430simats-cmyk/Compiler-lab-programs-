%{
#include <stdio.h>
%}

%%

[0-9]       { printf("It is a digit: %s\n", yytext); }

.           { printf("It is not a digit: %s\n", yytext); }

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter a character: ");
    yylex();
    return 0;
}