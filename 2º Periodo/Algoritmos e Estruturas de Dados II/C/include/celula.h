#ifndef CELULA_H
#define CELULA_H

typedef struct celula Celula;

struct celula {
    char* elemento;
    Celula* prox;
};

Celula* nova_celula (char* s);

#endif
