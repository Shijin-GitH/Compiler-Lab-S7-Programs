%{
#include <stdio.h>

int yylex(void);
void yyerror(const char *s) {
    printf("Invalid Expression\n");
}
%}

%token NUMBER
%left '+' '-'
%left '*' '/' '%'
%right '^'

%%

program:
    expr '\n' { printf("Valid Expression\n"); return 0; }
    ;

expr:
      expr '+' expr   
    | expr '-' expr
    | expr '*' expr
    | expr '/' expr
    | expr '%' expr
    | '(' expr ')'
    | expr '^' expr
    | NUMBER
    ;

%%

int main(void) {
    printf("Enter Expression: ");
    yyparse();
    return 0;
}