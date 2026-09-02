%{
#include <stdio.h>
%}

%%
"#include"                  { printf("PREPROCESSOR : %s\n", yytext); }
"void"                      { printf("KEYWORD      : %s\n", yytext); }
"int"                       { printf("KEYWORD      : %s\n", yytext); }
"return"                    { printf("KEYWORD      : %s\n", yytext); }

[0-9]+                      { printf("NUMBER       : %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*      { printf("IDENTIFIER   : %s\n", yytext); }

\"[a-zA-Z ]*\"              { printf("STRING       : %s\n", yytext); }

"="                         { printf("OPERATOR     : %s\n", yytext); }
"+"                         { printf("OPERATOR     : %s\n", yytext); }
"-"                         { printf("OPERATOR     : %s\n", yytext); }
"*"                         { printf("OPERATOR     : %s\n", yytext); }
"/"                         { printf("OPERATOR     : %s\n", yytext); }

"("                         { printf("SPECIAL SYMBOL : %s\n", yytext); }
")"                         { printf("SPECIAL SYMBOL : %s\n", yytext); }
"{"                         { printf("SPECIAL SYMBOL : %s\n", yytext); }
"}"                         { printf("SPECIAL SYMBOL : %s\n", yytext); }
";"                         { printf("SPECIAL SYMBOL : %s\n", yytext); }
","                         { printf("SPECIAL SYMBOL : %s\n", yytext); }
"<"                         { printf("SPECIAL SYMBOL : %s\n", yytext); }
">"                         { printf("SPECIAL SYMBOL : %s\n", yytext); }

[ \t\n]+                    ;

.                           { printf("UNKNOWN      : %s\n", yytext); }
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
        printf("Error: sample.c file not found\n");
        return 1;
    }

    printf("LEXICAL ANALYZER OUTPUT\n");
    printf("=======================\n");

    yylex();

    fclose(yyin);

    return 0;
}