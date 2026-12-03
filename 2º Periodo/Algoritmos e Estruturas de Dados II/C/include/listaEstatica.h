#ifndef LISTA_ESTATICA_H
#define LISTA_ESTATICA_H

typedef struct listaEstatica {
    int n;
    int cap;
    char** lista;
} ListaEstatica;

// -- Constructor & Destructor
ListaEstatica* lista_estatica_inicializar (int cap);
void lista_estatica_free (ListaEstatica** lista);

// -- Function: description (parameter) |-> output
// -- Push: insert end (char* s)|-> void
void lista_estatica_inserir_inicio (ListaEstatica* lista, char* string);
void lista_estatica_inserir_fim (ListaEstatica* lista, char* string);
void lista_estatica_inserir_pos (ListaEstatica* lista, char* string, int pos);

// -- dequeue: remove first (ListaEstatica* lista)|-> char* = string
char* lista_estatica_remover_inicio (ListaEstatica* lista);
char* lista_estatica_remover_fim (ListaEstatica* lista);
char* lista_estatica_remover_pos (ListaEstatica* lista, int pos);

// -- Search: (ListaEstatica* lista, char* string)|-> int (1:0)
int lista_estatica_pesquisar (ListaEstatica* lista, char* string);

// -- Print: (ListaEstatica* lista)|-> void
void lista_estatica_imprimir (ListaEstatica* lista);

#endif
