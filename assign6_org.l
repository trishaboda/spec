%{
#include <stdio.h>
int count = 0;   
%}

DIGIT   [0-9]
ALPHA   [a-zA-Z]

%%

(www\.)({ALPHA}|{DIGIT})+(\.org)   { printf("%s\n", yytext); count++; }

(www\.)({ALPHA}|{DIGIT})+(\.[a-z]+)  { printf("%s\n", yytext); }

\n      ;   
.       ;   

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            perror("Cannot open file");
            return 1;
        }
        yyin = fp;
    }
    yylex();
    printf("\nCount of URLs ending with .org = %d\n", count);
    return 0;
}

int yywrap(void) {
    return 1;
}
