// File: src/myfilefunctions.c
#include "../include/myfilefunctions.h"
#include <stdlib.h>
#include <string.h>

// Count lines, words, and characters in a file
int wordCount(FILE* file, int* lines, int* words, int* chars) {
    if (!file) return -1;

    *lines = *words = *chars = 0;
    char c;
    int in_word = 0;

    while ((c = fgetc(file)) != EOF) {
        (*chars)++;
        if (c == '\n') (*lines)++;
        if (c == ' ' || c == '\n' || c == '\t') {
            in_word = 0;
        } else if (!in_word) {
            in_word = 1;
            (*words)++;
        }
    }
    rewind(file); // reset file pointer
    return 0;
}

// Simple grep-like function
int mygrep(FILE* fp, const char* search_str, char*** matches) {
    if (!fp || !search_str) return -1;

    size_t bufsize = 256;
    char* buffer = malloc(bufsize);
    int count = 0;
    *matches = NULL;

    while (fgets(buffer, bufsize, fp)) {
        if (strstr(buffer, search_str)) {
            *matches = realloc(*matches, sizeof(char*) * (count + 1));
            (*matches)[count] = strdup(buffer);
            count++;
        }
    }
    rewind(fp);
    free(buffer);
    return count;
}
