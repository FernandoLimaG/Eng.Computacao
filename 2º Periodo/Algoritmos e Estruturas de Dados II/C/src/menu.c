#include "../include/bibc.h"

#define MAX 5

int menu_metodos_lista(char* tipo)
{
    int op;
    printf("===== Menu Métodos: Lista %s =====\n", tipo);
    printf("1. Inserir Início\n2. Inserir Fim\n3. Inserir em Posição\n");
    printf("4. Remover Início\n5. Remover Fim\n6. Remover em Posição\n");
    printf("7. Pesquisar\n8. Imprimir\n0. Retornar\nEscolha: ");
    scanf("%d",&op);
    return op;
}

int menu_metodos(char* estrutura)
{
    int op;
    printf("===== Menu Métodos: %s =====\n", estrutura);
    printf("1. Inserir\n2. Remover\n3. Pesquisar\n4. Imprimir\n0. Sair\nEscolha: ");
    scanf("%d",&op);
    return op;
}

int menu_estruturas()
{
    int op;
    printf("===== Menu Estruturas =====\n");
    printf("1. Fila Estática\n2. Pilha Estática\n3. Lista Estática\n");
    printf("4. Fila Dinâmica\n5. Pilha Dinâmica\n6. Lista Dinâmica\n");
    printf("7. Árvore ABP\n8. Árvore AVL\n9. Árvore TRIE\n0. Sair\n");
    printf("Escolha: ");
    scanf("%d",&op);
    return op;
}

void menuAbp()
{
    Abp* abp = abp_inicializar();
    if (abp != NULL) {
        while (1) {
            int op = menu_metodos("Árvore ABP");
            printf("\n");
            if (!op) { 
                printf("FIM: Árvore ABP\n\n");
                break;
            }
            switch (op) {
                case 1:{
                           int x;
                           printf("Elemento para inserir: ");
                           scanf("%d", &x);
                           abp_inserir(abp,x);
                           break;
                       }
                case 2:{
                           printf("[INOP]\n");
                           break;
                       }
                case 3:{
                           int x;
                           printf("Elemento para pesquisar: ");
                           scanf("%d", &x);
                           if (abp_pesquisar(abp,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           abp_imprimir(abp);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        abp_free(&abp);
    }
}

void menuPilhaEstatica()
{
    PilhaEstatica* pilha = pilha_estatica_inicializar(MAX);
    if (pilha != NULL) {
        while (1) {
            int op = menu_metodos("Pilha Linear");
            printf("\n");
            if (!op) { 
                printf("FIM: Pilha Linear\n\n");
                break;
            }
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           pilha_estatica_inserir(pilha,x);
                           break;
                       }
                case 2:{
                           char* x = pilha_estatica_remover(pilha);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (pilha_estatica_pesquisar(pilha,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           pilha_estatica_imprimir(pilha);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        pilha_estatica_free(&pilha);
    }
}

void menuFilaEstatica()
{
    FilaEstatica* fila = fila_estatica_inicializar(MAX);
    if (fila != NULL) {
        while (1) {
            int op = menu_metodos("Fila Linear");
            printf("\n");
            if (!op) {
                printf("FIM: Fila Linear\n\n");
                break;
            } 
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           fila_estatica_inserir(fila,x);
                           break;
                       }
                case 2:{
                           char* x = fila_estatica_remover(fila);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (fila_estatica_pesquisar(fila,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           fila_estatica_imprimir(fila);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        fila_estatica_free(&fila);
    }
}

void menuListaEstatica()
{
    ListaEstatica* lista = lista_estatica_inicializar(MAX);
    if (lista != NULL) {
        while (1) {
            int op = menu_metodos_lista("Linear");
            printf("\n");
            if (!op) {
                printf("FIM: Lista Linear\n\n");
                break;
            } 
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           lista_estatica_inserir_inicio(lista,x);
                           break;
                       }
                case 2:{
                           char* x = new_string("Elemento para inserir: ");
                           lista_estatica_inserir_fim(lista,x);
                           break;
                       }
                case 3:{
                           int pos;
                           char* x = new_string("Elemento para inserir: ");
                           printf("Índice desejado: ");
                           scanf("%d",&pos);  
                           lista_estatica_inserir_pos(lista,x,pos);
                           break;
                       }
                case 4:{
                           char* x = lista_estatica_remover_inicio(lista);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 5:{
                           char* x = lista_estatica_remover_fim(lista);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 6:{
                           int pos;
                           printf("Índice desejado: ");
                           scanf("%d",&pos);  
                           char* x = lista_estatica_remover_pos(lista,pos);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 7:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (lista_estatica_pesquisar(lista,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 8:{
                           lista_estatica_imprimir(lista);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        lista_estatica_free(&lista);
    }
}

void menuPilhaFlexivel()
{
    PilhaFlexivel* pilha = pilha_flexivel_inicializar();
    if (pilha != NULL) {
        while (1) {
            int op = menu_metodos("Pilha Flexível");
            printf("\n");
            if (!op) { 
                printf("FIM: Pilha Flexível\n\n");
                break; 
            }
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           pilha_flexivel_inserir(pilha,x);
                           break;
                       }
                case 2:{
                           char* x = pilha_flexivel_remover(pilha);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (pilha_flexivel_pesquisar(pilha,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           pilha_flexivel_imprimir(pilha);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        pilha_flexivel_free(&pilha);
    }
}

void menuFilaFlexivel()
{
    FilaFlexivel* fila = fila_flexivel_inicializar();
    if (fila != NULL) {
        while (1) {
            int op = menu_metodos("Fila Flexível");
            printf("\n");
            if (!op) {
                printf("FIM: Fila Flexível\n\n");
                break;
            } 
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           fila_flexivel_inserir(fila,x);
                           break;
                       }
                case 2:{
                           char* x = fila_flexivel_remover(fila);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (fila_flexivel_pesquisar(fila,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           fila_flexivel_imprimir(fila);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        fila_flexivel_free(&fila);
    }
}

void menuListaFlexivel()
{
    ListaFlexivel* lista = lista_flexivel_inicializar();
    if (lista != NULL) {
        while (1) {
            int op = menu_metodos_lista("Flexível");
            printf("\n");
            if (!op) {
                printf("FIM: Lista Flexível\n\n");
                break;
            } 
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           lista_flexivel_inserir_inicio(lista,x);
                           break;
                       }
                case 2:{
                           char* x = new_string("Elemento para inserir: ");
                           lista_flexivel_inserir_fim(lista,x);
                           break;
                       }
                case 3:{
                           int pos;
                           char* x = new_string("Elemento para inserir: ");
                           printf("Índice desejado: ");
                           scanf("%d",&pos);  
                           lista_flexivel_inserir_pos(lista,x,pos);
                           break;
                       }
                case 4:{
                           char* x = lista_flexivel_remover_inicio(lista);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 5:{
                           char* x = lista_flexivel_remover_fim(lista);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 6:{
                           int pos;
                           printf("Índice desejado: ");
                           scanf("%d",&pos);  
                           char* x = lista_flexivel_remover_pos(lista,pos);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 7:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (lista_flexivel_pesquisar(lista,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 8:{
                           lista_flexivel_imprimir(lista);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        lista_flexivel_free(&lista);
    }
}
