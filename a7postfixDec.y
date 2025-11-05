%{
#include <stdio.h>
#include <math.h>

/* Forward declarations */
int yylex(void);
int yyerror(char *s);
%}

/* Define value type */
%union {
    double fval;
}

%token <fval> NUMBER
%type <fval> expr

%left '+' '-'
%left '*' '/'
%right '^'

%%

input:
      /* empty */
    | input expr '\n'    { printf("Result = %g\n", $2); }
;

expr:
      expr expr '+'      { $$ = $1 + $2; }
    | expr expr '-'      { $$ = $1 - $2; }
    | expr expr '*'      { $$ = $1 * $2; }
    | expr expr '/'      {
                            if ($2 == 0) {
                                printf("Error: Division by zero\n");
                                $$ = 0;
                            } else {
                                $$ = $1 / $2;
                            }
                         }
    | expr expr '^'      { $$ = pow($1, $2); }
    | NUMBER             { $$ = $1; }
;

%%

int yyerror(char *s) {
    fprintf(stderr, "Error: %s\n", s);
    return 0;
}

int main(void) {
    printf("Enter postfix expressions (Ctrl+D to exit):\n");
    yyparse();
    return 0;
}

