// File: src/main.c
#include <stdio.h>
#include <stdlib.h>
#include "../include/mystrfunctions.h"
#include "../include/myfilefunctions.h"

int main() {
    printf("--- Testing String Functions ---\n");

    char s1[50] = "Hello";
    char s2[50];
    char s3[50] = " World";

    mystrcpy(s2, s1);
    printf("Copied: %s\n", s2);

    printf("Length of s1: %d\n", mystrlen(s1));

    mystrcat(s1, s3);
    printf("Concatenated: %s\n", s1);

    printf("\n--- Testing File Functions ---\n");

    FILE* f = fopen("test.txt", "r");
    if (!f) {
        printf("Failed to open test.txt\n");
        return -1;
    }

    int lines, words, chars;
    if (wordCount(f, &lines, &words, &chars) == 0) {
        printf("Lines: %d, Words: %d, Chars: %d\n", lines, words, chars);
    }

    char** matches;
    int found = mygrep(f, "Hello", &matches);
    if (found > 0) {
        printf("Found %d lines containing 'Hello':\n", found);
        for (int i = 0; i < found; i++) {
            printf("%s", matches[i]);
            free(matches[i]);
        }
        free(matches);
    }

    fclose(f);
    return 0;
}
