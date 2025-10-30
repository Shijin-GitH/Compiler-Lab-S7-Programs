%{
#include <stdio.h>
#include <math.h>

int yylex(void);
void yyerror(const char *s) {}
%}

%token NUMBER
%left '+' '-'
%left '*' '/' '%'
%right '^'

%%

program:
    expr '\n'   { printf("Result = %d\n", $1); return 0; }
    ;

expr:
      expr '+' expr   { $$ = $1 + $3; }
    | expr '-' expr   { $$ = $1 - $3; }
    | expr '*' expr   { $$ = $1 * $3; }
    | expr '/' expr   { if ($3 == 0) { printf("Cannot Divide by zero\n"); return 0; } else { $$ = $1 / $3; } }
    | expr '%' expr   { if ($3 == 0) { printf("Cannot Modulo by zero\n"); return 0; } else { $$ = $1 % $3; } }
    | '(' expr ')'    { $$ = $2; }
    | expr '^' expr   { $$ = (int)pow($1, $3); }
    | NUMBER          { $$ = $1; }
    ;

%%

int main(void) {
    printf("Enter Expression: ");
    yyparse();
    return 0;
}