%{
#include <stdio.h>

int count = 0;
FILE *out;
%}

%%
"//".*                  { count++; }
"/*"([^*]|\*+[^*/])*\*+"/"  { count++; }

\n                      { fprintf(out, "\n"); }
.                       { fprintf(out, "%s", yytext); }
%%

int yywrap()
{
    return 1;
}

int main()
{
    yyin = fopen("input.c", "r");
    out = fopen("output.c", "w");

    if (yyin == NULL)
    {
        printf("Error: Cannot open input.c\n");
        return 1;
    }

    if (out == NULL)
    {
        printf("Error: Cannot create output.c\n");
        return 1;
    }

    yylex();

    printf("Number of comment lines = %d\n", count);

    fclose(yyin);
    fclose(out);

    printf("Comments eliminated and written to output.c\n");

    return 0;
}