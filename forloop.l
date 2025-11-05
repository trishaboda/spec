cat > forloop.l <<'EOF'
%{
#include "forloop.tab.h"
#include <string.h>
#include <stdlib.h>
%}

%%

"for"               { return FOR; }

/* numbers and identifiers */
[0-9]+              { return NUMBER; }
[a-zA-Z_][a-zA-Z0-9_]* { return ID; }

/* operators / punctuation */
"++"                { return INC; }
"="                 { return '='; }
";"                 { return ';'; }
"("                 { return '('; }
")"                 { return ')'; }
"{"                 { return '{'; }
"}"                 { return '}'; }
"+"                 { return '+'; }

/* whitespace */
[ \t\r]+            ;   /* ignore spaces/tabs/carriage returns */
\n                  { return '\n'; }

/* anything else - return the character so parser may handle it if necessary */
.                   { return yytext[0]; }

%%

int yywrap(void) { return 1; }
EOF

