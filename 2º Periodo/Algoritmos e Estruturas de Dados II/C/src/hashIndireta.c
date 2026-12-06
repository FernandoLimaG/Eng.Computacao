#include "../include/bibc.h"

Indireta* tabela_indireta_inicializar(int m)
{
    Indireta* nova = (Indireta*)malloc(sizeof(Indireta));
    if (nova != NULL) {
        nova->tam = m;
        nova->tabela = (ListaFlexivel**)malloc(m * sizeof(ListaFlexivel*));
        if (nova->tabela == NULL) {
            mallocErr("<ListaFlexivel*>Tabela Hash Indireta");
            free(nova);
            nova = NULL;
        } else {
            for (int i = 0; i < nova->tam; i++) { nova->tabela[i] = NULL; }
        }
    }
    return nova;
}

void tabela_indireta_free(Indireta** t)
{
    if (*t != NULL) {
        if ((*t)->tabela != NULL) {
            for (int i = 0; i < (*t)->tam; i++) {
                if ((*t)->tabela[i] != NULL) { 
                    lista_flexivel_free(&(*t)->tabela[i]);
                }
            }
            free((*t)->tabela);
        }
        free(*t);
        *t = NULL;
    }
}

static int validar_tabela (Indireta* t)
{
    int resp = 1;
    if (t == NULL) { resp = 0; }
    else if (t->tabela == NULL) { resp = 0; }
    return resp;
}

static int validar (Indireta* t, char* s)
{
    int resp = 1;
    if (!validar_tabela(t) || s == NULL || !strcmp(s,"")) { resp = 0; }
    return resp;
}

static int hash (char* s, int tam)
{
    int soma = 0;
    for (int i = 0; i < (int)strlen(s); i++) { soma += s[i]; }
    return soma % tam;
}

void indireta_inserir (Indireta* t, char* s)
{
    // -- Inserção na lista: Ao final (PUSH(x))
    if (validar(t,s)) {
        int pos = hash(s,t->tam);
        if (t->tabela[pos] == NULL) { 
            t->tabela[pos] = lista_flexivel_inicializar();
            if (t->tabela[pos] != NULL) { lista_flexivel_inserir_fim(t->tabela[pos],s); }
        } else { lista_flexivel_inserir_fim(t->tabela[pos],s); }
    }
}

int indireta_remover (Indireta* t, char* s)
{
    int resp = 0;
    if (validar(t,s)) {
        int pos = hash(s,t->tam);
        // -- Lista Existe:
        if (t->tabela[pos] != NULL) {
            for (Celula* tmp = t->tabela[pos]->primeiro; tmp != NULL && !resp; tmp = tmp->prox) {
                // -- Encontrou elemento na lista:
                if (!strcmp(tmp->prox->elemento,s)) {
                    resp = 1;
                    // -- Desconectar ponteiro da célula
                    Celula* remover = tmp->prox;
                    tmp->prox = remover->prox;
                    remover->prox = NULL;

                    // -- Liberar memória:
                    //  1. String elemento
                    //  2. Célula
                    free(remover->elemento);
                    free(remover);
                }
            }
        }
    }
    return resp;
}

int indireta_pesquisar (Indireta* t, char* s)
{
    int resp = 0;
    if (validar(t,s)) {
        int pos = hash(s,t->tam);
        if (t->tabela[pos] != NULL) { resp = lista_flexivel_pesquisar(t->tabela[pos],s); }
    }
    return resp;
}

static void imprimir_lista (Celula* i)
{
    if (i != NULL) {
        printf("%s%s", i->elemento, (i->prox != NULL ? ", " : "]\n"));
        imprimir_lista (i->prox);
    }
}

void indireta_imprimir (Indireta* t)
{
    if (validar_tabela(t)) {
        printf("===== Tabela Hash Indireta c/ Lista Simples =====\n");
        for (int i = 0; i < t->tam; i++) {
            printf("%02dª Lista: ", i+1);
            if (t->tabela[i] == NULL ||
                t->tabela[i]->primeiro == NULL ||
                t->tabela[i]->primeiro->prox == NULL) {
                printf("-----\n");
            } else {
                printf("[");
                imprimir_lista(t->tabela[i]->primeiro->prox);
            }
        }
    }
}
