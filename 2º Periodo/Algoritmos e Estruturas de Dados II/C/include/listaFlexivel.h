#ifndef LISTA_FLEXIVEL_H
#define LISTA_FLEXIVEL_H

typedef struct listaFlexivel {
    Celula *primeiro, *ultimo;
} ListaFlexivel;

// -- Constructor & Destructor
ListaFlexivel* lista_flexivel_inicializar ();
void lista_flexivel_free (ListaFlexivel** lista);

// -- Function: description (parameter) |-> output
// -- Push: insert end (char* s)|-> void
void lista_flexivel_inserir_inicio (ListaFlexivel* lista, char* string);
void lista_flexivel_inserir_fim (ListaFlexivel* lista, char* string);
void lista_flexivel_inserir_pos (ListaFlexivel* lista, char* string, int pos);

// -- dequeue: remove first (ListaFlexivel* lista)|-> char* = string
char* lista_flexivel_remover_inicio (ListaFlexivel* lista);
char* lista_flexivel_remover_fim (ListaFlexivel* lista);
char* lista_flexivel_remover_pos (ListaFlexivel* lista, int pos);

// -- Search: (ListaFlexivel* lista, char* string)|-> int (1:0)
int lista_flexivel_pesquisar (ListaFlexivel* lista, char* string);

// -- Print: (ListaFlexivel* lista)|-> void
void lista_flexivel_imprimir (ListaFlexivel* lista);

#endif
