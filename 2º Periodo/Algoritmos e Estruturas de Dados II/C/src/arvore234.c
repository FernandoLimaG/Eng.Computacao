#include "../include/bibc.h"

// -- Constructor & Destructor
Arvore234* arvore234_inicializar()
{
    Arvore234* nova = (Arvore234*)malloc(sizeof(Arvore234));
    if (nova == NULL) { mallocErr("<Tree>234"); }
    else { nova->raiz = NULL; }
    return nova;
}

static void liberar(No234* no)
{
    if (no != NULL) {
        for (int i = 0; i <= no->n; i++) {
            liberar(no->filhos[i]);
        }

        for (int i = 0; i < no->n; i++) {
            free(no->elementos[i]);
        }

        free(no);
    }
}

void arvore234_free(Arvore234** arvore)
{
    if (arvore == NULL || *arvore == NULL) {
        nullErr("<Tree>234");
    } else {
        liberar((*arvore)->raiz);
        free(*arvore);
        *arvore = NULL;
    }
}

// -- Métodos Privados
static No234* novo_no()
{
    No234* novo = (No234*)malloc(sizeof(No234));

    if (novo != NULL) {
        novo->n = 0;

        for (int i = 0; i < 3; i++) {
            novo->elementos[i] = NULL;
        }

        for (int i = 0; i < 4; i++) {
            novo->filhos[i] = NULL;
        }
    } else { mallocErr("<No234*>"); }

    return novo;
}

static int isFolha(No234* no)
{
    return (no != NULL && no->filhos[0] == NULL);
}

static int isCheio(No234* no)
{
    return (no != NULL && no->n == 3);
}

static int posicao(No234* no, char* x)
{
    int i = 0;

    while (i < no->n && strcmp(x,no->elementos[i]) > 0) {
        i++;
    }

    return i;
}

static int pesquisar(No234* no, char* x)
{
    int resp = 0;

    if (no != NULL) {
        int i = posicao(no,x);

        if (i < no->n && !strcmp(no->elementos[i],x)) {
            resp = 1;
        }
        else { resp = pesquisar(no->filhos[i],x); }
    }

    return resp;
}

// -- Fragmentação (Split)
static int fragmentar(No234* pai, int pos)
{
    int resp = 0;
    No234* no = pai->filhos[pos];
    No234* dir = novo_no();

    if (dir != NULL) {
        char* promovido = no->elementos[1];

        dir->elementos[0] = no->elementos[2];
        dir->n = 1;

        dir->filhos[0] = no->filhos[2];
        dir->filhos[1] = no->filhos[3];

        no->elementos[1] = NULL;
        no->elementos[2] = NULL;

        no->filhos[2] = NULL;
        no->filhos[3] = NULL;

        no->n = 1;

        for (int i = pai->n; i > pos; i--) {
            pai->filhos[i+1] = pai->filhos[i];
        }

        pai->filhos[pos+1] = dir;

        for (int i = pai->n-1; i >= pos; i--) {
            pai->elementos[i+1] = pai->elementos[i];
        }

        pai->elementos[pos] = promovido;
        pai->n++;

        resp = 1;
    }

    return resp;
}

// -- Inserção
static void inserir(No234* no, char* x)
{
    int i = posicao(no,x);

    if (isFolha(no)) {
        for (int j = no->n; j > i; j--) {
            no->elementos[j] = no->elementos[j-1];
        }

        no->elementos[i] = x;
        no->n++;
    }
    else {
        if (isCheio(no->filhos[i])) {
            if (fragmentar(no,i)) {
                if (strcmp(x,no->elementos[i]) > 0) { i++; }

                inserir(no->filhos[i],x);
            } else { free(x); }
        }
        else { inserir(no->filhos[i],x); }
    }
}

// -- Métodos Auxiliares de Remoção
static char* antecessor(No234* no)
{
    while (!isFolha(no)) {
        no = no->filhos[no->n];
    }

    return no->elementos[no->n-1];
}

static char* sucessor(No234* no)
{
    while (!isFolha(no)) {
        no = no->filhos[0];
    }

    return no->elementos[0];
}

// -- Redistribuição (Borrow)
static void redistribuirEsq(No234* pai, int pos)
{
    No234* no = pai->filhos[pos];
    No234* esq = pai->filhos[pos-1];

    for (int i = no->n; i > 0; i--) {
        no->elementos[i] = no->elementos[i-1];
    }

    for (int i = no->n+1; i > 0; i--) {
        no->filhos[i] = no->filhos[i-1];
    }

    no->elementos[0] = pai->elementos[pos-1];
    no->filhos[0] = esq->filhos[esq->n];

    pai->elementos[pos-1] = esq->elementos[esq->n-1];

    esq->elementos[esq->n-1] = NULL;
    esq->filhos[esq->n] = NULL;

    esq->n--;
    no->n++;
}

static void redistribuirDir(No234* pai, int pos)
{
    No234* no = pai->filhos[pos];
    No234* dir = pai->filhos[pos+1];

    no->elementos[no->n] = pai->elementos[pos];
    no->filhos[no->n+1] = dir->filhos[0];

    pai->elementos[pos] = dir->elementos[0];

    for (int i = 0; i < dir->n-1; i++) {
        dir->elementos[i] = dir->elementos[i+1];
    }

    for (int i = 0; i < dir->n; i++) {
        dir->filhos[i] = dir->filhos[i+1];
    }

    dir->elementos[dir->n-1] = NULL;
    dir->filhos[dir->n] = NULL;

    dir->n--;
    no->n++;
}

// -- Fusão (Merge)
static void fundir(No234* pai, int pos)
{
    No234* esq = pai->filhos[pos];
    No234* dir = pai->filhos[pos+1];

    int n = esq->n;

    esq->elementos[n] = pai->elementos[pos];

    for (int i = 0; i < dir->n; i++) {
        esq->elementos[n+1+i] = dir->elementos[i];
    }

    for (int i = 0; i <= dir->n; i++) {
        esq->filhos[n+1+i] = dir->filhos[i];
    }

    esq->n += dir->n+1;

    for (int i = pos; i < pai->n-1; i++) {
        pai->elementos[i] = pai->elementos[i+1];
    }

    for (int i = pos+1; i < pai->n; i++) {
        pai->filhos[i] = pai->filhos[i+1];
    }

    pai->elementos[pai->n-1] = NULL;
    pai->filhos[pai->n] = NULL;

    pai->n--;

    free(dir);
}

// -- Balanceamento de Remoção
static int balancear(No234* no, int pos)
{
    if (pos > 0 && no->filhos[pos-1]->n > 1) {
        redistribuirEsq(no,pos);
    }
    else if (pos < no->n && no->filhos[pos+1]->n > 1) {
        redistribuirDir(no,pos);
    }
    else {
        if (pos < no->n) { fundir(no,pos); }
        else {
            fundir(no,pos-1);
            pos--;
        }
    }

    return pos;
}

// -- Remoção
static void remover(No234* no, char* x, int liberar_elemento)
{
    if (no != NULL) {
        int i = posicao(no,x);

        if (i < no->n && !strcmp(no->elementos[i],x)) {
            if (isFolha(no)) {

                if (liberar_elemento) {
                    free(no->elementos[i]);
                }

                for (int j = i; j < no->n-1; j++) {
                    no->elementos[j] = no->elementos[j+1];
                }

                no->elementos[no->n-1] = NULL;
                no->n--;
            }
            else if (no->filhos[i]->n > 1) {
                char* antigo = no->elementos[i];
                char* tmp = antecessor(no->filhos[i]);

                no->elementos[i] = tmp;
                remover(no->filhos[i],tmp,0);

                if (liberar_elemento) { free(antigo); }
            }
            else if (no->filhos[i+1]->n > 1) {
                char* antigo = no->elementos[i];
                char* tmp = sucessor(no->filhos[i+1]);

                no->elementos[i] = tmp;
                remover(no->filhos[i+1],tmp,0);

                if (liberar_elemento) { free(antigo); }
            }
            else {
                fundir(no,i);
                remover(no->filhos[i],x,liberar_elemento);
            }
        }
        else if (!isFolha(no)) {
            if (no->filhos[i]->n == 1) {
                i = balancear(no,i);
            }

            remover(no->filhos[i],x,liberar_elemento);
        }
    }
}

// -- Caminhamentos
static void emOrdem(No234* no)
{
    if (no != NULL) {
        for (int i = 0; i < no->n; i++) {
            emOrdem(no->filhos[i]);
            printf("%s ", no->elementos[i]);
        }

        emOrdem(no->filhos[no->n]);
    }
}

static void preOrdem(No234* no)
{
    if (no != NULL) {
        for (int i = 0; i < no->n; i++) {
            printf("%s ", no->elementos[i]);
        }

        for (int i = 0; i <= no->n; i++) {
            preOrdem(no->filhos[i]);
        }
    }
}

static void posOrdem(No234* no)
{
    if (no != NULL) {
        for (int i = 0; i <= no->n; i++) {
            posOrdem(no->filhos[i]);
        }

        for (int i = 0; i < no->n; i++) {
            printf("%s ", no->elementos[i]);
        }
    }
}

// -- Métodos Públicos
void arvore234_inserir(Arvore234* arvore, char* x)
{
    if (arvore == NULL) {
        free(x);
        nullErr("<Tree>234");
    }
    else if (x == NULL || !strcmp(x,"")) {
        free(x);
    }
    else if (pesquisar(arvore->raiz,x)) {
        free(x);
        duplicateErr("<Tree>234");
    }
    else if (arvore->raiz == NULL) {
        arvore->raiz = novo_no();

        if (arvore->raiz != NULL) {
            arvore->raiz->elementos[0] = x;
            arvore->raiz->n = 1;
        } else { free(x); }
    }
    else if (isCheio(arvore->raiz)) {
        No234* nova = novo_no();

        if (nova != NULL) {
            nova->filhos[0] = arvore->raiz;

            if (fragmentar(nova,0)) {
                arvore->raiz = nova;
                inserir(arvore->raiz,x);
            }
            else {
                free(nova);
                free(x);
            }
        } else { free(x); }
    }
    else { inserir(arvore->raiz,x); }
}

void arvore234_remover(Arvore234* arvore, char* x)
{
    if (arvore == NULL) { nullErr("<Tree>234"); }
    else if (x != NULL && strcmp(x,"")) {
        if (!pesquisar(arvore->raiz,x)) {
            printf("Elemento não encontrado!\n");
        }
        else {
            remover(arvore->raiz,x,1);

            if (arvore->raiz->n == 0) {
                No234* tmp = arvore->raiz;

                arvore->raiz = tmp->filhos[0];

                free(tmp);
            }
        }
    }
}

int arvore234_pesquisar(Arvore234* arvore, char* x)
{
    int resp = 0;
    if (arvore == NULL) { nullErr("<Tree>234"); }
    else if (x != NULL && strcmp(x,"")) {
        resp = pesquisar(arvore->raiz,x);
    }
    return resp;
}

void arvore234_imprimir(Arvore234* arvore)
{
    if (arvore == NULL) { nullErr("<Tree>234"); }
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
