#ifndef BICOLOR_H
#define BICOLOR_H

typedef struct noBicolor NoBicolor;
typedef struct bicolor Bicolor;

struct noBicolor
{
    char* elemento;
    int cor;
    NoBicolor *esq, *dir, *pai;
};

struct bicolor
{
    NoBicolor* raiz;
};

Bicolor* bicolor_inicializar(void);
void bicolor_free(Bicolor**);
void bicolor_inserir(Bicolor*, char*);
void bicolor_remover(Bicolor*, char*);
int bicolor_pesquisar(Bicolor*, char*);
void bicolor_imprimir(Bicolor*);

#endif
