#include "../include/bibc.h"

// ===== Métodos PRIVADOS: Nó Trie =====
static NoTrie* novo_no (char c)
{
    int hash = 256;
    NoTrie* novo = (NoTrie*)malloc(sizeof(NoTrie));
    if (novo == NULL) { mallocErr("<NoTrie> Novo Nó"); }
    else {
        novo->letra = c;
        novo->folha = 0;
        novo->hash = hash;
        novo->filhos = (NoTrie**)malloc(hash * sizeof(NoTrie*));
        if (novo->filhos == NULL) {
            mallocErr("<NoTrie**> Filhos Trie");
            free(novo);
            novo = NULL;
        } else {
            for (int i = 0; i < hash; i++) { novo->filhos[i] = NULL; }
        }
    }
    return novo;
}

static void free_no(NoTrie* no)
{
    if (no != NULL) {
        for (int i = 0; i < no->hash; i++) { free_no(no->filhos[i]); }
        free(no->filhos);
        free(no);
    }
}

static NoTrie* get_filho (NoTrie* pai, char c)
{
    NoTrie* filho;
    if (pai == NULL) { filho = NULL; }
    else { filho = pai->filhos[(unsigned char) c]; }
    return filho;
}

static void set_filho (NoTrie* pai, NoTrie* filho)
{
    if (pai != NULL && filho != NULL) { pai->filhos[(unsigned char) filho->letra] = filho; }
    else { printf("NULL PARAM - BAD SET\n"); }
}

static int possui_filhos(NoTrie* no)
{
    int resp = 0;
    for (int i = 0; i < no->hash && !resp; i++) {
        if (no->filhos[i] != NULL) { resp = 1; }
    }
    return resp;
}

// ===== Métodos: Árvore Trie =====
// - Construtor & Destrutor
Trie* trie_inicializar ()
{
    Trie* nova = (Trie*)malloc(sizeof(Trie));
    if (nova == NULL) { mallocErr("<Trie> !"); }
    else { 
        nova->raiz = novo_no('\0');
        if (nova->raiz == NULL) {
            nullErr("<NoTrie*> RAIZ TRIE");
            free(nova);
            nova = NULL;
        }
    }
    return nova;
}

void trie_free(Trie** t)
{
    if (t != NULL && (*t) != NULL) {
        free_no((*t)->raiz);
        free(*t);
        (*t) = NULL;
    }
}

// - Métodos PRIVADOS
static int validar_trie (Trie* t)
{
    int resp;
    if (t == NULL) { resp = 0; }
    else if (t->raiz == NULL) { resp = 0; }
    else { resp = 1; }
    return resp;
}

static int validar(Trie* t, char* s)
{
    int resp = 1;
    if (!validar_trie(t)) { resp = 0; }
    else if (s == NULL) { resp = 0; }
    else if (!strcmp(s,"")) { resp = 0; }
    return resp;
}

static void inserir (char* s, int i, NoTrie* no)
{
    char c = s[i];
    int len = strlen(s);
    NoTrie* filho = get_filho(no,c);

    if (filho == NULL) {
        filho = novo_no(c);
        if (filho != NULL) { set_filho(no,filho); }
    }

    if (filho == NULL) { mallocErr("<NóTrie*> Novo Filho: Trie"); }
    else if (i == len - 1) { filho->folha = 1; }
    else if (i < len - 1) { inserir (s,i+1,filho); }
    else { printf("Erro de INSERÇÃO\n"); }
}

static int remover(char* s, int i, NoTrie* no)
{
    int resp = 0;
    char c = s[i];
    int len = strlen(s);
    NoTrie* filho = get_filho(no, c);

    if (filho != NULL) {
        if (i == len - 1) {
            if (filho->folha) {
                filho->folha = 0;
                resp = 1;
            }
        } else if (i < len - 1) {
            resp = remover(s, i+1, filho);
        }

        if (resp && !filho->folha && !possui_filhos(filho)) {
            free_no(filho);
            no->filhos[(unsigned char)c] = NULL;
        }
    }

    return resp;
}

static int pesquisar (char* s, int i, NoTrie* no)
{
    int resp;
    char c = s[i];
    int len = strlen(s);
    NoTrie* filho = get_filho(no,c);

    if (filho == NULL) { resp = 0; }
    else if (i == len - 1) { resp = filho->folha; }
    else if (i < len - 1) { resp = pesquisar(s,i+1,filho); }
    else {
        printf("Erro de PESQUISA\n");
        resp = -1;
    }
    return resp;
}

static void imprimir (char* s, int j, NoTrie* no)
{
    if (no->folha) {
        printf("%s\n",s);
        j = 0;
    }

    for (int i = 0; i < no->hash; i++) {
        NoTrie* filho = get_filho(no,(char) i);
        if (filho != NULL) {
            s[j] = filho->letra;
            s[j+1] = '\0';
            imprimir (s,j+1,filho);
        }
    }
}

// - Métodos PÚBLICOS
void trie_inserir (Trie* t, char* s)
{
    if (!validar(t,s)) { printf("Invalid arguments\n"); }
    else { inserir(s,0,t->raiz); }
}

int trie_remover(Trie* t, char* s)
{
    int resp;

    if (!validar(t, s)) {
        printf("Invalid arguments\n");
        resp = 0;
    } else {
        resp = remover(s, 0, t->raiz);
    }

    return resp;
}

int trie_pesquisar (Trie* t, char* s)
{
    int resp;
    if (!validar(t,s)) {
        printf("Invalid arguments\n");
        resp = 0;
    } else { resp = pesquisar (s,0,t->raiz); }
    return resp;
}

void trie_imprimir (Trie* t)
{
    if (!validar_trie(t)) { printf("NULL Data Structure\n"); }
    else {
        char buffer[300];
        printf("===== Árvore TRIE =====\n");
        imprimir(buffer,0,t->raiz);
    }
}
