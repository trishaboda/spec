%{
#include "a7postfixDec.tab.h"
#include <stdlib.h>
%}

%%
[0-9]+(\.[0-9]+)?    { yylval.fval = atof(yytext); return NUMBER; }
[\n]                 { return '\n'; }
[ \t]                ;   // ignore spaces and tabs
.                    { return yytext[0]; }
%%

int yywrap(void) { 
return 1; 
}

