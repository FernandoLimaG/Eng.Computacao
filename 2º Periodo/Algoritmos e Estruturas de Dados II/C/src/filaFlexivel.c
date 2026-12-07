#include "../include/bibc.h"

FilaFlexivel* fila_flexivel_inicializar ()
{
    FilaFlexivel* fila = (FilaFlexivel*)malloc(sizeof(FilaFlexivel));
    if(fila == NULL) { mallocErr("<FilaFlexivel*>Fila Flexível"); }
    else {
        fila->primeiro = nova_celula(NULL);
        if (fila->primeiro == NULL) {
            free(fila);
        } else { fila->ultimo = fila->primeiro; }
    }
    return fila;
}

void fila_flexivel_free(FilaFlexivel** p)
{
    if ((*p) != NULL) {
        while ((*p)->primeiro != NULL) {
            Celula* tmp = (*p)->primeiro;
            (*p)->primeiro = (*p)->primeiro->prox;
            free(tmp);
        }
        free(*p);
        (*p) = NULL;
    }
}

static int validar_estrutura (FilaFlexivel* p)
{
    int resp;
    if(p == NULL) {
        nullErr("<FilaFlexivel*>Fila Flexível");
        resp = 0;
    } else if (p->primeiro == NULL) {
        nullErr("<FilaFlexivel*>Fila Flexível");
        resp = 0;
    } else { resp = 1; }
    return resp;
}

static int isEmpty (FilaFlexivel* p)
{
    int resp = 0;
    if (p->ultimo == p->primeiro || p->primeiro->prox == NULL) { resp = 1; }
    return resp;
}

void fila_flexivel_inserir (FilaFlexivel* p, char* s)
{
    if (validar_estrutura(p) && s != NULL) {
        p->ultimo->prox = nova_celula(s);
        p->ultimo = p->ultimo->prox;
        if (p->ultimo == NULL) { printf("Falha para criar nova célula\n"); }
    }
}

char* fila_flexivel_remover (FilaFlexivel* p)
{
    char* out = NULL;
    if (validar_estrutura(p)) {
        if (isEmpty(p)) { underflow("<FilaFlexivel*>Pilha Flexível"); }
        else {
            Celula* tmp = p->primeiro->prox;
            out = tmp->elemento;
            p->primeiro->prox = tmp->prox;
            tmp->prox = NULL;
            free(tmp);

            if (isEmpty(p)) {
                p->ultimo = p->primeiro;
            }
        }
    }
    return out;
}

static int pesquisar_rec (char* s, Celula* i)
{
    int resp;
    if (i == NULL) { resp = 0; }
    else if (!strcmp(s,i->elemento)) { resp = 1; }
    else { resp = pesquisar_rec(s,i->prox); }
    return resp;
}

int fila_flexivel_pesquisar (FilaFlexivel* p, char* s)
{
    int resp = 0;
    if (validar_estrutura(p) && s != NULL) {
        resp = pesquisar_rec(s, p->primeiro->prox);
    }
    return resp;
}

static void imprimir_rec (Celula* i)
{
    if (i != NULL) {
        printf("%s%s", i->elemento, (i->prox == NULL ? "" : ", "));
        imprimir_rec(i->prox);
    }
}

void fila_flexivel_imprimir (FilaFlexivel* p)
{
    if (validar_estrutura(p)) {
        printf("===== Fila Flexível =====\n");
        printf("[");
        imprimir_rec (p->primeiro->prox);
        printf("]\n");
    }
}
