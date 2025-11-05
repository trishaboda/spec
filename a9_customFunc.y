%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
int yyerror(char *s);
%}

%token ID COMMA LPAREN RPAREN

%%
program: stmts
       ;

stmts: stmts stmt
     | stmt
     ;

stmt: function {
          printf("Valid function call syntax.\n");
      }
    ;

function: ID LPAREN args RPAREN
        ;

args: ID
    | ID COMMA args
    | /* empty */
    ;
%%

int main() {
    printf("Enter function calls:\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error: %s\n", s);
    return 0;
}

