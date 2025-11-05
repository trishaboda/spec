%{
#include <stdio.h>
%}

%%
[0-9]+      { printf("Digit: %s\n", yytext); }
[+\-*/]     { printf("Operator: %s\n", yytext); }
[ \t\n]     ;   
.           { printf("Invalid character: %s\n", yytext); }
%%

int main() {
    printf("Enter input: ");
    yylex();
    return 0;
}

int yywrap() { return 1; }

