#ifndef FILA_ESTATICA_H
#define FILA_ESTATICA_H

typedef struct filaEstatica {
    int n;
    int cap;
    char** fila;
} FilaEstatica;

// -- Constructor & Destructor
FilaEstatica* fila_estatica_inicializar (int cap);
void fila_estatica_free (FilaEstatica** fila);

// -- Function: description (parameter) |-> output
// -- Push: insert end (char* s)|-> void
void fila_estatica_inserir (FilaEstatica* fila, char* string);

// -- dequeue: remove first (FilaEstatica* fila)|-> char* = string
char* fila_estatica_remover (FilaEstatica* fila);

// -- Search: (FilaEstatica* fila, char* string)|-> int (1:0)
int fila_estatica_pesquisar (FilaEstatica* fila, char* string);

// -- Print: (FilaEstatica* fila)|-> void
void fila_estatica_imprimir (FilaEstatica* fila);

#endif
