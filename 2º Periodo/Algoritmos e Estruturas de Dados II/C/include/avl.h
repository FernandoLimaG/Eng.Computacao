#ifndef AVL_H
#define AVL_H

typedef struct avl Avl;
typedef struct noAvl NoAvl;

struct noAvl {
    int altura;
    int elemento;
    NoAvl *esq, *dir;
};

struct avl {
    NoAvl *raiz;
};

// -- Constructor & Destructor
Avl* avl_inicializar();
void avl_free(Avl** avl);

// -- Métodos Públicos
void avl_inserir(Avl* arvore, int x);
int avl_remover(Avl* arvore, int x);
int avl_pesquisar(Avl* arvore, int x);
void avl_imprimir(Avl* avl);

#endif
