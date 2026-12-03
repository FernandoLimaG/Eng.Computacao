#include "../include/bibc.h"

FilaEstatica* fila_estatica_inicializar (int cap)
{
    FilaEstatica* p = NULL;
    if (cap < 2) { printf("Capacidade inválida\n"); }
    else {
        p = (FilaEstatica*)malloc(sizeof(FilaEstatica));
        if (p == NULL) { mallocErr("<FilaEstatica*>Fila Estática"); }
        else {
            p->n = 0;
            p->cap = cap;
            p->fila = (char**)malloc(cap * sizeof(char*));
            if (p->fila == NULL) {
                mallocErr("<char**>Fila Estática");
                free(p);
            }
        }
    }
    return p;
}

void fila_estatica_free (FilaEstatica** p)
{
    if (p == NULL) { nullErr("<struct>Fila Estática"); }
    else {
        for (int i = 0; i < (*p)->n; i++) { free((*p)->fila[i]); }
        free((*p)->fila);
        free(*p);
        p = NULL;
    }
}

void fila_estatica_inserir (FilaEstatica* p, char* s)
{
    if (p == NULL) { nullErr("<struct>Fila Estatica"); }
    else if (p->fila == NULL) { nullErr("<char**>Fila Estática"); }
    else if (p->n < p->cap) { p->fila[(p->n)++] = s; }
    else { overflow("Fila Estática"); }
}

char* fila_estatica_remover (FilaEstatica* p)
{
    char* out = NULL;
    if (p == NULL) { nullErr("<struct>Fila Estatica"); }
    else if (p->fila == NULL) { nullErr("<char**>Fila Estática"); }
    else if (p->n > 0) {
        out = p->fila[0];
        --(p->n);
        for (int i = 0; i < p->n; i++) { p->fila[i] = p->fila[i+1]; }
    } else { underflow("Fila Estática"); }
    return out;
}

int fila_estatica_pesquisar (FilaEstatica* p, char* s)
{
    int resp = 0;
    if (p == NULL) { nullErr("<struct>Fila Estatica"); }
    else if (p->fila == NULL) { nullErr("<char**>Fila Estática"); }
    else {
        for (int i = 0; i < p->n && !resp; i++) {
            if (!strcmp(s,p->fila[i])) { resp = 1; }
        }
    }
    return resp;
}

void fila_estatica_imprimir (FilaEstatica* p)
{
    if (p == NULL) { nullErr("<struct>Fila Estatica"); }
    else if (p->fila == NULL) { nullErr("<char**>Fila Estática"); }
    else {
        printf("===== Fila Estática =====\n");
        printf("[");
        for (int i = 0; i < p->n; i++) { printf("%s%s",p->fila[i],(i < p->n - 1 ? ", " : "")); }
        printf("]\n");
    }
}
