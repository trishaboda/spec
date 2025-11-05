%{
#include "a7postfix.tab.h"
%}

%%
[0-9]+          { yylval = atoi(yytext); return NUMBER; }
[\+\-\*/]         { return yytext[0]; }
[\n]            { return '\n'; }
[ \t]           ;  // Ignore whitespace
%%

int yywrap(void) {
    return 1;
}

