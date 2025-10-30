// C program to implement shift-reduce parsing for the grammar:
// E -> E + E | E * E | ( E ) | id

// Things to note:
// 1. The program reads an input string from a file named "input.txt".
// 2. The input string should consist of the characters 'i', 'd', '+', '*', '(', and ')' only, where 'id' represents an identifier.
// 3. The parser prints the steps taken during parsing, showing the contents of the stack and the remaining input at each step.
// 4. Please ensure the input string is properly formatted in the input file. Spaces are not required between characters.

// Example input file content: id+id*id

// Code starts here

#include <stdio.h>

char stack[256], string[256];
int top = 0;

void check()
{

  if (stack[top - 2] == 'i' && stack[top - 1] == 'd')
  {
    stack[top - 2] = 'E';
    stack[top - 1] = '\0';
    printf("$%s\t%s$\t REDUCE TO E \n", stack, string);
    top--;
  }

  if ((stack[top - 3] == 'E' && stack[top - 2] == '+' && stack[top - 1] == 'E') ||
      (stack[top - 3] == 'E' && stack[top - 2] == '*' && stack[top - 1] == 'E') ||
      (stack[top - 3] == '(' && stack[top - 2] == 'E' && stack[top - 1] == ')'))
  {
    stack[top - 3] = 'E';
    stack[top - 2] = '\0';
    stack[top - 1] = '\0';
    printf("$%s\t%s$\t REDUCE TO E \n", stack, string);
    top -= 2;
  }
}

void main()
{
  FILE *file = fopen("input.txt", "r");
  if (fgets(string, sizeof(string), file) == NULL)
    printf("Error reading file");
  fclose(file);

  for (int i = 0; string[i] != '\0'; i++)
  {
    if (string[i] == 'i' && string[i + 1] == 'd')
    {
      stack[top++] = 'i';
      stack[top++] = 'd';
      string[i] = ' ';
      string[i + 1] = ' ';
      i++;
      printf("$%s\t%s$\tSHIFT->id\n", stack, string);
    }
    else
    {
      stack[top++] = string[i];
      string[i] = ' ';
      printf("$%s\t%s$\tSHIFT->symbols\n", stack, string);
    }
    check();
  }
}