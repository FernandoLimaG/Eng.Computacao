#include "include/bibc.h"

// -- TESTING: MAX structure capacity
#define MAX 5

void menuAbp();
void menuFilaEstatica();
void menuPilhaEstatica();
void menuListaEstatica();

char* new_string (char* prompt)
{
    char* str, buffer[1000];
    printf("%s",prompt);
    scanf(" %[^\n]", buffer);

    int len = strlen(buffer)+1;
    str = (char*)malloc(len * sizeof(char));
    if (str == NULL) { mallocErr("<char*>new_string"); }
    else { strcpy(str,buffer); }
    return str;
}

int menu_metodos_lista()
{
    int op;
    printf("===== Menu Métodos =====\n");
    printf("1. Inserir Início\n2. Inserir Fim\n3. Inserir em Posição\n");
    printf("4. Remover Início\n5. Remover Fim\n6. Remover em Posição\n");
    printf("7. Pesquisar\n8. Imprimir\n0. Retornar\nEscolha: ");
    scanf("%d",&op);
    return op;
}

int menu_metodos()
{
    int op;
    printf("===== Menu Métodos =====\n");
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

int main (void)
{
    while (1) {
        int op = menu_estruturas();
        printf("\n");
        if (!op) { break; }
        switch(op) {
            case 1:{ menuFilaEstatica(); break; }
            case 2:{ menuPilhaEstatica(); break; }
            case 3:{ menuListaEstatica(); break; }
            case 7:{ menuAbp(); break; }
            default:{ printf(/*"Opção inválida\n"*/"[INOP]\n"); break; }
        }
    }

    printf("FIM DO PROGRAMA\n");
    return 0;
}

void menuAbp()
{
    Abp* abp = abp_inicializar();
    if (abp != NULL) {
        while (1) {
            int op = menu_metodos();
            printf("\n");
            if (!op) { break; }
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
            int op = menu_metodos();
            printf("\n");
            if (!op) { break; }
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
            int op = menu_metodos();
            printf("\n");
            if (!op) { break; }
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
            int op = menu_metodos_lista();
            printf("\n");
            if (!op) { break; }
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
