#include "../include/bibc.h"

ListaFlexivel* lista_flexivel_inicializar ()
{
    ListaFlexivel* p = (ListaFlexivel*)malloc(sizeof(ListaFlexivel));
    if (p == NULL) { mallocErr("<ListaFlexivel*>Lista Flexível"); }
    else {
        p->primeiro = nova_celula(NULL);
        p->ultimo = p->primeiro;
    }
    return p;
}

void lista_flexivel_free (ListaFlexivel** p)
{
    if (*p == NULL) { nullErr("<struct>Lista Flexível"); }
    else {
        while ((*p)->primeiro != NULL) {
            Celula* tmp = (*p)->primeiro;
            (*p)->primeiro = (*p)->primeiro->prox;
            free(tmp);
        }
        free(*p);
    }
}

static int validar_estrutura (ListaFlexivel* p)
{
    int resp = 1;
    if(p == NULL) {
        nullErr("<Linked-List>Lista Flexível");
        resp = 0;
    } else if (p->primeiro == NULL) {
        nullErr("<Celula*>Lista Flexível");
        resp = 0;
    } 
    return resp;
}

static int isEmpty(ListaFlexivel* p)
{
    int resp = 0;
    if (p->primeiro->prox == NULL || p->ultimo == p->primeiro) { resp = 1; }
    return resp;
}

void lista_flexivel_inserir_inicio (ListaFlexivel* p, char* s)
{
    if (validar_estrutura(p) && s != NULL) {
        Celula* tmp = nova_celula(s);
        if(tmp != NULL) {
            tmp->elemento = s;
            tmp->prox = p->primeiro->prox;
            p->primeiro->prox = tmp;

            if (tmp->prox == NULL) { p->ultimo = tmp; }
        } else { mallocErr("<char**>Lista Flexível"); }
    }
}

void lista_flexivel_inserir_fim (ListaFlexivel* p, char* s)
{
    if (validar_estrutura(p) && s != NULL) {
        p->ultimo->prox = nova_celula(s);
        p->ultimo = p->ultimo->prox;
        if (p->ultimo == NULL) { printf("Falha para criar nova célula\n"); }
    }
}

void lista_flexivel_inserir_pos (ListaFlexivel* p, char* s, int pos)
{
    if (pos < 0) { printf("Posição inválida\n"); }
    else if (s == NULL) { nullErr("<char*>Insert item\n"); }
    else if (!validar_estrutura(p)) { nullErr("<ListaFlexível>Lista Flexível"); }
    else if (pos == 0) { lista_flexivel_inserir_inicio(p,s); }
    else {
        Celula* tmp = p->primeiro;
        for (int j = 0; tmp != NULL && j < pos; j++, tmp = tmp->prox);
        Celula* nova = nova_celula(s);
        if (nova != NULL) {
            nova->prox = tmp->prox;
            tmp->prox = nova;
        }
    }
}

char* lista_flexivel_remover_inicio (ListaFlexivel* p)
{
    char* out = NULL;
    if (validar_estrutura(p)) {
        if (isEmpty(p)) { underflow("<Linked-List>Lista Flexível"); }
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

char* lista_flexivel_remover_fim (ListaFlexivel* p)
{
    
    char* out = NULL;
    if (validar_estrutura(p)) {
        if (isEmpty(p)) { underflow("<Linked-List>Lista Flexível"); }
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

char* lista_flexivel_remover_pos (ListaFlexivel* p, int pos)
{
    char* out = NULL;

    if (pos < 0) { printf("Posição inválida\n"); }
    else if (!validar_estrutura(p)) { nullErr("<ListaFlexível>Lista Flexível"); }
    else if (pos == 0) { lista_flexivel_remover_inicio(p); }
    else {
        Celula* tmp = p->primeiro;
        for (int j = 0; tmp != NULL && j < pos; j++, tmp = tmp->prox);
        Celula* excluir = tmp->prox;
        out = excluir->elemento;
        tmp->prox = excluir->prox;
        excluir->prox = NULL;
        free(excluir);
    }
    return out;
}

static int pesquisar_rec (Celula* i, char* s)
{
    int resp;
    if (i == NULL) { resp = 0; }
    else if (!strcmp(s,i->elemento)) { resp = 1; }
    else { resp = pesquisar_rec(i->prox,s); }
    return resp;
}

int lista_flexivel_pesquisar (ListaFlexivel* p, char* s)
{
    int resp = 0;
    if (validar_estrutura(p)) { resp = pesquisar_rec(p->primeiro->prox, s); }
    return resp;
}

static void imprimir_rec (Celula* i)
{
    if (i != NULL) {
        printf("%s%s", i->elemento, (i->prox == NULL ? "" : ", "));
        imprimir_rec(i->prox);
    }
}

void lista_flexivel_imprimir (ListaFlexivel* p)
{
    if (validar_estrutura(p)) {
        printf("===== Lista Flexível =====\n");
        printf("[");
        imprimir_rec(p->primeiro->prox);
        printf("]\n");
    }
}
