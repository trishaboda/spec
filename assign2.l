%{
#include <stdio.h>

int lowercase_count = 0;
int uppercase_count = 0;
int digit_count = 0;
int special_count = 0;
int tab_count = 0;
int whitespace_count = 0;
int line_count = 0;

%}

%%

[a-z] { lowercase_count++; }
[A-Z] { uppercase_count++; }
[0-9] { digit_count++; }
" " { whitespace_count++; }
"\t" { tab_count++; }
[\n\r]+ {line_count++;}
[^a-zA-Z0-9 \t\n\r] { special_count++; }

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

    printf("Lowercase letters: %d\n", lowercase_count);
    printf("Uppercase letters: %d\n", uppercase_count);
    printf("Digits: %d\n", digit_count);
    printf("Whitespace (spaces): %d\n", whitespace_count);
    printf("Tabs: %d\n", tab_count);
    printf("Special characters: %d\n", special_count);
    printf("Lines: %d\n", line_count);
    

    return 0;
}
int yywrap()
{
    return 1;
}
