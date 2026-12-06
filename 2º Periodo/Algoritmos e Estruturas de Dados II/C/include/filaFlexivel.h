#ifndef FILA_FLEXIVEL_H
#define FILA_FLEXIVEL_H

typedef struct filaFlexivel
{
    Celula* primeiro;
    Celula* ultimo;
} FilaFlexivel;

FilaFlexivel* fila_flexivel_inicializar ();

void fila_flexivel_free (FilaFlexivel** p);

void fila_flexivel_inserir (FilaFlexivel* p, char* s);

char* fila_flexivel_remover (FilaFlexivel* p);

int fila_flexivel_pesquisar (FilaFlexivel* p, char* s);

void fila_flexivel_imprimir (FilaFlexivel* p);

#endif
