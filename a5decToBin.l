%{
#include <stdio.h>
#include <stdlib.h>

void decToBin(int num) {
    if (num == 0) {
        printf("0");
        return;
    }
    int bin[32], i = 0;
    while (num > 0) {
        bin[i++] = num % 2;
        num = num / 2;
    }
    for (int j = i - 1; j >= 0; j--) {
        printf("%d", bin[j]);
    }
}
%}

%%
[0-9]+     { int num = atoi(yytext); decToBin(num); }
[A-Za-z]+  { printf("%s", yytext); }
[ \t]+     { printf(" "); }
\n         { printf("\n"); }
.          { printf("%s", yytext); }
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
    return 0;
}
int yywrap(void) {
    return 1;
}
