%{
#include <stdio.h>
#include <stdlib.h>

void numToHex(int num) {
    if (num == 0) {
        printf("0");
        return;
    }
    char hex[100];
    int i = 0;
    while (num > 0) {
        int rem = num % 16;
        hex[i++] = (rem < 10) ? rem + '0' : rem - 10 + 'A';
        num = num / 16;
    }
    for (int j = i - 1; j >= 0; j--) {
        printf("%c", hex[j]);
    }
}
%}

%%
[0-9]+     { int num = atoi(yytext); numToHex(num); }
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
