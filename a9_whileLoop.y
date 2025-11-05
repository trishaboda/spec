%{
#include <stdio.h>
#include <stdlib.h>
int yylex(void);
int yyerror(char *s);
%}

%token WHILE DO ENDWHILE ID

%%
program : stmt {
printf("Valid WHILE loop statement.\n");
}
;

stmt : while_stmt
| ID
;

while_stmt : WHILE ID DO stmt ENDWHILE ;
%%

int main() {
printf("Enter a WHILE loop statement:\n");
yyparse();
return 0;
}

int yyerror(char *s) {
printf("Error: %s\n", s);
return 0;
}
