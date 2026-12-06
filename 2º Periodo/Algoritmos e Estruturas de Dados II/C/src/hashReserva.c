#include "../include/bibc.h"

Reserva* hash_reserva_inicializar(int m, int r)
{
    Reserva* nova = NULL;
    if (m < 2 && r < 2) { printf("Invalid Arguments\n"); }
    else {
        nova = (Reserva*)malloc(sizeof(Reserva));
        if (nova == NULL) { mallocErr("<Reserva*> Hash Reserva"); }
        else {
            nova->quantidade = 0;
            nova->principal = m;
            nova->reserva = r;
            nova->tabela = (char**)malloc((m + r) * sizeof(char*));
            if (nova->tabela == NULL) {
                mallocErr("<char**> tabela hash");
                free(nova);
                nova = NULL;
            } else {
                for (int i = 0; i < (m + r); i++) { nova->tabela[i] = NULL; }
            }
        }
    }
    return nova;
}

void hash_reserva_free(Reserva** t)
{
    if (*t != NULL) {
        for (int i = 0; i < ((*t)->principal + (*t)->reserva); i++) {
            if ((*t)->tabela[i] != NULL) { free((*t)->tabela[i]); }
        }
        free((*t)->tabela);
        free(*t);
        *t = NULL;
    }
}

static int validar_tabela(Reserva* t)
{
    int resp;
    if (t == NULL) { resp = 0; }
    else if (t->tabela == NULL) { resp = 0; }
    else { resp = 1; }
    return resp;
}

static int validar(Reserva* t, char* s)
{
    int r;
    if (!validar_tabela(t)) { r = 0; }
    else if (s == NULL || !strcmp(s,"")) { r = 0; }
    else { r = 1; }
    return r;
}

static int hash (char* s, int tam)
{
    int soma = 0;
    int hash;

    if (s == NULL || !strcmp(s,"")) { 
        printf("Invalid Argument");
        hash = -1;
    } else {
        for (int i = 0; i < (int)strlen(s); i++) { soma += s[i]; }
        hash = soma % tam;
    }
    return hash;
}

static int isFull (Reserva* t)
{
    int resp;
    if (t->quantidade == (t->principal + t->reserva)) { resp = 1; }
    else { resp = 0; }
    return resp;
}

static int isFree (char** tabela, int i) { return tabela[i] == NULL ? 1 : 0; }

void reserva_inserir (Reserva* t, char* s)
{
    if (validar(t,s) && !isFull(t)) {
        int pos = hash(s,t->principal);
        if (pos != -1) {
            if (isFree(t->tabela,pos)) { t->tabela[pos] = s; }
            else {
                int inseriu = 0;
                for (int i = 0; i < t->reserva && !inseriu; i++) {
                    pos = i + t->principal;
                    if (isFree(t->tabela,pos)) { t->tabela[pos] = s; inseriu = 1; }
                }
                if (!inseriu) { printf("Colisão não solucionada: Reserva Cheia\n"); }
            }
        }
    } else { printf("Invalid Argument\n"); }
}

int reserva_pesquisar (Reserva* t, char* s)
{
    int resp = -1;
    if (validar(t,s)) {
        int pos = hash(s,t->principal);
        if (pos != -1) {
            if (!strcmp(t->tabela[pos],s)) { resp = pos; }
            else {
                for (int i = 0; i < t->reserva && resp == -1; i++) {
                    pos = i + t->principal;
                    if (!strcmp(t->tabela[pos],s)) { resp = pos; }
                }
            }
        }
    }
    return resp;
}

int reserva_remover (Reserva* t, char* s)
{
    int pos = reserva_pesquisar(t,s);
    if (pos != -1) {
        free(t->tabela[pos]);
        t->tabela[pos] = NULL;
    }
    return pos;
}

void reserva_imprimir (Reserva* t)
{
    if (validar_tabela(t)) {
        printf("====== Tabela Hash: Reserva ======\n");
        for (int i = 0; i < (t->principal + t->reserva); i++) {
            printf("| %02dº\t %-11s %11s |\n", i+1, (t->tabela[i] == NULL ? " ----- " : t->tabela[i]), (i < t->principal ? "PRINCIPAL" : "RESERVA"));
        }
    }
}
