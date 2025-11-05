%{
#include <stdio.h>
FILE *fp;
int valid = 0;
%}

%%
[a-zA-Z0-9_.]+@(gmail|yahoo|outlook|hotmail|rediff|sitpune)\.com   {
    fprintf(fp, "%s --> Valid Email (Recognized Domain)\n", yytext);
    valid = 1;
}
[a-zA-Z0-9_.]+@[a-zA-Z0-9]+\.[a-zA-Z]{2,4}   {
    fprintf(fp, "%s --> Valid Email (Unrecognized Domain)\n", yytext);
    valid = 1;
}
\n   { if (!valid) fprintf(fp, "Invalid Email\n"); valid = 0; }
.    ;
%%

int main() {
    fp = fopen("email_output.txt", "w");
    if (!fp) {
        printf("Error opening file!\n");
        return 1;
    }

    printf("Enter email addresses (Ctrl+D to stop):\n");
    yylex();
    fclose(fp);

    printf("\nResults saved in 'email_output.txt'\n");
    return 0;
}

int yywrap() { return 1; }
