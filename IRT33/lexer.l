%{
#include <stdio.h>
#include <string.h>

int numL = 1; }%

%option noyywrap
%option caseless

%%

.*te.* { 
              
                printf("%d : %s\n", numL, yytext); 
            }

.* {}

\n          { numL++; }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *f = fopen(argv[1], "r");
        if (f) yyin = f;
    }
    yylex();
    return 0;
}