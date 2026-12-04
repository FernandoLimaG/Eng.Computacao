#include "../include/bibc.h"

char* new_string (char* prompt)
{
    char* str, buffer[1000];
    printf("%s",prompt);
    scanf(" %[^\n]", buffer);

    int len = strlen(buffer)+1;
    str = (char*)malloc(len * sizeof(char));
    if (str == NULL) { mallocErr("<char*>new_string"); }
    else { strcpy(str,buffer); }
    return str;
}
