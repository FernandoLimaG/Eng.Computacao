#ifndef ABP_H
#define ABP_H

typedef struct abp Abp;
typedef struct noAbp NoAbp;

struct noAbp {
    int elemento;
    NoAbp *esq, *dir;
};

struct abp {
    NoAbp *raiz;
};

// -- Constructor & Destructor
Abp* abp_inicializar();
void abp_free(Abp** abp);

// -- Métodos Públicos
void abp_inserir(Abp* arvore, int x);
int abp_remover(Abp* arvore, int x);
int abp_pesquisar(Abp* arvore, int x);
void abp_imprimir(Abp* abp);

#endif
