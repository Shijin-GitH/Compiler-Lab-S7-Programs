// C program to implement a recursive descent parser for the grammar:
// E -> T E'
// E'-> + T E' | ε
// T -> F T'
// T'-> * F T' | ε
// F -> ( E ) | i

// Things to note:
// 1. The program reads an input string from a file named "input.txt".
// 2. The input string should consist of the characters 'i', '+', '*', '(', and ')' only.
// 3. The parser prints the steps taken during parsing along with the remaining input at each step.
// 4. Please ensure the input string is properly formatted in the input file. Spaces are not required between characters.

// Example input file content: i+i*i

// Code starts here

#include <stdio.h>
#include <string.h>

char string[256];
int cursor = 0;
int max_length;
int E(), Edash(), T(), Tdash(), F();

void print_input() {
    for (int i = cursor; i < max_length; i++)
        printf("%c", string[i]);
}

int main() {
    FILE *file = fopen("input.txt", "r");
    if (fgets(string, sizeof(string), file) == NULL)
        printf("Error reading file");
    fclose(file);
    max_length = strlen(string);

    printf("Input\t\t\tAction\n");

    if(E() && cursor == max_length) {
        printf("\nString is successfully parsed");
        return 1;
    }
    printf("\nError in parsing string");
    return 0;
}

int E() {
    print_input();
    printf("\t\t\tE->TE'\n");
    return (T() && Edash());
}

int T() {
    print_input();
    printf("\t\t\tT->FT'\n");
    return (F() && Tdash());
}

int Edash() {
    print_input();
    if (string[cursor] == '+') {
        printf("\t\t\tE'->+TE'\n");
        cursor++;
        return (T() && Edash());
    }
    printf("\t\t\tE'->$\n");
    return 1;
}

int F() {
    print_input();
    if (string[cursor] == 'i') {
        printf("\t\t\tF->i\n");
        cursor++;
        return 1;
    }
    if (string[cursor] == '(') {
        cursor++;
        printf("\t\t\tF->(E)\n");
        if (E() && string[cursor] == ')') {
            cursor++;
            return 1;
        }
    }
    return 0;
}

int Tdash() {
    print_input();
    if (string[cursor] == '*') {
        printf("\t\t\tT'->*FT'\n");
        cursor++;
        return (F() && Tdash());
    }
    printf("\t\t\tT'->$\n");
    return 1;
}