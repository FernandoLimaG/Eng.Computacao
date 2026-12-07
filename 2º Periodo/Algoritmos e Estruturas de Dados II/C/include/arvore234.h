#ifndef ARVORE234_H
#define ARVORE234_H

typedef struct no234 No234;
typedef struct arvore234 Arvore234;

struct no234
{
    char* elementos[3];
    No234* filhos[4];
    int n;
};

struct arvore234
{
    No234* raiz;
};

Arvore234* arvore234_inicializar(void);
void arvore234_free(Arvore234**);
void arvore234_inserir(Arvore234*, char*);
void arvore234_remover(Arvore234*, char*);
int arvore234_pesquisar(Arvore234*, char*);
void arvore234_imprimir(Arvore234*);

#endif
