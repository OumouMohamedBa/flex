%{
  #include <stdio.h>
  #include <stdlib.h>
  void yyerror(const char *s);
  int yylex();
%}
$union {
  double num;
}
%token <num> NB 
%token <num> exp

%left '+' '-'
%left UNARY_MINUS

%%
calcule :
exp ';' {printf("Res : %g\n",$1);};