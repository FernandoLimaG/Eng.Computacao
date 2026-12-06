#ifndef HASH_REHASH_H
#define HASH_REHASH_H

// -- Structure Def
typedef struct rehash {
    int quantidade;
    int tam;
    char** tabela;
} Rehash;

// -- Constructor & Destructor
Rehash* hash_rehash_inicializar(int m);
void hash_rehash_free(Rehash** t);

// -- Public Methods
void rehash_inserir (Rehash* t, char* s);
int rehash_remover (Rehash* t, char* s);
int rehash_pesquisar (Rehash* t, char* s);
void rehash_imprimir (Rehash* t);

#endif
