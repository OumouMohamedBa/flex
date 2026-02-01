%{
#include <stdio.h>

int yylex();
void yyerror(const char*);
%}

%union {
    int ent; 
    float fval;
}

/* Tokens with types */
%token <ent> ENTIER
%token <fval> REEL

/* Tokens without specific union types */
%token DEBUT FIN AF IDENT PV 

/* Non-terminal types */
%type <ent> ENTIER
%type <fval> REEL

%start pg

%%

pg : DEBUT liste_inst FIN
   ;

/* Fixed the typo: list_inst -> liste_inst */
liste_inst : inst
           | liste_inst inst
           ;

inst : IDENT AF ENTIER PV { printf("instruction : entier=%d\n", $3); }
     | IDENT AF REEL PV   { printf("instruction : reel=%f\n", $3); } 
     ;

%%

void yyerror(const char *msg) {
    fprintf(stderr, "Erreur de syntaxe : %s\n", msg);
}

int main() {
    yyparse();
    return 0;
}