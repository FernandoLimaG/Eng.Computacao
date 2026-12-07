#include "../include/bibc.h"

// -- Constructor & Destructor
FilaDupla* fila_dupla_inicializar ()
{
    FilaDupla* nova = (FilaDupla*)malloc(sizeof(FilaDupla));
    if (nova == NULL) { mallocErr("<FilaDupla*> Fila Dupla: Inicializar"); }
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

void fila_dupla_free (FilaDupla** f)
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
static int validar_estrutura (FilaDupla* f)
{
    int resp;
    if (f == NULL) { resp = 0; }
    else if (f->primeiro == NULL) { resp = 0; }
    else { resp = 1; }
    return resp;
}

static int validar (FilaDupla* f, char* s)
{
    int resp = 1;
    if (!validar_estrutura (f)) { resp = 0; }
    else if (s == NULL || !strcmp(s,"")) { resp = 0; }
    return resp;
}

static int isEmpty (FilaDupla* f)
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
    if (i != NULL) {
        printf("%s%s", i->elemento, (i->prox == NULL ? "]\n" : ", "));
        imprimir (i->prox);
    }
}

// -- Métodos Públicos
void fila_dupla_inserir (FilaDupla* f, char* s)
{
    if (validar(f,s)) {
        f->ultimo->prox = nova_celula_dupla (s);
        f->ultimo->prox->ant = f->ultimo;
        f->ultimo = f->ultimo->prox;
    }
}

char* fila_dupla_remover (FilaDupla* f)
{
    char* out = NULL;
    if (validar_estrutura(f)) {
        if (isEmpty(f)) { underflow("<FilaDupla*> Fila Dupla"); }
        else {
            CelulaDupla* tmp = f->primeiro->prox;
            out = tmp->elemento;
            f->primeiro->prox = tmp->prox;
            if(tmp->prox != NULL) { tmp->prox->ant = f->primeiro; }
            else{ f->ultimo = f->primeiro; }
            free(tmp);
        }
    }
    return out;
}

int fila_dupla_pesquisar (FilaDupla* f, char* s)
{
    int resp = 0;
    if (validar(f,s)) { resp = pesquisar(f->primeiro->prox,s); }
    return resp;
}

void fila_dupla_imprimir (FilaDupla* f)
{
    if (validar_estrutura (f)) {
        printf("===== FILA: Duplamente Encadeada =====\n");
        printf("Fila: [");
        imprimir(f->primeiro->prox);
    }
}
