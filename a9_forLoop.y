%{
#include <stdio.h>
#include <stdlib.h>
int yylex(void);
int yyerror(char *s);
%}

%token FOR TO DO ENDFOR ID NUMBER

%%
program : stmt ;

stmt
    : for_stmt
    | ID
    ;

for_stmt
    : FOR ID '=' NUMBER TO NUMBER DO stmt ENDFOR {
        printf("Valid FOR loop syntax.\n");
    }
    ;
%%

int main() {
    printf("Enter a FOR loop statement:\n");
    yyparse();
    return 0;
}

int yyerror(char *s) {
    printf("Error: %s\n", s);
    return 0;
}
