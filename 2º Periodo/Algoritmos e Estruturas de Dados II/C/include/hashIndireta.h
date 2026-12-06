#ifndef HASH_INDIRETA_H
#define HASH_INDIRETA_H

typedef struct indireta {
    int tam;
    ListaFlexivel** tabela;
} Indireta;

Indireta* tabela_indireta_inicializar(int m);
void tabela_indireta_free(Indireta** t);

void indireta_inserir (Indireta* t, char* s);
int indireta_remover (Indireta* t, char* s);
int indireta_pesquisar (Indireta* t, char* s);
void indireta_imprimir (Indireta* t);

#endif
