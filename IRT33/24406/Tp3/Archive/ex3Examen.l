%{
  #include <stdio.h>
  #include "partiebesion.tab.c"
%}

%%
"def" {printf("Mot_Cle:DEF\n");}
"return" {printf("Mot_Cle:RETURN\n");}
[a-zA-Z_][\w]* {printf("IDENTIFIANT:%s\n" , yytext);}
"(" {printf("Synbole:OUVERTURE\n");}
")" {printf("Synbole:FERMETURE\n");}
":" {printf("Synbole:DEUXPOINT\n");}
"+" {printf("OPERATURE:PLUS\n");}
"," {printf("Synbole:VIRGULE\n");}
[ \t\n ]+ {}
. {printf("ERREUR:%s\n", yytext);}

%%

int yywrap(){
  return 1;
}