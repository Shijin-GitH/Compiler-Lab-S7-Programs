/* Lex program to perform case conversion or count vowels and consonants based on user choice */

/* Things to note: */
/* 1. This program reads input character by character. */
/* 2. The input can be provided through standard input or through an input.txt file. */
/*      If using an input file, run the program with: */
/*      ./a.out < input.txt */ 
/*      If using standard input, simply run: */
/*      ./a.out */

/* Compilation Instructions: */
/* 1. Save this code in a file named filename.l */
/* 2. Compile the code using the command: */
/*      flex filename.l */
/* 3. This will generate a lex.yy.c file. */
/* 4. Compile the generated C file using: */
/*      gcc lex.yy.c */
/* 5. Run the executable using: */
/*      ./a.out < input.txt */

/* Code starts here */


%{
    #include <stdio.h>
    #include <ctype.h>
    int choice = 0, vowel_count = 0, consonant_count = 0;

    char case_convert(char str) {
        if (isupper(str))
            return tolower(str);
        return toupper(str);
    }
%}

%option noyywrap

%%

[\n]
[^a-zA-Z]
[aeiouAEIOU]    { if (choice == 1) printf("%c", case_convert(yytext[0])); else vowel_count++; }
[^aeiouAEIOU]   { if (choice == 1) printf("%c", case_convert(yytext[0])); else consonant_count++; }

%%

void main() {
    printf("Options:\n1. Case Conversion\n2. Vowel & Consonant Count\n");
    printf("Enter your choice: ");
    scanf("%d", &choice);
    printf("Enter string: ");
    yylex();
    if ( choice == 2 )
        printf("Vowel Count = %d\nConsonant Count = %d", vowel_count, consonant_count);
    printf("\n");
}