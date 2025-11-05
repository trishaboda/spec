%{
#include "y.tab.h"
%}

%%
if          { return IF; }
then        { return THEN; }
else        { return ELSE; }
[a-zA-Z][a-zA-Z0-9]* { return ID; }
[ \t\n]     ;   /* ignore whitespace */
.           { return yytext[0]; }
%%

int yywrap() {
    return 1;
}
