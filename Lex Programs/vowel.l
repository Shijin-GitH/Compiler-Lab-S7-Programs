/* Lex program to count vowels and consonants in input text */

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
/* Total Vowels: 3 */
/* Total Consonants: 7 */

/* Compilation Instructions: */
/* 1. Save this code in a file named vowels.l */
/* 2. Compile the code using the command: */
/*      flex vowels.l */
/* 3. This will generate a lex.yy.c file. */
/* 4. Compile the generated C file using: */
/*      gcc lex.yy.c */
/* 5. Run the executable using: */
/*      ./a.out < input.txt */

/* Code starts here */


%{
    #include <stdio.h>

    int vowel_count = 0, consonant_count = 0;
%}

%option noyywrap

%%
[\t\n ]+    
[^a-zA-Z]
[aeiouAEIOU]    { vowel_count++; }
[^aeiouAEIOU]   { consonant_count++; }

%%

int main() {
    yylex();
    printf("Total Vowels: %d\n", vowel_count);
    printf("Total Consonants: %d\n", consonant_count);
    return 0;
}