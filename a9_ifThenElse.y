%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
int yyerror(char *s);
%}

%token IF THEN ELSE ID

%%
program:
    stmts {
        printf("Syntax is correct.\n");
    }
    ;

stmts:
    stmts stmt
    | stmt
    ;

stmt:
    matched
    | unmatched
    ;

matched:
      IF condition THEN matched ELSE matched {
          printf("Valid if-then-else (matched).\n");
      }
    | ID {
          printf("Valid identifier statement.\n");
      }
    ;

unmatched:
      IF condition THEN stmt {
          printf("Valid unmatched if-then.\n");
      }
    | IF condition THEN matched ELSE unmatched {
          printf("Valid partially matched if-then-else.\n");
      }
    ;

condition:
    ID {
    }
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

