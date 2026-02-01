%{
#include <stdio.h>
#include <stdlib.h>
#include <float.h>

int numL = 1;
float maxVal = -FLT_MAX;
int ligneMax = 0;
%}

%option noyywrap

DIGIT [0-9]
REEL {DIGIT}+(\.{DIGIT}+)?

%%
{REEL} {
float val = atof(yytext);
if (val > maxVal) {
maxVal = val;
ligneMax = numL;
}
}

[ \t] ;

\n { numL++; }

. {
printf("Erreur à la ligne %d : '%s' n'est pas un nombre réel.\n", numL, yytext);
exit(1);
}
%%

int main(int argc, char *argv[]) {

    if (argc < 2) {
        printf("Usage: %s <fichier>\n", argv[0]);
        return 1;
    }

    FILE *f = fopen(argv[1], "r");
    if (!f) {
        perror("Erreur ouverture fichier");
        return 1;
    }

    yyin = f;
    yylex();
    fclose(f);

    if (ligneMax != 0) {
        printf("Nombre maximal : %f (trouvé à la ligne %d)\n", maxVal, ligneMax);
    } else {
        printf("Aucun nombre trouvé.\n");
    }

    return 0;
}
