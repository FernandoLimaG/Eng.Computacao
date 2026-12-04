#ifndef PILHA_FLEXIVEL_H
#define PILHA_FLEXIVEL_H

typedef struct pilhaFlexivel
{
    Celula* primeiro;
    Celula* ultimo;
} PilhaFlexivel;

PilhaFlexivel* pilha_flexivel_inicializar ();

void pilha_flexivel_free (PilhaFlexivel** p);

void pilha_flexivel_inserir (PilhaFlexivel* p, char* s);

char* pilha_flexivel_remover (PilhaFlexivel* p);

int pilha_flexivel_pesquisar (PilhaFlexivel* p, char* s);

void pilha_flexivel_imprimir (PilhaFlexivel* p);

#endif
