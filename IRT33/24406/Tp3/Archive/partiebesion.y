%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
%}

%token DEF RETURN IDENTIFIANT OUVERTURE FERMETURE DEUXPOINT PLUS VIRGULE

%% fonction : DEF IDENTIFIANT OUVERTURE parametres FERMETURE corps
;
parametres : IDENTIFIANT
           | parametres VIRGULE IDENTIFIANT
           ;
corps : RETURN expression
      ;
expression : IDENTIFIANT
           | IDENTIFIANT PLUS expression    
           ;
%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main(){
    yyparse();
    return 0;
}