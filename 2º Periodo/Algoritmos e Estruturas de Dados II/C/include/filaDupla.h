#ifndef FILA_DUPLA_H
#define FILA_DUPLA_H

typedef struct filaDupla {
    CelulaDupla *primeiro, *ultimo;
} FilaDupla;

// -- Constructor & Destructor
FilaDupla* fila_dupla_inicializar ();
void fila_dupla_free (FilaDupla** f);

// -- Métodos Públicos
void fila_dupla_inserir (FilaDupla* f, char* s);
char* fila_dupla_remover (FilaDupla* f);
int fila_dupla_pesquisar (FilaDupla* f, char* s);
void fila_dupla_imprimir (FilaDupla* f);

#endif
