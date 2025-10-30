/* Lex Program to implement a simple lexical Analyzer */

/* Things to note: */
/* 1. This program reads input character by character. */
/* 2. The input should be provided through an input.txt file. */

/* Compilation Instructions: */
/* 1. Save this code in a file named lexer.l */
/* 2. Compile the code using the command: */
/*      flex lexer.l */
/* 3. This will generate a lex.yy.c file. */
/* 4. Compile the generated C file using: */
/*      gcc lex.yy.c */
/* 5. Run the executable using: */
/*      ./a.out < input.txt */

/* Code starts here */


%{
#include <stdio.h>

int token_count = 0;
%}

%option noyywrap
%option yylineno

KEYWORD  (if|else|while|return|int|float|void|include|main|stdio)
IDENT    [a-zA-Z_][a-zA-Z0-9_]*
NUMBER   [0-9]+
DELIM    [\(\)\{\}\[\];,]
OP       (==|<=|>=|!=|&&|\|\||[+\-*/=<>!])
SPECIAL  [#\^\~%\.]

%%

[ \t]+                   
\n                       
{KEYWORD}                { token_count++; printf("%d\t%d\tKeyword\t\t%s\n", yylineno, token_count, yytext); }
{IDENT}                  { token_count++; printf("%d\t%d\tIdentifier\t%s\n", yylineno, token_count, yytext); }
{NUMBER}                 { token_count++; printf("%d\t%d\tNumber\t\t%s\n", yylineno, token_count, yytext); }
{OP}                     { token_count++; printf("%d\t%d\tOperator\t%s\n", yylineno, token_count, yytext); }
{DELIM}                  { token_count++; printf("%d\t%d\tDelimiter\t%s\n", yylineno, token_count, yytext); }
{SPECIAL}                { token_count++; printf("%d\t%d\tSpecial Char\t%s\n", yylineno, token_count, yytext); }
.                        { token_count++; printf("%d\t%d\tUnknown\t\t%s\n", yylineno, token_count, yytext); }

%%

int main() {
    printf("Line\tToken\tType\t\tLexeme\n");
    yylex();
    return 0;
}