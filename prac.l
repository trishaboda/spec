%{
#include <stdio.h>

int tab_count = 0;
int whitespace_count = 0;
int total_char = 0;

%}

%%

" " { whitespace_count++, total_char++; }
"\t" { tab_count++, total_char++; }
. { total_char++;}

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


    printf("Whitespace (spaces): %d\n", whitespace_count);
    printf("Tabs: %d\n", tab_count);   
    printf("Total Characters: %d\n", total_char); 

    return 0;
}
int yywrap()
{
    return 1;
}
