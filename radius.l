%{
#include<stdio.h>
int r, area;
float pi = 3.14;
%}

%%

%%
int main()
{
int r;
float area;
printf("Enter the radius of circle: ");
scanf("%d", &r);
{area = pi * r * r;}
printf("Area of the circle is %.2f", area);
yylex();
return 0;
}

int yywrap()
{
return 1;
}
