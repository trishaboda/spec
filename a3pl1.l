%{
#include <stdio.h>
#include <ctype.h>

int count = 0;
%}

%%

([^a-zA-Z0-9]|^)([Aa][a-zA-Z0-9]*[Aa])[^a-zA-Z0-9]     { count++; }


.|\n                                 ;   // ignore everything else

%%

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <input_file>\n", argv[0]);
        return 1;
    }

    FILE *file = fopen(argv[1], "r");
    if (!file) {
        perror("Error opening file");
        return 1;
    }

    yyin = file;
    yylex();
    fclose(file);

    printf("Number of words starting with 'A' or 'a' AND ending with 'A' or 'a': %d\n", count);
    return 0;
}
int yywrap()
{
    return 1;
}
