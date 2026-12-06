#ifndef TRIE_H
#define TRIE_H

typedef struct trie Trie;
typedef struct noTrie NoTrie;

struct noTrie {
    int hash;
    char letra;
    int folha;
    NoTrie** filhos;
};

struct trie {
    NoTrie* raiz;
};

// -- Construtor & Destrutor
Trie* trie_inicializar ();
void trie_free (Trie** trie);

// -- Métodos Públicos
void trie_inserir (Trie* t, char* palavra);
int trie_remover (Trie* t, char* palavra);
int trie_pesquisar (Trie* t, char* palavra);
void trie_imprimir (Trie* t);

#endif
