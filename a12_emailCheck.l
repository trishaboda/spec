%{
#include <stdio.h>
int valid = 0;
%}

%%
[a-zA-Z0-9_.]+@[a-zA-Z0-9]+\.[a-zA-Z]{2,4}   { 
    printf("Valid Email ID: %s\n", yytext);
    valid = 1;
}
\n   { if (!valid) printf("Invalid Email ID\n"); return 0; }
.    ;
%%

int main() {
    printf("Enter an email address: ");
    yylex();
    return 0;
}

int yywrap() { return 1; }
