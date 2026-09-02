%{
#include <stdio.h>
%}

%%

[0-9][0-9]\/[0-9][0-9]\/[0-9][0-9][0-9][0-9] { printf("Valid DOB: %s\n", yytext); }

[0-9]+ { printf("Invalid DOB: %s\n", yytext); }

. { printf("Invalid DOB\n"); }

%%

int yywrap()
{
return 1;
}

int main()
{
printf("Enter DOB: ");
yylex();
return 0;
}