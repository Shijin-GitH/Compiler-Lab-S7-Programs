// C program to compute the epsilon closure of states in an NFA

// Things to note:
// 1. The program reads the number of states and transitions from an input file named "input.txt".
// 2. Each transition is expected to be in the format "from_state to_state", where both states are integers.
// 3. The number of states should be specified on the first line of the input file.
// 4. The states are represented as integers starting from 0.

// Example input file content:
// 3
// 0 1
// 1 2
// 0 2

// Example output showing the epsilon closure of each state:
// Epsilon closure of each state:
// 0 -> { 0 1 2 }
// 1 -> { 1 2 }
// 2 -> { 2 }

//Code starts here

#include <stdio.h>

int transitions[50][50], count[50] = {0}, num;

void dfs(int state, int visited[]) {
    if (visited[state]) 
        return;
    visited[state] = 1;
    printf("%d ", state);
    for (int i = 0; i < count[state]; i++)
        dfs(transitions[state][i], visited);
}

void main() {
    FILE *file = fopen("input.txt", "r");
    fscanf(file, "%d", &num);

    int s1, s2;
    while (fscanf(file, "%d %d", &s1, &s2) == 2)
        transitions[s1][count[s1]++] = s2;

    printf("Epsilon closure of each state:\n");
    for (int i = 0; i < num; i++) {
        int visited[50] = {0};
        printf("%d -> { ", i);
        dfs(i, visited);
        printf("}\n");
    }
    fclose(file);
}