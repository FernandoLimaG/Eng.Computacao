#include "../include/bibc.h"

Rehash* hash_rehash_inicializar(int m)
{
    Rehash* nova = NULL;
    if (m < 2) { printf("Invalid Arguments\n"); }
    else {
        nova = (Rehash*)malloc(sizeof(Rehash));
        if (nova == NULL) { mallocErr("<Rehash*> Hash Rehash"); }
        else {
            nova->quantidade = 0;
            nova->tam = m;
            nova->tabela = (char**)malloc(m * sizeof(char*));
            if (nova->tabela == NULL) {
                mallocErr("<char**> tabela hash");
                free(nova);
                nova = NULL;
            } else {
                for (int i = 0; i < m; i++) { nova->tabela[i] = NULL; }
            }
        }
    }
    return nova;
}

void hash_rehash_free(Rehash** t)
{
    if (*t != NULL) {
        for (int i = 0; i < (*t)->tam; i++) {
            if ((*t)->tabela[i] != NULL) { free((*t)->tabela[i]); }
        }
        free((*t)->tabela);
        free(*t);
        *t = NULL;
    }
}

static int validar_tabela(Rehash* t)
{
    int resp;
    if (t == NULL) { resp = 0; }
    else if (t->tabela == NULL) { resp = 0; }
    else { resp = 1; }
    return resp;
}

static int validar(Rehash* t, char* s)
{
    int r;
    if (!validar_tabela(t)) { r = 0; }
    else if (s == NULL || !strcmp(s,"")) { r = 0; }
    else { r = 1; }
    return r;
}

static int soma (char* s)
{
    int resp = 0;
    for (int i = 0; i < (int)strlen(s); i++) { resp += s[i]; }
    return resp;
}

static int hash (char* s, int tam)
{
    int hash;

    if (s == NULL || !strcmp(s,"")) { 
        printf("Invalid Argument");
        hash = -1;
    } else {
        hash = soma(s) % tam;
    }
    return hash;
}

static int rehash (char* s, int tam)
{
    int hash;

    if (s == NULL || !strcmp(s,"")) { 
        printf("Invalid Argument");
        hash = -1;
    } else {
        int total = soma(s);
        hash = ++total % tam;
    }
    return hash;
}

static int isFull (Rehash* t)
{
    int resp;
    if (t->quantidade == t->tam) { resp = 1; }
    else { resp = 0; }
    return resp;
}

static int isFree (char** tabela, int i) { return tabela[i] == NULL ? 1 : 0; }

void rehash_inserir (Rehash* t, char* s)
{
    if (validar(t,s) && !isFull(t)) {
        int pos = hash(s,t->tam);
        if (pos != -1) {
            if (isFree(t->tabela,pos)) { t->tabela[pos] = s; }
            else {
                pos = rehash(s,t->tam);
                if (isFree(t->tabela,pos)) { t->tabela[pos] = s; }
                else { printf("Colisão sem solução por Rehash direto\nElemento não inserido\n"); }
            }
        }
    } else { printf("Invalid Argument\n"); }
}

int rehash_pesquisar (Rehash* t, char* s)
{
    int resp = -1;
    if (validar(t,s)) {
        int pos = hash(s,t->tam);
        if (t->tabela[pos] != NULL && !strcmp(t->tabela[pos],s)) { resp = pos; }
        else {
            pos = rehash(s,t->tam);
            if (t->tabela[pos] != NULL && !strcmp(t->tabela[pos],s)) { resp = pos; }
        }
    }
    return resp;
}

int rehash_remover (Rehash* t, char* s)
{
    int pos = rehash_pesquisar(t,s);
    if (pos != -1) {
        free(t->tabela[pos]);
        t->tabela[pos] = NULL;
    }
    return pos;
}

void rehash_imprimir (Rehash* t)
{
    if (validar_tabela(t)) {
        printf("===== Tabela Hash: Rehash =====\n");
        for (int i = 0; i < t->tam; i++) {
            printf("| %02dº\t %-11s %7s |\n", i+1, (
                        t->tabela[i] == NULL ? " ----- " : t->tabela[i]), 
                        (t->tabela[i] == NULL ? " ----- " : (hash(t->tabela[i],t->tam) == i ? "HASH " : "REHASH ")));
        }
    }
}
