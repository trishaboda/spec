%{ 
#include <stdio.h> 
int yylex(); 
void yyerror(char *s); 
int t = 1; 
%} 
%token NUM ID 
%left '+' '-' 
%left '*' '/' 
%% 
S : E { printf("\n"); } 
  | ID '=' E { printf("%c = t%d\n\n", $1, t-1); }; 
E : E '+' E   { printf("t%d = t%d + t%d\n", t, t-2, t-1); t++; } 
  | E '-' E   { printf("t%d = t%d - t%d\n", t, t-2, t-1); t++; } 
  | E '*' E   { printf("t%d = t%d * t%d\n", t, t-2, t-1); t++; } 
  | E '/' E   { printf("t%d = t%d / t%d\n", t, t-2, t-1); t++; } 
  | '(' E ')' { } 
  | NUM       { printf("t%d = %d\n", t++, $1); } 
  | ID        { printf("t%d = %c\n", t++, $1); }; 
%% 
void yyerror(char *s) { printf("Error\n"); } 
int main() { 
    printf("Enter expression: "); 
    yyparse(); 
    return 0; 
}
