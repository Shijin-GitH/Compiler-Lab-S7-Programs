/* Lex program to count lines, words, letters, and digits in the input text */

/* Things to note: */
/* 1. This program reads input character by character. */
/* 2. The input can be provided through standard input or through an input.txt file. */
/*      If using an input file, run the program with: */
/*      ./a.out < input.txt */ 
/*      If using standard input, simply run: */
/*      ./a.out */

/* Example Input: */
/* Hello World 123
/* This is a test. */

/* Example Output: */
/* Number of Lines: 2 */
/* Number of Letters: 21 */
/* Number of Words: 6 */
/* Number of Digits: 3 */


/* Compilation Instructions: */
/* 1. Save this code in a file named count.l */
/* 2. Compile the code using the command: */
/*      flex count.l */
/* 3. This will generate a lex.yy.c file. */
/* 4. Compile the generated C file using: */
/*      gcc lex.yy.c */
/* 5. Run the executable using: */
/*      ./a.out < input.txt */

/* Code starts here */

%{
    #include <stdio.h>

    int num_line = 1, num_word = 0, num_letter = 0, num_digit = 0;
%}

%option noyywrap

%%

[ \t]+
[\n]        { num_line++; }
[0-9]+      { num_digit += yyleng; }
[a-zA-Z_]+  { num_word++; num_letter += yyleng; }

%%

int main() {
    yylex();
    printf("Number of Lines: %d\n", num_line);
    printf("Number of Letters: %d\n", num_letter);
    printf("Number of Words: %d\n", num_word);
    printf("Number of Digits: %d\n", num_digit);
    return 0;
}