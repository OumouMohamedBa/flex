%{
  #include ""
  #include <stdlib.h>
%}

%%
[0-9]+(\.[0-9]+)? { yylval.num = atof(yytext); return NB ;}
"+" {return '+' ;}
"-" {return '-' ;}
";" {return ';' ;}
[ \t\n] ;
%% {return yytext[0];}
