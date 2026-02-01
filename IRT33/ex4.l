%{
#include <stdio.h>
#include <stdlib.h>

float max = -1e38; 
int ligne = 1, numL = 1;
%}

%option noyywrap

%%

[+-]?[0-9]*\.?[0-9]+ {
    float v = atof(yytext);
    if (v > max) { max = v; ligne = numL; }
}

[ \t]   ;
\n      { numL++; }
.       { printf("Erreur dans la ligne %d\n", numL); exit(1); }

%%

int main() {
    yyin = fopen("nombres.txt", "r");
    if (!yyin) return 1;
    
    yylex();
    
    printf("nbre max : %g\nLigne : %d\n", max, ligne);
    return 0;
}