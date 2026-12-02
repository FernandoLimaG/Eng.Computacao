#ifndef ABP_H
#define ABP_H

typedef struct abp Abp;
typedef struct noAbp NoAbp;

struct noAbp
{
    int elemento;
    NoAbp *esq, *dir;
};

struct abp
{
    NoAbp *raiz;
};

// -- Constructor & Destructor
Abp* abp_inicializar();
void abp_free(Abp** abp);
NoAbp* novo_no(int elemento);

// -- Insert
NoAbp* abp_inserir_rec(NoAbp* no, int x);
void abp_inserir(Abp* arvore, int x);

// -- Remove


// -- Search 
int abp_pesquisar_rec(NoAbp* no, int x);
int abp_pesquisar(Abp* arvore, int x);

// -- Ordered
void abp_emOrdem(NoAbp* no);

// -- Pre-Order
void abp_preOrdem(NoAbp* no);

// -- Post-Order
void abp_posOrdem(NoAbp* no);

// -- Print
void abp_imprimir(Abp* abp);

#endif
