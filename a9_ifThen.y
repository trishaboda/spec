%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
int yyerror(char *s);
%}

%token IF THEN ID

%%
program: stmts
       ;

stmts: stmts stmt
     | stmt
     ;

stmt: IF condition THEN stmt { printf("Valid if-then statement.\n"); }
    | ID                      { printf("Valid identifier.\n"); }
    ;

condition: ID
         ;
%%

int main() {
    printf("Enter a statement:\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error: %s\n", s);
    return 0;
}



