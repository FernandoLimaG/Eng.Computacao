#ifndef PILHA_DUPLA_H
#define PILHA_DUPLA_H

typedef struct pilhaDupla {
    CelulaDupla *primeiro, *ultimo;
} PilhaDupla;

// -- Constructor & Destructor
PilhaDupla* pilha_dupla_inicializar ();
void pilha_dupla_free (PilhaDupla** f);

// -- Métodos Públicos
void pilha_dupla_inserir (PilhaDupla* f, char* s);
char* pilha_dupla_remover (PilhaDupla* f);
int pilha_dupla_pesquisar (PilhaDupla* f, char* s);
void pilha_dupla_imprimir (PilhaDupla* f);

#endif
