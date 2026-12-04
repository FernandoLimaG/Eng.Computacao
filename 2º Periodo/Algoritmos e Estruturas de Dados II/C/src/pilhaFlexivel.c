#include "../include/bibc.h"

PilhaFlexivel* pilha_flexivel_inicializar ()
{
    PilhaFlexivel* pilha = (PilhaFlexivel*)malloc(sizeof(PilhaFlexivel));
    if(pilha == NULL) { mallocErr("<Linked-Stack>Pilha Flexível"); }
    else {
        pilha->primeiro = nova_celula(NULL);
        if (pilha->primeiro == NULL) {
            free(pilha);
        } else { pilha->ultimo = pilha->primeiro; }
    }
    return pilha;
}

void pilha_flexivel_free(PilhaFlexivel** p)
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

static int validar_estrutura (PilhaFlexivel* p)
{
    int resp;
    if(p == NULL) {
        nullErr("<Linked-Stack>Pilha Flexível");
        resp = 0;
    } else if (p->primeiro == NULL) {
        nullErr("<char**>Pilha Flexível");
        resp = 0;
    } else { resp = 1; }
    return resp;
}

static int isEmpty (PilhaFlexivel* p)
{
    int resp = 0;
    if (p->ultimo == p->primeiro) { resp = 1; }
    return resp;
}

void pilha_flexivel_inserir (PilhaFlexivel* p, char* s)
{
    if (validar_estrutura(p) && s != NULL) {
        p->ultimo->prox = nova_celula(s);
        p->ultimo = p->ultimo->prox;
        if (p->ultimo == NULL) { printf("Falha para criar nova célula\n"); }
    }
}

char* pilha_flexivel_remover (PilhaFlexivel* p)
{
    char* out = NULL;
    if (validar_estrutura(p)) {
        if (isEmpty(p)) { underflow("<Linked-Stack>Pilha Flexível"); }
        else {
            out = p->ultimo->elemento;
            Celula* tmp;
            for (tmp = p->primeiro; tmp != NULL && tmp->prox != p->ultimo; tmp = tmp->prox);
            free(p->ultimo);
            p->ultimo = tmp;
            tmp->prox = NULL;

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

int pilha_flexivel_pesquisar (PilhaFlexivel* p, char* s)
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
        imprimir_rec(i->prox);
        printf("%s ", i->elemento);
    }
}

void pilha_flexivel_imprimir (PilhaFlexivel* p)
{
    if (validar_estrutura(p)) {
        printf("===== Pilha Flexível =====\n");
        printf("[ ");
        imprimir_rec (p->primeiro->prox);
        printf("]\n");
    }
}
