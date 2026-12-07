#include "../include/bibc.h"

#define PRETO 0
#define VERMELHO 1

// -- Constructor & Destructor
Bicolor* bicolor_inicializar()
{
    Bicolor* nova = (Bicolor*)malloc(sizeof(Bicolor));
    if (nova == NULL) { mallocErr("<Tree>Bicolor"); }
    else { nova->raiz = NULL; }
    return nova;
}

static void liberar(NoBicolor* no)
{
    if (no != NULL) {
        liberar(no->esq);
        liberar(no->dir);
        free(no->elemento);
        free(no);
    }
}

void bicolor_free(Bicolor** arvore)
{
    if (arvore == NULL || *arvore == NULL) {
        nullErr("<Tree>Bicolor");
    } else {
        liberar((*arvore)->raiz);
        free(*arvore);
        *arvore = NULL;
    }
}

// -- Métodos Privados
static NoBicolor* novo_no(char* x)
{
    NoBicolor* novo = (NoBicolor*)malloc(sizeof(NoBicolor));
    if (novo != NULL) {
        novo->elemento = x;
        novo->cor = VERMELHO;
        novo->esq = NULL;
        novo->dir = NULL;
        novo->pai = NULL;
    } else { mallocErr("<NoBicolor*>"); }
    return novo;
}

static int cor(NoBicolor* no)
{
    return (no == NULL ? PRETO : no->cor);
}

static void colorir(NoBicolor* no, int c)
{
    if (no != NULL) { no->cor = c; }
}

static int pesquisar(NoBicolor* no, char* x)
{
    int resp = 0;
    if (no != NULL) {
        int cmp = strcmp(x,no->elemento);

        if (cmp == 0) { resp = 1; }
        else if (cmp < 0) { resp = pesquisar(no->esq,x); }
        else { resp = pesquisar(no->dir,x); }
    }
    return resp;
}

// -- Rotações
static void rotacaoEsq(Bicolor* arvore, NoBicolor* no)
{
    NoBicolor* dir = no->dir;

    no->dir = dir->esq;
    if (dir->esq != NULL) { dir->esq->pai = no; }

    dir->pai = no->pai;

    if (no->pai == NULL) { arvore->raiz = dir; }
    else if (no == no->pai->esq) { no->pai->esq = dir; }
    else { no->pai->dir = dir; }

    dir->esq = no;
    no->pai = dir;
}

static void rotacaoDir(Bicolor* arvore, NoBicolor* no)
{
    NoBicolor* esq = no->esq;

    no->esq = esq->dir;
    if (esq->dir != NULL) { esq->dir->pai = no; }

    esq->pai = no->pai;

    if (no->pai == NULL) { arvore->raiz = esq; }
    else if (no == no->pai->esq) { no->pai->esq = esq; }
    else { no->pai->dir = esq; }

    esq->dir = no;
    no->pai = esq;
}

static void rotacaoEsqDir(Bicolor* arvore, NoBicolor* no)
{
    rotacaoEsq(arvore,no->esq);
    rotacaoDir(arvore,no);
}

static void rotacaoDirEsq(Bicolor* arvore, NoBicolor* no)
{
    rotacaoDir(arvore,no->dir);
    rotacaoEsq(arvore,no);
}

// -- Balanceamento de Inserção
static void balancear(Bicolor* arvore, NoBicolor* no)
{
    if (no != NULL && cor(no->pai) == VERMELHO) {
        NoBicolor* pai = no->pai;
        NoBicolor* avo = pai->pai;
        NoBicolor* tio;

        if (pai == avo->esq) {
            tio = avo->dir;

            if (cor(tio) == VERMELHO) {
                colorir(pai,PRETO);
                colorir(tio,PRETO);
                colorir(avo,VERMELHO);
                balancear(arvore,avo);
            }
            else if (no == pai->esq) {
                colorir(pai,PRETO);
                colorir(avo,VERMELHO);
                rotacaoDir(arvore,avo);
            }
            else {
                colorir(no,PRETO);
                colorir(avo,VERMELHO);
                rotacaoEsqDir(arvore,avo);
            }
        }
        else {
            tio = avo->esq;

            if (cor(tio) == VERMELHO) {
                colorir(pai,PRETO);
                colorir(tio,PRETO);
                colorir(avo,VERMELHO);
                balancear(arvore,avo);
            }
            else if (no == pai->dir) {
                colorir(pai,PRETO);
                colorir(avo,VERMELHO);
                rotacaoEsq(arvore,avo);
            }
            else {
                colorir(no,PRETO);
                colorir(avo,VERMELHO);
                rotacaoDirEsq(arvore,avo);
            }
        }
    }

    colorir(arvore->raiz,PRETO);
}

// -- Inserção
static void inserir(Bicolor* arvore, NoBicolor* pai,
                   NoBicolor* no, char* x)
{
    if (no == NULL) {
        NoBicolor* novo = novo_no(x);

        if (novo != NULL) {
            novo->pai = pai;

            if (pai == NULL) { arvore->raiz = novo; }
            else if (strcmp(x,pai->elemento) < 0) {
                pai->esq = novo;
            }
            else { pai->dir = novo; }

            balancear(arvore,novo);
        } else { free(x); }
    }
    else {
        int cmp = strcmp(x,no->elemento);

        if (cmp < 0) {
            inserir(arvore,no,no->esq,x);
        }
        else if (cmp > 0) {
            inserir(arvore,no,no->dir,x);
        }
        else {
            free(x);
            duplicateErr("<Tree>Bicolor");
        }
    }
}

// -- Balanceamento de Remoção
static void balancear_remocao(Bicolor* arvore,
                              NoBicolor* no, NoBicolor* pai)
{
    while (no != arvore->raiz && cor(no) == PRETO) {
        if (no == pai->esq) {
            NoBicolor* irmao = pai->dir;

            if (cor(irmao) == VERMELHO) {
                colorir(irmao,PRETO);
                colorir(pai,VERMELHO);
                rotacaoEsq(arvore,pai);
                irmao = pai->dir;
            }

            if (irmao == NULL) {
                no = pai;
                pai = no->pai;
            }
            else if (cor(irmao->esq) == PRETO &&
                     cor(irmao->dir) == PRETO) {
                colorir(irmao,VERMELHO);
                no = pai;
                pai = no->pai;
            }
            else {
                if (cor(irmao->dir) == PRETO) {
                    colorir(irmao->esq,PRETO);
                    colorir(irmao,VERMELHO);
                    rotacaoDir(arvore,irmao);
                    irmao = pai->dir;
                }

                colorir(irmao,cor(pai));
                colorir(pai,PRETO);
                colorir(irmao->dir,PRETO);
                rotacaoEsq(arvore,pai);

                no = arvore->raiz;
            }
        }
        else {
            NoBicolor* irmao = pai->esq;

            if (cor(irmao) == VERMELHO) {
                colorir(irmao,PRETO);
                colorir(pai,VERMELHO);
                rotacaoDir(arvore,pai);
                irmao = pai->esq;
            }

            if (irmao == NULL) {
                no = pai;
                pai = no->pai;
            }
            else if (cor(irmao->esq) == PRETO &&
                     cor(irmao->dir) == PRETO) {
                colorir(irmao,VERMELHO);
                no = pai;
                pai = no->pai;
            }
            else {
                if (cor(irmao->esq) == PRETO) {
                    colorir(irmao->dir,PRETO);
                    colorir(irmao,VERMELHO);
                    rotacaoEsq(arvore,irmao);
                    irmao = pai->esq;
                }

                colorir(irmao,cor(pai));
                colorir(pai,PRETO);
                colorir(irmao->esq,PRETO);
                rotacaoDir(arvore,pai);

                no = arvore->raiz;
            }
        }
    }

    colorir(no,PRETO);
}

// -- Remoção
static void remover(Bicolor* arvore, NoBicolor* no, char* x)
{
    if (no == NULL) { printf("Elemento não encontrado!\n"); }
    else {
        int cmp = strcmp(x,no->elemento);

        if (cmp < 0) { remover(arvore,no->esq,x); }
        else if (cmp > 0) { remover(arvore,no->dir,x); }
        else {
            if (no->esq != NULL && no->dir != NULL) {
                NoBicolor* tmp = no->esq;

                while (tmp->dir != NULL) { tmp = tmp->dir; }

                // Transfere a string do antecessor
                char* elemento = no->elemento;
                no->elemento = tmp->elemento;
                tmp->elemento = elemento;

                // Remove diretamente o antecessor
                remover(arvore,tmp,elemento);
            }
            else {
                NoBicolor* filho = (no->esq != NULL ?
                                   no->esq : no->dir);
                NoBicolor* pai = no->pai;
                int cor_original = no->cor;

                if (filho != NULL) { filho->pai = pai; }

                if (pai == NULL) { arvore->raiz = filho; }
                else if (no == pai->esq) { pai->esq = filho; }
                else { pai->dir = filho; }

                free(no->elemento);
                free(no);

                if (cor_original == PRETO) {
                    balancear_remocao(arvore,filho,pai);
                }
            }
        }
    }
}

// -- Caminhamentos
static void emOrdem(NoBicolor* no)
{
    if (no != NULL) {
        emOrdem(no->esq);
        printf("%s(%c) ", no->elemento, no->cor ? 'V' : 'P');
        emOrdem(no->dir);
    }
}

static void preOrdem(NoBicolor* no)
{
    if (no != NULL) {
        printf("%s(%c) ", no->elemento, no->cor ? 'V' : 'P');
        preOrdem(no->esq);
        preOrdem(no->dir);
    }
}

static void posOrdem(NoBicolor* no)
{
    if (no != NULL) {
        posOrdem(no->esq);
        posOrdem(no->dir);
        printf("%s(%c) ", no->elemento, no->cor ? 'V' : 'P');
    }
}

// -- Métodos Públicos
void bicolor_inserir(Bicolor* arvore, char* x)
{
    if (arvore == NULL) {
        free(x);
        nullErr("<Tree>Bicolor");
    }
    else if (x == NULL || !strcmp(x,"")) {
        free(x);
    }
    else { inserir(arvore,NULL,arvore->raiz,x); }
}

void bicolor_remover(Bicolor* arvore, char* x)
{
    if (arvore == NULL) { nullErr("<Tree>Bicolor"); }
    else if (x != NULL && strcmp(x,"")) {
        remover(arvore,arvore->raiz,x);
    }
}

int bicolor_pesquisar(Bicolor* arvore, char* x)
{
    int resp = 0;
    if (arvore == NULL) { nullErr("<Tree>Bicolor"); }
    else if (x != NULL && strcmp(x,"")) {
        resp = pesquisar(arvore->raiz,x);
    }
    return resp;
}

void bicolor_imprimir(Bicolor* arvore)
{
    if (arvore == NULL) { nullErr("<Tree>Bicolor"); }
    else {
        int op;
        printf("Caminhamentos\n");
        printf("1. Em Ordem\n2. Pré Ordem\n3. Pós Ordem\n");
        printf("0. Retornar\nEscolha: ");
        scanf("%d", &op);
        printf("\n");

        switch (op) {
            case 0: { break; }
            case 1: { emOrdem(arvore->raiz); break; }
            case 2: { preOrdem(arvore->raiz); break; }
            case 3: { posOrdem(arvore->raiz); break; }
            default: { printf("Opção inválida\n"); }
        }
        printf("\n");
    }
}
