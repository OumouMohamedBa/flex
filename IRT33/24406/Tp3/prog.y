%{
#include <stdio.h>

int yylex();
void yyerror(const char*);
%}

%union {
    int ent; 
    float fval;
}

/* These lines define the token AND the type simultaneously */
%token <ent> ENTIER
%token <fval> REEL

/* Tokens that don't need a value from the lexer */
%token DEBUT FIN AF IDENT PV 

/* %type is usually for non-terminals. 
   Since your non-terminals don't return values yet, 
   you don't need any %type declarations here. */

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