%{
    #include <stdio.h>
    void yyerror(const char *s) { }
    int yylex(void);
%}

%token VALID INVALID

%%

identifier:
      VALID '\n'     { printf("Valid Identifier\n"); return 0; }
    | INVALID '\n'   { printf("Invalid Identifier\n"); return 0; }
    ;

%%

int main(void) {
    printf("Enter Identifier: ");
    yyparse();
    return 0;
}