%{ 
#include "y.tab.h" 
%} 
%% 
"if"        return IF; 
"while"     return WHILE; 
[0-9]+      return NUM; 
[a-z]       return ID; 
"<"         return LT; 
">"         return GT; 
[ \t\n]     ; 
.           return yytext[0]; 
%% 
int yywrap() { 
    return 1; 
}
