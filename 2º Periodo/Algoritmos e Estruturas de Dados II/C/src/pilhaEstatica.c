#include "../include/bibc.h"

PilhaEstatica* pilha_estatica_inicializar (int cap)
{
    PilhaEstatica* p = NULL;
    if (cap < 2) { printf("Capacidade inválida\n"); }
    else {
        p = (PilhaEstatica*)malloc(sizeof(PilhaEstatica));
        if (p == NULL) { mallocErr("<PilhaEstatica*>Pilha Estática"); }
        else {
            p->n = 0;
            p->cap = cap;
            p->pilha = (char**)malloc(cap * sizeof(char*));
            if (p->pilha == NULL) {
                mallocErr("<char**>Pilha Estática");
                free(p);
            }
        }
    }
    return p;
}

void pilha_estatica_free (PilhaEstatica** p)
{
    if (p == NULL) { nullErr("<struct>Pilha Estática"); }
    else {
        for (int i = 0; i < (*p)->n; i++) { free((*p)->pilha[i]); }
        free((*p)->pilha);
        free(*p);
        p = NULL;
    }
}

void pilha_estatica_inserir (PilhaEstatica* p, char* s)
{
    if (p == NULL) { nullErr("<struct>Pilha Estatica"); }
    else if (p->pilha == NULL) { nullErr("<char**>Pilha Estática"); }
    else if (p->n < p->cap) { p->pilha[(p->n)++] = s; }
    else { overflow("Pilha Estática"); }
}

char* pilha_estatica_remover (PilhaEstatica* p)
{
    char* out = NULL;
    if (p == NULL) { nullErr("<struct>Pilha Estatica"); }
    else if (p->pilha == NULL) { nullErr("<char**>Pilha Estática"); }
    else if (p->n > 0) { out = p->pilha[--(p->n)]; }
    else { underflow("Pilha Estática"); }
    return out;
}

int pilha_estatica_pesquisar (PilhaEstatica* p, char* s)
{
    int resp = 0;
    if (p == NULL) { nullErr("<struct>Pilha Estatica"); }
    else if (p->pilha == NULL) { nullErr("<char**>Pilha Estática"); }
    else {
        for (int i = 0; i < p->n && !resp; i++) {
            if (!strcmp(s,p->pilha[i])) { resp = 1; }
        }
    }
    return resp;
}

void pilha_estatica_imprimir (PilhaEstatica* p)
{
    if (p == NULL) { nullErr("<struct>Pilha Estatica"); }
    else if (p->pilha == NULL) { nullErr("<char**>Pilha Estática"); }
    else {
        printf("===== Pilha Estática =====\n");
        printf("[");
        for (int i = 0; i < p->n; i++) { printf("%s%s",p->pilha[i],(i < p->n - 1 ? ", " : "")); }
        printf("]\n");
    }
}
