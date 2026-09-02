%{
#include <stdio.h>
#include <string.h>

int valid_url(char *url)
{
    if (strncmp(url, "http://", 7) == 0)
        return 1;

    if (strncmp(url, "https://", 8) == 0)
        return 1;

    return 0;
}
%}

%%

[a-zA-Z0-9:/._-]+ {
    if (valid_url(yytext))
        printf("Valid URL: %s\n", yytext);
    else
        printf("Invalid URL: %s\n", yytext);
}

[ \t\n]+ ;

. {
    printf("Invalid URL: %s\n", yytext);
}

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter URL: ");
    yylex();
    return 0;
}