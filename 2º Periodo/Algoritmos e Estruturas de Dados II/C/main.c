#include "include/bibc.h"

// -- TESTING: MAX structure capacity
#define MAX 5

void menuAbp();
void menuPilhaEstatica();

char* new_string (char* prompt)
{
    char* str, buffer[1000];
    printf("%s: ",prompt);
    scanf(" %[^\n]", buffer);

    int len = strlen(buffer)+1;
    str = (char*)malloc(len * sizeof(char));
    if (str == NULL) { mallocErr("<char*>new_string"); }
    else { strcpy(str,buffer); }
    return str;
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
    printf("1. Pilha Estática\n2. Árvore ABP\n0. Sair\nEscolha: ");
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
            case 1:{ menuPilhaEstatica(); break; }
            case 2:{ menuAbp(); break; }
            default:{ printf("Opção inválida\n"); break; }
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
