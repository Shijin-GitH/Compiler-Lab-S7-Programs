//  C Program for implementing constant propagation

// Things to note:
// 1. The program reads statements from an input file named "input.txt".
// 2. Each statement is expected to be in the format "symbol = expression", not "symbol=expression". There should be spaces around each word.
// 3. Symbols are single characters, and expressions can be strings of characters.
// 4. The fscanf function used is space-sensitive, so the input format must be strictly followed.

// Example input file content:
// a = 5
// b = a + 3
// c = b * 2

// Example output after constant propagation:
// a = 5
// b = 5 + 3
// c = 5 + 3 * 2

//Code starts here

#include <stdio.h>
#include <string.h>
#include <ctype.h>

typedef struct {
    char symbol;
    char expr[50];
} Statement;

void replaceAll(char str[], char oldChar, char newStr[]) {
    int i = 0, j = 0;
    int newLen = strlen(newStr);

    for (int k = 0; k < newLen; k++) 
        if (isalpha(newStr[k]))
            return;

    char result[100];

    while (str[i] != '\0') {
        if (str[i] == oldChar) {
            for (int k = 0; k < newLen; k++)
                result[j++] = newStr[k];
        }
        else
            result[j++] = str[i];
        i++;
    }
    result[j] = '\0';
    strcpy(str, result);
}

void main() {
    Statement stmt[50];
    int i = 0;
    FILE *file = fopen("input.txt", "r");

    while (fscanf(file, " %c = %[^\n]", &stmt[i].symbol, stmt[i].expr) == 2)
        i++;

    fclose(file);

    for (int k = 0; k < i; k++)
        for (int j = 0; j < k; j++)
            replaceAll(stmt[k].expr, stmt[j].symbol, stmt[j].expr);

    for (int j = 0; j < i; j++) 
        printf("%c = %s\n", stmt[j].symbol, stmt[j].expr);
}