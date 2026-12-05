#ifndef HASH_RESERVA_H
#define HASH_RESERVA_H

typedef struct reserva {
    int quantidade;
    int principal;
    int reserva;
    char** tabela;
} Reserva;

Reserva* hash_reserva_inicializar(int m, int r);
void hash_reserva_free(Reserva** t);

void reserva_inserir (Reserva* t, char* s);
int reserva_remover (Reserva* t, char* s);
int reserva_pesquisar (Reserva* t, char* s);
void reserva_imprimir (Reserva* t);

#endif
