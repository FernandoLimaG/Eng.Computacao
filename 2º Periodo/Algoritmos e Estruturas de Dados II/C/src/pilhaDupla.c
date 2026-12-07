#include "../include/bibc.h"

// -- Constructor & Destructor
PilhaDupla* pilha_dupla_inicializar ()
{
    PilhaDupla* nova = (PilhaDupla*)malloc(sizeof(PilhaDupla));
    if (nova == NULL) { mallocErr("<PilhaDupla*> Pilha Dupla: Inicializar"); }
    else {
        nova->primeiro = nova_celula_dupla(NULL);
        if (nova->primeiro == NULL) {
            mallocErr("<CelulaDupla*> Célula Dupla: Qeue Head");
            free(nova);
            nova = NULL;
        } else { nova->ultimo = nova->primeiro; }
    }
    return nova;
}

void pilha_dupla_free (PilhaDupla** f)
{
    if (*f != NULL) {
        while ((*f)->primeiro != NULL) {
            CelulaDupla* tmp = (*f)->primeiro;
            (*f)->primeiro = (*f)->primeiro->prox;
            free(tmp);
        }
        free(*f);
    }
}

// -- Métodos Privados
static int validar_estrutura (PilhaDupla* f)
{
    int resp;
    if (f == NULL) { resp = 0; }
    else if (f->primeiro == NULL) { resp = 0; }
    else { resp = 1; }
    return resp;
}

static int validar (PilhaDupla* f, char* s)
{
    int resp = 1;
    if (!validar_estrutura (f)) { resp = 0; }
    else if (s == NULL || !strcmp(s,"")) { resp = 0; }
    return resp;
}

static int isEmpty (PilhaDupla* f)
{
    // -1: FLAG DE ERRO
    int resp = 0;
    if (!validar_estrutura (f)) { resp = -1; }
    else {
        if (f->primeiro == f->ultimo || f->primeiro->prox == NULL) { resp = 1; }
    }
    return resp;
}

static int pesquisar (CelulaDupla* i, char* s)
{
    int resp;
    if (i == NULL) { resp = 0; }
    else if (!strcmp(i->elemento,s)) { resp = 1; }
    else { resp = pesquisar (i->prox,s); }
    return resp;
}

static void imprimir (CelulaDupla* i)
{
    if (i->ant != NULL) {
        printf("%s%s", i->elemento, (i->ant->ant == NULL ? "]\n" : ", "));
        imprimir (i->ant);
    }
}

// -- Métodos Públicos
void pilha_dupla_inserir (PilhaDupla* f, char* s)
{
    if (validar(f,s)) {
        CelulaDupla* tmp = nova_celula_dupla(s);

        if (tmp != NULL) {
            tmp->ant = f->ultimo;
            f->ultimo->prox = tmp;
            f->ultimo = tmp;
        }
    }
}

char* pilha_dupla_remover (PilhaDupla* f)
{
    char* out = NULL;
    if (validar_estrutura(f)) {
        if (isEmpty(f)) { underflow("<PilhaDupla*> Pilha Dupla"); }
        else {
            CelulaDupla* tmp = f->ultimo;
            out = tmp->elemento;
            f->ultimo = tmp->ant;
            f->ultimo->ant = tmp->ant->ant;
            f->ultimo->prox = NULL;
            free(tmp);
        }
    }
    return out;
}

int pilha_dupla_pesquisar (PilhaDupla* f, char* s)
{
    int resp = 0;
    if (validar(f,s)) { resp = pesquisar(f->primeiro->prox,s); }
    return resp;
}

void pilha_dupla_imprimir (PilhaDupla* f)
{
    if (validar_estrutura (f)) {
        printf("===== PILHA: Duplamente Encadeada =====\n");
        printf("Pilha: [");
        if(!isEmpty(f)) { imprimir(f->ultimo); }
        else { printf("]\n"); }
    }
}
