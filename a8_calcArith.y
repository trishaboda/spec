%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int yylex(void);
int yyerror(char *s);
%}

%union {
    double fval;
}

%token <fval> NUMBER
%type  <fval> expr

%left '+' '-'
%left '*' '/'
%right '^'
%nonassoc UMINUS   /* precedence for unary minus */

%%

input:
    /* empty */
  | input line
;

line:
    '\n'
  | expr '\n'   { printf("Result = %g\n", $1); }
;

expr:
    expr '+' expr   { $$ = $1 + $3; }
  | expr '-' expr   { $$ = $1 - $3; }
  | expr '*' expr   { $$ = $1 * $3; }
  | expr '/' expr   {
                        if ($3 == 0) {
                            printf("Error: Division by zero\n");
                            $$ = 0;
                        } else $$ = $1 / $3;
                    }
  | expr '^' expr   { $$ = pow($1, $3); }
  | '-' expr %prec UMINUS { $$ = -$2; }
  | '(' expr ')'    { $$ = $2; }
  | NUMBER          { $$ = $1; }
;

%%

int yyerror(char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main(void) {
    printf("Desk Calculator (Ctrl+D to exit)\n");
    yyparse();
    return 0;
}

