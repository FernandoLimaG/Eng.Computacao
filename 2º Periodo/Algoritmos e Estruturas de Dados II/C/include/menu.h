#ifndef MENU_H
#define MENU_H

// ===== Principal =====
int menu_principal();
int menu_estruturas();

// ===== Métodos =====
int menu_metodos(char* estrutura);
int menu_metodos_lista(char* tipo);

// ===== Estruturas =====
//  1. Estruturas Lineares
void menuFilaEstatica();
void menuPilhaEstatica();
void menuListaEstatica();

//  2. Estruturas Flexíveis
void menuFilaFlexivel();
void menuPilhaFlexivel();
void menuListaFlexivel();

//  3. Estruturas Duplamente Encadeadas
void menuFilaDupla();
void menuPilhaDupla();
void menuListaDupla();

//  4. Árvores
void menuAbp();
void menuAvl();
void menuBicolor();
void menu234();
void menuTrie();

//  5. Tabelas
void menuHashReserva();
void menuHashRehash();
void menuHashIndireta();

//  6. Ordenação
void menu_ordenacao();

#endif
