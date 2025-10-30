/* A simple Lex program to convert lowercase letters to uppercase and vice versa. */ 

/* Things to note: */
/* 1. This program reads input character by character. */
/* 2. The input can be provided through standard input or through an input.txt file. */
/*      If using an input file, run the program with: */
/*      ./a.out < input.txt */ 
/*      If using standard input, simply run: */
/*      ./a.out */

/* Example Input: */
/* Hello World */

/* Example Output: */
/* hELLO wORLD */

/* Compilation Instructions: */
/* 1. Save this code in a file named case.l */
/* 2. Compile the code using the command: */
/*      flex case.l */
/* 3. This will generate a lex.yy.c file. */
/* 4. Compile the generated C file using: */
/*      gcc lex.yy.c */
/* 5. Run the executable using: */
/*      ./a.out < input.txt */

/* Code starts here */

%{
    #include <stdio.h>
%}

%option noyywrap

%%

[a-z]     { printf("%c", yytext[0] - 32); }
[A-Z]     { printf("%c", yytext[0] + 32); }
.         { printf("%c", yytext[0]); }

%%

int main() {
    yylex();
    printf("\n");
    return 0;
}