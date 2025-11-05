%{
#include <stdio.h>

int total_chars = 0;
int whitespace_count = 0;
int tab_count = 0;
%}

%%
" "         { whitespace_count++; total_chars++; }  // Match space
"\t"        { tab_count++; total_chars++; }         // Match tab
.           { total_chars++; }                      // Match all other characters
%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("File opening failed!");
            return 1;
        }
        yyin = file;
    }

    yylex();

    printf("Total Characters: %d\n", total_chars);
    printf("White Spaces: %d\n", whitespace_count);
    printf("Tab Characters: %d\n", tab_count);

    return 0;
}

int yywrap() {
    return 1;
}

