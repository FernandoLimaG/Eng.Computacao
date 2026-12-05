#include "../include/bibc.h"

Abp* abp_inicializar()
{
    Abp* nova = (Abp*)malloc(sizeof(struct abp));
    if (nova == NULL) { mallocErr("<Tree>ABP"); }
    else { nova->raiz = NULL; }
    return nova;
}

void abp_free_rec(NoAbp* no)
{
    if (no != NULL) {
        abp_free_rec(no->esq);
        abp_free_rec(no->dir);
        free(no);
    }
}

void abp_free(Abp** abp)
{
    if (abp == NULL) { nullErr("<struct>ABP"); }
    else {
        abp_free_rec((*abp)->raiz);
        (*abp)->raiz = NULL;
        free(*abp);
        *abp = NULL;
    }
}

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

NoAbp* abp_inserir_rec(NoAbp* no, int x)
{
    if (no == NULL) { no = novo_no(x); }
    else if (x < no->elemento) { no->esq = abp_inserir_rec(no->esq,x); }
    else if (x > no->elemento) { no->dir = abp_inserir_rec(no->dir,x); }
    else { duplicateErr("<Tree>ABP"); }
    return no;
}

void abp_inserir(Abp* abp, int x)
{
    if (abp == NULL) { nullErr("<Tree>ABP"); }
    else { abp->raiz = abp_inserir_rec(abp->raiz,x); }
}

int abp_pesquisar_rec(NoAbp* no, int x)
{
    int resp;
    if (no == NULL) { resp = 0; }
    else if (no->elemento == x) { resp = 1; }
    else if (x < no->elemento) { resp = abp_pesquisar_rec(no->esq,x); }
    else { resp = abp_pesquisar_rec(no->dir,x); }
    return resp;
}

int abp_pesquisar(Abp* abp, int x)
{
    int resp = 0;
    if (abp == NULL) { nullErr("<Tree>ABP"); }
    else { resp = abp_pesquisar_rec(abp->raiz,x); }
    return resp;
}

void abp_emOrdem(NoAbp* no)
{
    if (no != NULL) {
        abp_emOrdem(no->esq);
        printf("%d ", no->elemento);
        abp_emOrdem(no->dir);
    }
}

void abp_preOrdem(NoAbp* no)
{
    if (no != NULL) {
        printf("%d ", no->elemento);
        abp_preOrdem(no->esq);
        abp_preOrdem(no->dir);
    }
}

void abp_posOrdem(NoAbp* no)
{
    if (no != NULL) {
        abp_posOrdem(no->esq);
        abp_posOrdem(no->dir);
        printf("%d ", no->elemento);
    }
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
            case 1:{ abp_emOrdem(abp->raiz); break; }
            case 2:{ abp_preOrdem(abp->raiz); break; }
            case 3:{ abp_posOrdem(abp->raiz); break; }
            default: { printf("Opção inválida\n"); }
        }
        printf("\n");
    }
}
