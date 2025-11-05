%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Forward declarations */
int yylex(void);
int yyerror(char *s);
%}

/* Define value type */
%union {
    char *str;
}

%token <str> NUM
%type <str> expr

%left '+' '-'
%left '*' '/'

%%

/* Allow multiple lines of expressions */
input:
      /* empty */
    | input expr '\n' { printf("Postfix: %s\n", $2); free($2); }
;

expr:
      expr '+' expr {
        char *res = malloc(strlen($1) + strlen($3) + 3);
        sprintf(res, "%s %s +", $1, $3);
        free($1); free($3);
        $$ = res;
    }
    | expr '-' expr {
        char *res = malloc(strlen($1) + strlen($3) + 3);
        sprintf(res, "%s %s -", $1, $3);
        free($1); free($3);
        $$ = res;
    }
    | expr '*' expr {
        char *res = malloc(strlen($1) + strlen($3) + 3);
        sprintf(res, "%s %s *", $1, $3);
        free($1); free($3);
        $$ = res;
    }
    | expr '/' expr {
        char *res = malloc(strlen($1) + strlen($3) + 3);
        sprintf(res, "%s %s /", $1, $3);
        free($1); free($3);
        $$ = res;
    }
    | '(' expr ')' { $$ = $2; }
    | NUM { $$ = $1; }
;

%%

int yyerror(char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main() {
    yyparse();
    return 0;
}

