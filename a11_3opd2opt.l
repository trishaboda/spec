%{
#include <stdio.h>
#include <stdlib.h>

int a, b, c;
char op1, op2;
%}

%%
[0-9]+      {
                if(!a) a = atoi(yytext);
                else if(!b) b = atoi(yytext);
                else c = atoi(yytext);
            }
[+\-*/]     {
                if(!op1) op1 = yytext[0];
                else op2 = yytext[0];
            }
\n          {
                int res1, result;
                switch(op1){
                    case '+': res1 = a + b; break;
                    case '-': res1 = a - b; break;
                    case '*': res1 = a * b; break;
                    case '/': res1 = a / b; break;
                }

                switch(op2){
                    case '+': result = res1 + c; break;
                    case '-': result = res1 - c; break;
                    case '*': result = res1 * c; break;
                    case '/': result = res1 / c; break;
                }

                printf("Result: %d\n", result);

                a = b = c = 0;
                op1 = op2 = '\0';
            }
[ \t]       ;
.           ;
%%

int main() {
    printf("Enter expression (three operands, two operators): ");
    yylex();
    return 0;
}

int yywrap() { return 1; }

