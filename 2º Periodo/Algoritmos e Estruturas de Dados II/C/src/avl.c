#include "../include/bibc.h"

Avl* avl_inicializar()
{
    Avl* nova = (Avl*)malloc(sizeof(Avl));
    if (nova == NULL) { mallocErr("<Tree>AVL"); }
    else { nova->raiz = NULL; }
    return nova;
}

static void liberar(NoAvl* no)
{
    if (no != NULL) {
        liberar(no->esq);
        liberar(no->dir);
        free(no);
    }
}

void avl_free(Avl** avl)
{
    if (avl == NULL) { nullErr("<struct>AVL"); }
    else {
        liberar((*avl)->raiz);
        (*avl)->raiz = NULL;
        free(*avl);
        *avl = NULL;
    }
}

// -- Métodos Privados
static NoAvl* novo_no(int x)
{
    NoAvl* novo = (NoAvl*)malloc(sizeof(NoAvl));
    if (novo != NULL) {
        novo->altura = 1;
        novo->elemento = x;
        novo->esq = NULL;
        novo->dir = NULL;
    }
    return novo;
}

// -- Métodos Auxiliares
static int altura(NoAvl* no) { return (no == NULL ? 0 : no->altura); }

static void atualizar_altura(NoAvl* no)
{
    int esq = altura(no->esq);
    int dir = altura(no->dir);
    no->altura = 1 + (esq > dir ? esq : dir);
}

static int fator(NoAvl* no)
{
    return (no == NULL ? 0 : altura(no->dir) - altura(no->esq));
}

// -- Rotações
static NoAvl* rotacionarEsq(NoAvl* no)
{
    NoAvl* dir = no->dir;
    no->dir = dir->esq;
    dir->esq = no;

    atualizar_altura(no);
    atualizar_altura(dir);

    return dir;
}

static NoAvl* rotacionarDir(NoAvl* no)
{
    NoAvl* esq = no->esq;
    no->esq = esq->dir;
    esq->dir = no;

    atualizar_altura(no);
    atualizar_altura(esq);

    return esq;
}

static NoAvl* rotacionarEsqDir(NoAvl* no)
{
    no->esq = rotacionarEsq(no->esq);
    return rotacionarDir(no);
}

static NoAvl* rotacionarDirEsq(NoAvl* no)
{
    no->dir = rotacionarDir(no->dir);
    return rotacionarEsq(no);
}

// -- Balanceamento
static NoAvl* balancear(NoAvl* no)
{
    if (no != NULL) {
        atualizar_altura(no);
        int fb = fator(no);

        if (fb > 1) {
            if (fator(no->dir) < 0) { no = rotacionarDirEsq(no); }
            else { no = rotacionarEsq(no); }
        }
        else if (fb < -1) {
            if (fator(no->esq) > 0) { no = rotacionarEsqDir(no); }
            else { no = rotacionarDir(no); }
        }
    }
    return no;
}

static NoAvl* inserir(NoAvl* no, int x)
{
    if (no == NULL) { no = novo_no(x); }
    else if (x < no->elemento) { no->esq = inserir(no->esq,x); }
    else if (x > no->elemento) { no->dir = inserir(no->dir,x); }
    else { duplicateErr("<Tree>AVL"); }
    return balancear(no);
}

static NoAvl* remover(NoAvl* no, int x)
{
    if (no == NULL) { printf("Elemento não encontrado!\n"); }
    else if (x < no->elemento) { no->esq = remover(no->esq,x); }
    else if (x > no->elemento) { no->dir = remover(no->dir,x); }
    else {
        if (no->esq == NULL) {
            NoAvl* tmp = no;
            no = no->dir;
            free(tmp);
        }
        else if (no->dir == NULL) {
            NoAvl* tmp = no;
            no = no->esq;
            free(tmp);
        }
        else {
            NoAvl* tmp = no->esq;
            while (tmp->dir != NULL) { tmp = tmp->dir; }
            no->elemento = tmp->elemento;
            no->esq = remover(no->esq,tmp->elemento);
        }
    }
    return balancear(no);
}

static int pesquisar(NoAvl* no, int x)
{
    int resp;
    if (no == NULL) { resp = 0; }
    else if (no->elemento == x) { resp = 1; }
    else if (x < no->elemento) { resp = pesquisar(no->esq,x); }
    else { resp = pesquisar(no->dir,x); }
    return resp;
}

// -- Caminhamentos
static void emOrdem(NoAvl* no)
{
    if (no != NULL) {
        emOrdem(no->esq);
        printf("%d ", no->elemento);
        emOrdem(no->dir);
    }
}

static void preOrdem(NoAvl* no)
{
    if (no != NULL) {
        printf("%d ", no->elemento);
        preOrdem(no->esq);
        preOrdem(no->dir);
    }
}

static void posOrdem(NoAvl* no)
{
    if (no != NULL) {
        posOrdem(no->esq);
        posOrdem(no->dir);
        printf("%d ", no->elemento);
    }
}

// -- Métodos Públicos
void avl_inserir(Avl* avl, int x)
{
    if (avl == NULL) { nullErr("<Tree>AVL"); }
    else { avl->raiz = inserir(avl->raiz,x); }
}

int avl_pesquisar(Avl* avl, int x)
{
    int resp = 0;
    if (avl == NULL) { nullErr("<Tree>AVL"); }
    else { resp = pesquisar(avl->raiz,x); }
    return resp;
}

int avl_remover(Avl* avl, int x)
{
    int resp = 1;
    if (avl == NULL) { resp = 0; }
    else { avl->raiz = remover(avl->raiz,x); }
    return resp;
}

void avl_imprimir(Avl* avl)
{
    if (avl == NULL) { nullErr("<Tree>AVL"); }
    else {
        int op;
        printf("Caminhamentos\n");
        printf("1. Em Ordem\n2. Pré Ordem\n3. Pós Ordem\n0. Retornar\nEscolha: ");
        scanf("%d", &op);
        printf("\n");
        if (!op) {
            printf("\n");
            return;
        }
        switch (op) {
            case 1:{ emOrdem(avl->raiz); break; }
            case 2:{ preOrdem(avl->raiz); break; }
            case 3:{ posOrdem(avl->raiz); break; }
            default: { printf("Opção inválida\n"); }
        }
        printf("\n");
    }
}
