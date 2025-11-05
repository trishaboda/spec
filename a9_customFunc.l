%{
#include "y.tab.h"
%}

%%
[a-zA-Z][a-zA-Z0-9]* { return ID; }
","     { return COMMA; }
"("     { return LPAREN; }
")"     { return RPAREN; }
[ \t\n] ;
.       { return yytext[0]; }
%%

int yywrap() {
    return 1;
}
