/* forloop.y */
%{
#include <stdio.h>
int yylex(void);
int yyerror(const char *s);
%}

/* tokens */
%token FOR ID NUMBER INC

%%

program:
    for_stmt
  ;

for_stmt:
    FOR '(' opt_init ';' opt_cond ';' opt_incr ')' stmt
    { printf("OK: valid for-statement\n"); }
  ;

opt_init:
    /* empty */
  | ID '=' NUMBER
  ;

opt_cond:
    /* empty */
  | ID
  | NUMBER
  ;

opt_incr:
    /* empty */
  | ID INC            /* i ++ */
  | ID '=' ID '+' NUMBER
  ;

stmt:
    ';'                /* empty statement */
  | '{' stmt_list '}' 
  ;

stmt_list:
    /* empty */
  | stmt_list stmt
  ;

%%

int yyerror(const char *s) {
    fprintf(stderr, "syntax error: %s\n", s);
    return 0;
}

