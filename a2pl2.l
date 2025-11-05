%{
#include <stdio.h>

int token_count = 0;
%}

%%

[ \t\n]+            ;   // skip whitespace

[^ \t\n]+           {   // any run of non-whitespace = 1 token
    token_count++;
}

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("Error opening file");
            return 1;
        }
        yyin = file;
    }

    yylex();  // Run lexer

    printf("Total number of tokens: %d\n", token_count);
    return 0;
}

int yywrap(void) {
    return 1;
}
