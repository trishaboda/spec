exp10_arith.l

%{
#include "y.tab.h"
extern int yylval;
%}
%%
[0-9]+  { yylval = atoi(yytext); return NUM; }
[a-z]   { yylval = yytext[0]; return ID; }
\n      return 0;
[ \t]   ;
.       return yytext[0];
%%
int yywrap() {
    return 1;
}
