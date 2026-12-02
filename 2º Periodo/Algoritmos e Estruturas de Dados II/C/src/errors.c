#include <stdio.h>
#include "../include/errors.h"

// -- Invalid <param> errors
void mallocErr(char* s) { printf("Erro de alocação de memória - Estrutura: %s\n", s); }
void nullErr(char* s) { printf("Estrutura <%s> é NULA\n", s); }

// -- Overflow & Underflow
void overflow(char* s) { printf("%s - OVERFLOW\n", s); }
void underflow(char* s) { printf("%s - UNDERFLOW\n", s); }

// -- Dupe Insertion
void duplicateErr(char* s) { printf("%s - INSERÇÃO DUPLICADA PROIBIDA", s); }
