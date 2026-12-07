#include "../include/bibc.h"

Abp* abp_inicializar()
{
    Abp* nova = (Abp*)malloc(sizeof(struct abp));
    if (nova == NULL) { mallocErr("<Tree>ABP"); }
    else { nova->raiz = NULL; }
    return nova;
}

static void liberar(NoAbp* no)
{
    if (no != NULL) {
        liberar(no->esq);
        liberar(no->dir);
        free(no);
    }
}

void abp_free(Abp** abp)
{
    if (abp == NULL) { nullErr("<struct>ABP"); }
    else {
        liberar((*abp)->raiz);
        (*abp)->raiz = NULL;
        free(*abp);
        *abp = NULL;
    }
}

// -- Métodos Privados
static NoAbp* novo_no(int x)
{
    NoAbp* novo = (NoAbp*)malloc(sizeof(NoAbp));
    if (novo != NULL) {
        novo->elemento = x;
        novo->esq = NULL;
        novo->dir = NULL;
    }
    return novo;
}

static NoAbp* inserir(NoAbp* no, int x)
{
    if (no == NULL) { no = novo_no(x); }
    else if (x < no->elemento) { no->esq = inserir(no->esq,x); }
    else if (x > no->elemento) { no->dir = inserir(no->dir,x); }
    else { duplicateErr("<Tree>ABP"); }
    return no;
}

static NoAbp* remover(NoAbp* no, int x)
{
    if (no == NULL) { printf("Elemento não encontrado!\n"); }
    else if (x < no->elemento) { no->esq = remover(no->esq,x); }
    else if (x > no->elemento) { no->dir = remover(no->dir,x); }
    else {
        if (no->esq == NULL) {
            NoAbp* tmp = no;
            no = no->dir;
            free(tmp);
        }
        else if (no->dir == NULL) {
            NoAbp* tmp = no;
            no = no->esq;
            free(tmp);
        }
        else {
            NoAbp* tmp = no->esq;
            while (tmp->dir != NULL) { tmp = tmp->dir; }
            no->elemento = tmp->elemento;
            no->esq = remover(no->esq,tmp->elemento);
        }
    }
    return no;
}

static int pesquisar(NoAbp* no, int x)
{
    int resp;
    if (no == NULL) { resp = 0; }
    else if (no->elemento == x) { resp = 1; }
    else if (x < no->elemento) { resp = pesquisar(no->esq,x); }
    else { resp = pesquisar(no->dir,x); }
    return resp;
}

static void emOrdem(NoAbp* no)
{
    if (no != NULL) {
        emOrdem(no->esq);
        printf("%d ", no->elemento);
        emOrdem(no->dir);
    }
}

static void preOrdem(NoAbp* no)
{
    if (no != NULL) {
        printf("%d ", no->elemento);
        preOrdem(no->esq);
        preOrdem(no->dir);
    }
}

static void posOrdem(NoAbp* no)
{
    if (no != NULL) {
        posOrdem(no->esq);
        posOrdem(no->dir);
        printf("%d ", no->elemento);
    }
}

// -- Métodos Públicos
void abp_inserir(Abp* abp, int x)
{
    if (abp == NULL) { nullErr("<Tree>ABP"); }
    else { abp->raiz = inserir(abp->raiz,x); }
}

int abp_pesquisar(Abp* abp, int x)
{
    int resp = 0;
    if (abp == NULL) { nullErr("<Tree>ABP"); }
    else { resp = pesquisar(abp->raiz,x); }
    return resp;
}

int abp_remover(Abp* abp, int x)
{
    int resp = 1;
    if (abp == NULL || abp->raiz == NULL) { resp = 0; }
    else { abp->raiz = remover(abp->raiz,x); }
    return resp;
}

void abp_imprimir(Abp* abp)
{
    if (abp == NULL) { nullErr("<Tree>ABP"); }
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
            case 1:{ emOrdem(abp->raiz); break; }
            case 2:{ preOrdem(abp->raiz); break; }
            case 3:{ posOrdem(abp->raiz); break; }
            default: { printf("Opção inválida\n"); }
        }
        printf("\n");
    }
}
