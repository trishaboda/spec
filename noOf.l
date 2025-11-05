%{
#include <stdio.h>
%}


digit [0-9]
letter [a-zA-Z]
id {letter}({letter}|{digit})*

%%
{id} { printf("Identifier: %s\n", yytext); }
{digit}+\.{digit}+ { printf("Float: %s\n", yytext); }
{digit}+ { printf("Integer: %s\n", yytext); }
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
    return 0;
}
int yywrap()
{
    return 1;
}



