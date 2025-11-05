%{
#include <stdio.h>
#include <stdlib.h>
int yylex(void);
int yyerror(char *s);
%}

%token SWITCH CASE DEFAULT ENDSWITCH ID NUMBER

%%
program : stmt {
            printf("Valid SWITCH statement.\n");
        }
        ;

stmt    : switch_stmt
        | ID
        ;

switch_stmt : SWITCH ID case_list default_opt ENDSWITCH ;

case_list   : case_list CASE NUMBER ':' stmt
            | CASE NUMBER ':' stmt
            ;

default_opt : DEFAULT ':' stmt
            | /* empty */
            ;
%%

int main() {
    printf("Enter a SWITCH statement:\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error: %s\n", s);
    return 0;
}

