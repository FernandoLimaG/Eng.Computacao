#include "../include/bibc.h"

// -- Constructor & Destructor
ListaDupla* lista_dupla_inicializar ()
{
    ListaDupla* nova = (ListaDupla*)malloc(sizeof(ListaDupla));
    if (nova == NULL) { mallocErr("<ListaDupla*> Lista Dupla: Inicializar"); }
    else {
        nova->primeiro = nova_celula_dupla(NULL);
        if (nova->primeiro == NULL) {
            mallocErr("<CelulaDupla*> Célula Dupla: List Head");
            free(nova);
            nova = NULL;
        } else {
            nova->primeiro->ant = NULL;
            nova->primeiro->prox = NULL;
            nova->ultimo = nova->primeiro;
        }
    }
    return nova;
}

void lista_dupla_free (ListaDupla** f)
{
    if (f != NULL && *f != NULL) {
        while ((*f)->primeiro != NULL) {
            CelulaDupla* tmp = (*f)->primeiro;
            (*f)->primeiro = (*f)->primeiro->prox;
            free(tmp);
        }
        free(*f);
        *f = NULL;
    }
}

// -- Métodos Privados
static int validar_estrutura (ListaDupla* f)
{
    int resp;
    if (f == NULL) { resp = 0; }
    else if (f->primeiro == NULL || f->ultimo == NULL) { resp = 0; }
    else { resp = 1; }
    return resp;
}

static int validar (ListaDupla* f, char* s)
{
    int resp = 1;
    if (!validar_estrutura(f)) { resp = 0; }
    else if (s == NULL || !strcmp(s,"")) { resp = 0; }
    return resp;
}

static int isEmpty (ListaDupla* f)
{
    // -1: FLAG DE ERRO
    int resp = 0;
    if (!validar_estrutura(f)) { resp = -1; }
    else {
        if (f->primeiro == f->ultimo || f->primeiro->prox == NULL) { resp = 1; }
    }
    return resp;
}

static int tamanho (ListaDupla* f)
{
    int resp = 0;
    for (CelulaDupla* i = f->primeiro->prox; i != NULL; i = i->prox) {
        resp++;
    }
    return resp;
}

static int pesquisar (CelulaDupla* i, char* s)
{
    int resp;
    if (i == NULL) { resp = 0; }
    else if (!strcmp(i->elemento,s)) { resp = 1; }
    else { resp = pesquisar(i->prox,s); }
    return resp;
}

static void imprimir (CelulaDupla* i)
{
    if (i != NULL) {
        printf("%s%s", i->elemento, (i->prox == NULL ? "]\n" : ", "));
        imprimir(i->prox);
    }
}

// -- Métodos Públicos
void lista_dupla_inserir_inicio (ListaDupla* f, char* s)
{
    if (validar(f,s)) {
        CelulaDupla* tmp = nova_celula_dupla(s);

        if (tmp != NULL) {
            tmp->ant = f->primeiro;
            tmp->prox = f->primeiro->prox;
            if (isEmpty(f)) { f->ultimo = tmp; }
            else { tmp->prox->ant = tmp; }
            f->primeiro->prox = tmp;
        }
    }
}

void lista_dupla_inserir_fim (ListaDupla* f, char* s)
{
    if (validar(f,s)) {
        CelulaDupla* tmp = nova_celula_dupla(s);
        if (tmp != NULL) {
            tmp->ant = f->ultimo;
            tmp->prox = NULL;
            f->ultimo->prox = tmp;
            f->ultimo = tmp;
        }
    }
}

void lista_dupla_inserir_pos (ListaDupla* f, char* s, int pos)
{
    if (validar(f,s)) {
        int n = tamanho(f);

        if (pos < 0 || pos > n) { printf("Posição inválida!\n"); }
        else if (pos == 0) { lista_dupla_inserir_inicio(f,s); }
        else if (pos == n) { lista_dupla_inserir_fim(f,s); }
        else {
            CelulaDupla* i = f->primeiro->prox;
            for (int j = 0; j < pos; j++) {
                i = i->prox;
            }

            CelulaDupla* tmp = nova_celula_dupla(s);
            if (tmp != NULL) {
                tmp->ant = i->ant;
                tmp->prox = i;
                i->ant->prox = tmp;
                i->ant = tmp;
            }
        }
    }
}

char* lista_dupla_remover_inicio (ListaDupla* f)
{
    char* out = NULL;
    if (validar_estrutura(f)) {
        if (isEmpty(f)) { underflow("<ListaDupla*> Lista Dupla"); }
        else {
            CelulaDupla* tmp = f->primeiro->prox;
            out = tmp->elemento;
            f->primeiro->prox = tmp->prox;
            if (tmp->prox != NULL) { tmp->prox->ant = f->primeiro; }
            else { f->ultimo = f->primeiro; }

            free(tmp);
        }
    }
    return out;
}

char* lista_dupla_remover_fim (ListaDupla* f)
{
    char* out = NULL;
    if (validar_estrutura(f)) {
        if (isEmpty(f)) { underflow("<ListaDupla*> Lista Dupla"); }
        else {
            CelulaDupla* tmp = f->ultimo;
            out = tmp->elemento;
            f->ultimo = tmp->ant;
            f->ultimo->prox = NULL;
            free(tmp);
        }
    }
    return out;
}

char* lista_dupla_remover_pos (ListaDupla* f, int pos)
{
    char* out = NULL;
    if (validar_estrutura(f)) {
        if (isEmpty(f)) { underflow("<ListaDupla*> Lista Dupla"); }
        else {
            int n = tamanho(f);

            if (pos < 0 || pos >= n) { printf("Posição inválida!\n"); }
            else if (pos == 0) { out = lista_dupla_remover_inicio(f); }
            else if (pos == n-1) { out = lista_dupla_remover_fim(f); }
            else {
                CelulaDupla* tmp = f->primeiro->prox;

                for (int j = 0; j < pos; j++) {
                    tmp = tmp->prox;
                }

                out = tmp->elemento;
                tmp->ant->prox = tmp->prox;
                tmp->prox->ant = tmp->ant;
                free(tmp);
            }
        }
    }
    return out;
}

int lista_dupla_pesquisar (ListaDupla* f, char* s)
{
    int resp = 0;
    if (validar(f,s)) { resp = pesquisar(f->primeiro->prox,s); }
    return resp;
}

void lista_dupla_imprimir (ListaDupla* f)
{
    if (validar_estrutura(f)) {
        printf("===== LISTA: Duplamente Encadeada =====\n");
        printf("Lista: [");
        if (!isEmpty(f)) { imprimir(f->primeiro->prox); }
        else { printf("]\n"); }
    }
}
