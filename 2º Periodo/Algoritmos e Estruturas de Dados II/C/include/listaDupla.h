#ifndef LISTA_DUPLA_H
#define LISTA_DUPLA_H

typedef struct listaDupla {
    CelulaDupla *primeiro, *ultimo;
} ListaDupla;

// -- Constructor & Destructor
ListaDupla* lista_dupla_inicializar ();
void lista_dupla_free (ListaDupla** lista);

// -- Function: description (parameter) |-> output
// -- Push: insert end (char* s)|-> void
void lista_dupla_inserir_inicio (ListaDupla* lista, char* string);
void lista_dupla_inserir_fim (ListaDupla* lista, char* string);
void lista_dupla_inserir_pos (ListaDupla* lista, char* string, int pos);

// -- dequeue: remove first (ListaDupla* lista)|-> char* = string
char* lista_dupla_remover_inicio (ListaDupla* lista);
char* lista_dupla_remover_fim (ListaDupla* lista);
char* lista_dupla_remover_pos (ListaDupla* lista, int pos);

// -- Search: (ListaDupla* lista, char* string)|-> int (1:0)
int lista_dupla_pesquisar (ListaDupla* lista, char* string);

// -- Print: (ListaDupla* lista)|-> void
void lista_dupla_imprimir (ListaDupla* lista);

#endif
