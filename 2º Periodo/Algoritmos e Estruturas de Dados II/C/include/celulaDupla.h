#ifndef CELULA_DUPLA_H
#define CELULA_DUPLA_H

typedef struct celulaDupla CelulaDupla;

struct celulaDupla {
    char* elemento;
    CelulaDupla *ant, *prox;
};

CelulaDupla* nova_celula_dupla (char* s);

#endif
