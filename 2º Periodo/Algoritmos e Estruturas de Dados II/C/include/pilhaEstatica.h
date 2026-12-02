#ifndef PILHA_ESTATICA_H
#define PILHA_ESTATICA_H

typedef struct pilhaEstatica {
    int n;
    int cap;
    char** pilha;
} PilhaEstatica;

// -- Constructor & Destructor
PilhaEstatica* pilha_estatica_inicializar (int cap);
void pilha_estatica_free (PilhaEstatica** pilha);

// -- Function: description (parameter) |-> output
// -- Push: insert end (char* s)|-> void
void pilha_estatica_inserir (PilhaEstatica* pilha, char* string);

// -- Pop: remove end (PilhaEstatica* pilha)|-> char* = string
char* pilha_estatica_remover (PilhaEstatica* pilha);

// -- Search: (PilhaEstatica* pilha, char* string)|-> boolean (true:false)
int pilha_estatica_pesquisar (PilhaEstatica* pilha, char* string);

// -- Print: (PilhaEstatica* pilha)|-> void
void pilha_estatica_imprimir (PilhaEstatica* pilha);

#endif
