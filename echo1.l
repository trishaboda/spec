%{

%}

%%

[\n] {printf("Hello World\n");}

%%

int main()
{
yylex();
return 0;
}

int yywrap()
{
return 1;
}
