%{
#include "y.tab.h"
%}

%%
for       { return FOR; }
to        { return TO; }
do        { return DO; }
endfor    { return ENDFOR; }
[0-9]+    { return NUMBER; }
[a-zA-Z][a-zA-Z0-9]* { return ID; }
[ \t\n]   ;
.         { return yytext[0]; }
%%

int yywrap() { return 1; }
