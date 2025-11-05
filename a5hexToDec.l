%{
#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>
#include <string.h>

int hexToDecimal(const char *hex) {
    int len = strlen(hex);
    int base = 1;
    int dec = 0;

    for (int i = len - 1; i >= 0; i--) {
        char ch = toupper(hex[i]);
        int val;
        if (ch >= '0' && ch <= '9') val = ch - '0';
        else if (ch >= 'A' && ch <= 'F') val = ch - 'A' + 10;
        else return -1; 
        dec += val * base;
        base *= 16;
    }

    return dec;
}
%}

%%
[0-9A-Fa-f]+ {
    int dec = hexToDecimal(yytext);
    if (dec >= 0)
        printf("%d", dec);
    else
        printf("%s", yytext);
}
[A-Za-z]+   { printf("%s", yytext); }
[ \t]+      { printf(" "); }
\n          { printf("\n"); }
.           { printf("%s", yytext); }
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

