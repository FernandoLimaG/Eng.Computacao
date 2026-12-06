#include "../include/bibc.h"

ListaEstatica* lista_estatica_inicializar (int cap)
{
    ListaEstatica* p = NULL;
    if (cap < 2) { printf("Capacidade inválida\n"); }
    else {
        p = (ListaEstatica*)malloc(sizeof(ListaEstatica));
        if (p == NULL) { mallocErr("<ListaEstatica*>Lista Estática"); }
        else {
            p->n = 0;
            p->cap = cap;
            p->lista = (char**)malloc(cap * sizeof(char*));
            if (p->lista == NULL) {
                mallocErr("<char**>Lista Estática");
                free(p);
            }
        }
    }
    return p;
}

void lista_estatica_free (ListaEstatica** p)
{
    if (p == NULL) { nullErr("<struct>Lista Estática"); }
    else {
        for (int i = 0; i < (*p)->n; i++) { free((*p)->lista[i]); }
        free((*p)->lista);
        free(*p);
        p = NULL;
    }
}

void lista_estatica_inserir_inicio (ListaEstatica* p, char* s)
{
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else if (p->n < p->cap) {
        for (int i = p->n; i > 0; i--) { p->lista[i] = p->lista[i-1]; }
        p->lista[0] = s;
        (p->n)++;
    }
    else { overflow("Lista Estática"); }
}

void lista_estatica_inserir_fim (ListaEstatica* p, char* s)
{
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else if (p->n < p->cap) { p->lista[(p->n)++] = s; }
    else { overflow("Lista Estática"); }
}

void lista_estatica_inserir_pos (ListaEstatica* p, char* s, int pos)
{
    // Validação
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else if (pos < 0 || pos >= p->cap) { printf("Posição inválida - Índice negativo ou superior a capacidade da estrutura\n"); }
    else if (pos > p->n) { printf("Posição inválida - Fora dos limites da estrutura\n"); }

    // Inserção
    else if (pos == 0) { lista_estatica_inserir_inicio(p,s); }
    else if (pos == p->n) { lista_estatica_inserir_fim(p,s); }
    else if (p->n < p->cap) {
        for(int i = p->n; i > pos; i--) { p->lista[i] = p->lista[i-1]; }
        p->lista[pos] = s;
        (p->n)++;
    }
    else { overflow("Lista Estática"); }
}

char* lista_estatica_remover_inicio (ListaEstatica* p)
{
    char* out = NULL;
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else if (p->n > 0) {
        out = p->lista[0];
        --(p->n);
        for (int i = 0; i < p->n; i++) { p->lista[i] = p->lista[i+1]; }
    } else { underflow("Lista Estática"); }
    return out;
}

char* lista_estatica_remover_fim (ListaEstatica* p)
{
    char* out = NULL;
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else if (p->n > 0) { out = p->lista[--(p->n)]; }
    else { underflow("Lista Estática"); }
    return out;
}

char* lista_estatica_remover_pos (ListaEstatica* p, int pos)
{
    char* out = NULL;

    // Validação
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else if (pos < 0 || pos >= p->cap) { printf("Posição inválida - Índice negativo ou superior a capacidade da estrutura\n"); }
    else if (pos >= p->n) { printf("Posição inválida - Fora dos limites da estrutura\n"); }

    // Remoção
    else if (pos == 0) { out = lista_estatica_remover_inicio(p); }
    else if (pos == p->n - 1) { out = lista_estatica_remover_fim(p); }
    else if (p->n > 0) {
        out = p->lista[pos];
        for(int i = pos; i < p->n; i++) { p->lista[i] = p->lista[i+1]; }
        --(p->n);
    }
    else { underflow("Lista Estática"); }
    return out;
}

int lista_estatica_pesquisar (ListaEstatica* p, char* s)
{
    int resp = 0;
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else {
        for (int i = 0; i < p->n && !resp; i++) {
            if (!strcmp(s,p->lista[i])) { resp = 1; }
        }
    }
    return resp;
}

void lista_estatica_imprimir (ListaEstatica* p)
{
    if (p == NULL) { nullErr("<struct>Lista Estatica"); }
    else if (p->lista == NULL) { nullErr("<char**>Lista Estática"); }
    else {
        printf("===== Lista Estática =====\n");
        printf("[");
        for (int i = 0; i < p->n; i++) { printf("%s%s",p->lista[i],(i < p->n - 1 ? ", " : "")); }
        printf("]\n");
    }
}
