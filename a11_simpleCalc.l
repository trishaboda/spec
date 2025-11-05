%{
#include <stdio.h>
#include <stdlib.h>

int sum = 0, num;
char last_op = '+'; 
%}

%%
[0-9]+      { 
                num = atoi(yytext);
                switch(last_op) {
                    case '+': sum += num; break;
                    case '-': sum -= num; break;
                    case '*': sum *= num; break;
                    case '/': 
                        if(num != 0) sum /= num; 
                        else printf("Error: Division by zero!\n");
                        break;
                }
            }
[+\-*/]     { last_op = yytext[0]; }   // store the operator
\n          { 
                printf("Result = %d\n", sum); 
                sum = 0; 
                last_op = '+'; 
            }
.           ; // ignore everything else
%%

int main() {
    printf("Enter arithmetic expression:\n");
    yylex();
    return 0;
}

int yywrap() { return 1; }
