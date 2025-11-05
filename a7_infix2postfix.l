%{
#include "a7_infix2postfix.tab.h"
#include <string.h>
#include <stdlib.h>
%}

%%
[0-9]+ {
    yylval.str = strdup(yytext);
    return NUM;
}

[+\-*/^()] { return yytext[0]; }

\n    { return '\n'; }     // return newline to parser
[ \t] ;                   // ignore spaces and tabs
%%

int yywrap() { return 1; }

