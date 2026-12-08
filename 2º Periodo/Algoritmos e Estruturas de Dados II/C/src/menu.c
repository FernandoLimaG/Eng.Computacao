#include "../include/bibc.h"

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
    printf("01. Fila Estática\n02. Pilha Estática\n03. Lista Estática\n");
    printf("04. Fila Dinâmica\n05. Pilha Dinâmica\n06. Lista Dinâmica\n");
    printf("07. Fila Dupla\n08. Pilha Dupla\n09. Lista Dupla\n");
    printf("10. Árvore ABP\n11. Árvore AVL\n12. Árvore Bicolor\n13. Árvore 2-3-4\n14. Árvore TRIE\n");
    printf("13. Tabela Hash c/ Reserva\n14. Tabela Hash c/ Rehash\n15. Tabela Hash Indireta c/ Lista Simples\n00. Sair\n");
    printf("Escolha: ");
    scanf("%d",&op);
    return op;
}

int menu_principal()
{
    int op;
    printf("===== Menu Estruturas =====\n");
    printf("1. Estruturas de Dados\n2. Algoritmos de Ordenação em Memória Primária\n0. Sair\nEscolha: ");
    scanf("%d",&op);
    return op;
}

// ===== ORDENAÇÃO =====
void menu_ordenacao()
{
    int n;
    int *original, *ordenado;

    // Medição de Desempenho
    struct timespec inicio,fim;


    while (1) {
        int op;
        char *algoritmo = NULL;

        printf("===== Menu: Ordenação =====\n");
        printf("1. Bubble Sort\n2. Selection Sort\n3. Insertion Sort\n4. Heap Sort\n5. Merge Sort\n6. Quick sort\n0. Retornar\nEscolha: ");
        scanf("%d",&op);
        printf("\n");

        if (!op) { break; }

        // -- Criar e Duplicar o vetor para comparação lado a lado
        original = gerar_vetor(&n);
        ordenado = copiar_vetor(original,n);

        switch(op) {
            case 1: {
                        algoritmo = "Bubble Sort";
                        clock_gettime(CLOCK_MONOTONIC,&inicio);
                        bubble_sort(ordenado,n);
                        clock_gettime(CLOCK_MONOTONIC,&fim);

                        break;
                    }
            case 2: {
                        algoritmo = "Selection Sort";
                        clock_gettime(CLOCK_MONOTONIC,&inicio);
                        selection_sort(ordenado,n);
                        clock_gettime(CLOCK_MONOTONIC,&fim);
                        break;
                    }
            case 3: {
                        algoritmo = "Insertion Sort";
                        clock_gettime(CLOCK_MONOTONIC,&inicio);
                        insertion_sort(ordenado,n);
                        clock_gettime(CLOCK_MONOTONIC,&fim);
                        break; 
                    }
            case 4: {
                        algoritmo = "Heap Sort";
                        clock_gettime(CLOCK_MONOTONIC,&inicio);
                        heap_sort(ordenado,n);
                        clock_gettime(CLOCK_MONOTONIC,&fim);
                        break;
                    }
            case 5: {
                        algoritmo = "Merge Sort";
                        clock_gettime(CLOCK_MONOTONIC,&inicio);
                        merge_sort(ordenado,n);
                        clock_gettime(CLOCK_MONOTONIC,&fim);
                        break; 
                    }
            case 6: {
                        algoritmo = "Quick Sort";
                        clock_gettime(CLOCK_MONOTONIC,&inicio);
                        quick_sort(ordenado,n);
                        clock_gettime(CLOCK_MONOTONIC,&fim);
                        break;
                    }
            default: {
                         printf("Opção inválida, tente novamente\n\n");
                         break;
                     }
        }

        // -- Cálculo de Tempo
        double tempo = (fim.tv_sec - inicio.tv_sec) + (fim.tv_nsec - inicio.tv_nsec)/1e6;

        printf("----- Ordenação: %s -----\n", algoritmo);
        printf("Vetor Original: ");
        printv(original,n);
        printf("Vetor Ordenado: ");
        printv(ordenado,n);
        printf("Desempenho: %.6f milisegundos\n\n", tempo);
    }
    printf("FIM: Ordenação\n");
}

// ===== ESTRUTURAS LINEARES =====
//  1. Pilha
//  2. Fila
//  3. Lista
void menuPilhaEstatica()
{
    int cap;
    do {
        printf("Digite a capacidade da estrutura [MIN: 2]: ");
        scanf("%d", &cap);  
        if (cap <= 2) { printf("Capacidade inválida, tente novamente\n\n"); }   
    } while (cap <= 2);

    PilhaEstatica* pilha = pilha_estatica_inicializar(cap);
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
    int cap;
    do {
        printf("Digite a capacidade da estrutura [MIN: 2]: ");
        scanf("%d", &cap);  
        if (cap <= 2) { printf("Capacidade inválida, tente novamente\n\n"); }   
    } while (cap <= 2);
    
    FilaEstatica* fila = fila_estatica_inicializar(cap);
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
    int cap;
    do {
        printf("Digite a capacidade da estrutura [MIN: 2]: ");
        scanf("%d", &cap);  
        if (cap <= 2) { printf("Capacidade inválida, tente novamente\n\n"); }   
    } while (cap <= 2);
    
    ListaEstatica* lista = lista_estatica_inicializar(cap);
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

// ===== ESTRUTURAS FLEXÍVEIS =====
//  1. Pilha
//  2. Fila
//  3. Lista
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

// ===== DUPLAMENTE ENCADEADO =====
//  1. Pilha
//  2. Fila
//  3. Lista
void menuPilhaDupla()
{
    PilhaDupla* pilha = pilha_dupla_inicializar();
    if (pilha != NULL) {
        while (1) {
            int op = menu_metodos("Pilha Duplamente Encadeada");
            printf("\n");
            if (!op) {
                printf("FIM: Pilha Duplamente Encadeada\n\n");
                break;
            } 
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           pilha_dupla_inserir(pilha,x);
                           break;
                       }
                case 2:{
                           char* x = pilha_dupla_remover(pilha);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (pilha_dupla_pesquisar(pilha,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           pilha_dupla_imprimir(pilha);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        pilha_dupla_free(&pilha);
    }
}

void menuFilaDupla()
{
    FilaDupla* fila = fila_dupla_inicializar();
    if (fila != NULL) {
        while (1) {
            int op = menu_metodos("Fila Duplamente Encadeada");
            printf("\n");
            if (!op) {
                printf("FIM: Fila Duplamente Encadeada\n\n");
                break;
            } 
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           fila_dupla_inserir(fila,x);
                           break;
                       }
                case 2:{
                           char* x = fila_dupla_remover(fila);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (fila_dupla_pesquisar(fila,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           fila_dupla_imprimir(fila);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        fila_dupla_free(&fila);
    }
}

void menuListaDupla()
{
    ListaDupla* lista = lista_dupla_inicializar();
    if (lista != NULL) {
        while (1) {
            int op = menu_metodos_lista("Dupla");
            printf("\n");
            if (!op) {
                printf("FIM: Lista Dupla\n\n");
                break;
            } 
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           lista_dupla_inserir_inicio(lista,x);
                           break;
                       }
                case 2:{
                           char* x = new_string("Elemento para inserir: ");
                           lista_dupla_inserir_fim(lista,x);
                           break;
                       }
                case 3:{
                           int pos;
                           char* x = new_string("Elemento para inserir: ");
                           printf("Índice desejado: ");
                           scanf("%d",&pos);  
                           lista_dupla_inserir_pos(lista,x,pos);
                           break;
                       }
                case 4:{
                           char* x = lista_dupla_remover_inicio(lista);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 5:{
                           char* x = lista_dupla_remover_fim(lista);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 6:{
                           int pos;
                           printf("Índice desejado: ");
                           scanf("%d",&pos);  
                           char* x = lista_dupla_remover_pos(lista,pos);
                           if (x != NULL) { printf("REMOVIDO: %s\n",x); }
                           break;
                       }
                case 7:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (lista_dupla_pesquisar(lista,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 8:{
                           lista_dupla_imprimir(lista);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        lista_dupla_free(&lista);
    }
}

// ===== ÁRVORES =====
//  1. Árvore Binária de Pesquisa (ABP)
//  2. Árvore Adelson-Velsky and Landis (AVL)
//  3. Árvore Bicolor
//  4. Árvore 2-3-4
//  5. Árvore Trie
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
                           int x;
                           printf("Elemento para remover: ");
                           scanf("%d", &x);
                           if (abp_remover(abp,x)) {
                               printf("REMOVIDO: %d\n", x);
                           } else { printf("Elemento não encontrado para remoção\n"); }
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
    } else { nullErr("<ABP> Árvore ABP"); }
}

void menuAvl()
{
    Avl* avl = avl_inicializar();
    if (avl != NULL) {
        while (1) {
            int op = menu_metodos("Árvore AVL");
            printf("\n");
            if (!op) { 
                printf("FIM: Árvore AVL\n\n");
                break;
            }
            switch (op) {
                case 1:{
                           int x;
                           printf("Elemento para inserir: ");
                           scanf("%d", &x);
                           avl_inserir(avl,x);
                           break;
                       }
                case 2:{
                           int x;
                           printf("Elemento para remover: ");
                           scanf("%d", &x);
                           if (avl_remover(avl,x)) {
                               printf("REMOVIDO: %d\n", x);
                           } else { printf("Elemento não encontrado para remoção\n"); }
                           break;
                       }
                case 3:{
                           int x;
                           printf("Elemento para pesquisar: ");
                           scanf("%d", &x);
                           if (avl_pesquisar(avl,x)) {
                               printf("Elemento encontrado\n");
                           } else {
                               printf("Elemento não encontrado\n");
                           }
                           break;
                       }
                case 4:{
                           avl_imprimir(avl);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        avl_free(&avl);
    } else { nullErr("<AVL> Árvore AVL"); }
}

void menuBicolor()
{
    Bicolor* arvore = bicolor_inicializar();
    if (arvore != NULL) {
        while (1) {
            int op = menu_metodos("Árvore Bicolor");
            printf("\n");
            if (!op) {
                printf("FIM: Árvore Bicolor\n\n");
                break;
            }
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           if (x != NULL) { bicolor_inserir(arvore,x); }
                           break;
                       }
                case 2:{
                           char* x = new_string("Elemento para remover: ");
                           if (x != NULL) {
                               if (bicolor_pesquisar(arvore,x)) {
                                   bicolor_remover(arvore,x);
                                   printf("REMOVIDO: %s\n", x);
                               } else {
                                   printf("Elemento não encontrado na estrutura\n");
                               }
                               free(x);
                           }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (x != NULL) {
                               if (bicolor_pesquisar(arvore,x)) {
                                   printf("Elemento encontrado\n");
                               } else {
                                   printf("Elemento não encontrado\n");
                               }
                               free(x);
                           }
                           break;
                       }
                case 4:{
                           bicolor_imprimir(arvore);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        bicolor_free(&arvore);
    } else { nullErr("<Tree> Árvore Bicolor"); }
}

void menu234()
{
    Arvore234* arvore = arvore234_inicializar();
    if (arvore != NULL) {
        while (1) {
            int op = menu_metodos("Árvore 2-3-4");
            printf("\n");
            if (!op) {
                printf("FIM: Árvore 2-3-4\n\n");
                break;
            }
            switch (op) {
                case 1:{
                           char* x = new_string("Elemento para inserir: ");
                           if (x != NULL) { arvore234_inserir(arvore,x); }
                           break;
                       }
                case 2:{
                           char* x = new_string("Elemento para remover: ");
                           if (x != NULL) {
                               if (arvore234_pesquisar(arvore,x)) {
                                   arvore234_remover(arvore,x);
                                   printf("REMOVIDO: %s\n", x);
                               } else {
                                   printf("Elemento não encontrado na estrutura\n");
                               }
                               free(x);
                           }
                           break;
                       }
                case 3:{
                           char* x = new_string("Elemento para pesquisar: ");
                           if (x != NULL) {
                               if (arvore234_pesquisar(arvore,x)) {
                                   printf("Elemento encontrado\n");
                               } else {
                                   printf("Elemento não encontrado\n");
                               }
                               free(x);
                           }
                           break;
                       }
                case 4:{
                           arvore234_imprimir(arvore);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        arvore234_free(&arvore);
    } else { nullErr("<Tree> Árvore 2-3-4"); }
}

void menuTrie()
{
    Trie* trie = trie_inicializar();
    if (trie != NULL) {
        while (1) {
            int op = menu_metodos("Árvore TRIE");
            printf("\n");
            if (!op) { 
                printf("FIM: Árvore TRIE\n\n");
                break;
            }
            switch (op) {
                case 1:{
                           char* x = new_string ("Elemento para inserir: ");
                           if (x != NULL) { trie_inserir(trie,x); }
                           break;
                       }
                case 2:{
                           char* x = new_string ("Elemento para remover: ");
                           if (x != NULL) {
                               if(trie_remover(trie,x)) {
                                   printf("REMOVIDO: %s\n", x);
                                   free(x);
                               } else { printf("Elemento não encontrado na estrutura\n"); }
                           }
                           break;
                       }
                case 3:{
                           char* x = new_string ("Elemento para pesquisar: ");
                           if (x != NULL) {
                               if (trie_pesquisar(trie,x)) {
                                   printf("Elemento encontrado\n");
                               } else {
                                   printf("Elemento não encontrado\n");
                               }
                           }
                           break;
                       }
                case 4:{
                           trie_imprimir(trie);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        trie_free(&trie);
    } else { nullErr("<TRIE> Árvore TRIE"); }
}

// ===== TABELAS HASH =====
//  1. Tabela Direta c/ Reserva: Linear Overflow Area
//  2. Tabela Direta c/ Rehash: Single-Step Linear Probe
//  3. Tabela indireta c/ Listas Lineares: Tail Insertion Linked Lists
void menuHashReserva()
{
    int m,r;
    do {
        printf("Digite a capacidade principal da tabela [mínimo: 2]: ");
        scanf("%d",&m);
        printf("Digite a capacidade reserva da tabela [mínimo: 2]: ");
        scanf("%d",&r);
        if (m < 2 || r < 2) { printf("Capacidade inválida, tente novamente\n\n"); }
    } while (m < 2 || r < 2);
    printf("\n");

    Reserva* reserva = hash_reserva_inicializar(m,r);
    if (reserva != NULL) {
        while (1) {
            int op = menu_metodos("Tabela Hash c/ Reserva");
            printf("\n");
            if (!op) { break; }
            switch (op) {
                case 1:{
                           char* x = new_string ("Elemento para inserir: ");
                           if (x != NULL) { reserva_inserir(reserva,x); }
                           break;
                       }
                case 2:{
                           char* x = new_string ("Elemento para remover: ");
                           if (x != NULL) {
                               if(reserva_remover(reserva,x) != -1) {
                                   printf("REMOVIDO: %s\n", x);
                                   free(x);
                               } else { printf("Elemento não encontrado na estrutura\n"); }
                           }
                           break;
                       }
                case 3:{
                           char* x = new_string ("Elemento para pesquisar: ");
                           if (x != NULL) {
                               if (reserva_pesquisar(reserva,x) != -1) {
                                   printf("Elemento encontrado\n");
                               } else {
                                   printf("Elemento não encontrado\n");
                               }
                           }
                           break;
                       }
                case 4:{
                           reserva_imprimir(reserva);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        hash_reserva_free(&reserva);
        printf("FIM: Tabela Hash c/ Reserva\n\n");
    }
}
void menuHashRehash()
{
    int m;
    do {
        printf("Digite a capacidade da tabela [mínimo: 2]: ");
        scanf("%d",&m);
        if (m < 2) { printf("Capacidade inválida, tente novamente\n\n"); }
    } while (m < 2);
    printf("\n");

    Rehash* rehash = hash_rehash_inicializar(m);
    if (rehash != NULL) {
        while (1) {
            int op = menu_metodos("Tabela Hash c/ Rehash");
            printf("\n");
            if (!op) { break; }
            switch (op) {
                case 1:{
                           char* x = new_string ("Elemento para inserir: ");
                           if (x != NULL) { rehash_inserir(rehash,x); }
                           break;
                       }
                case 2:{
                           char* x = new_string ("Elemento para remover: ");
                           if (x != NULL) {
                               if(rehash_remover(rehash,x) != -1) {
                                   printf("REMOVIDO: %s\n", x);
                                   free(x);
                               } else { printf("Elemento não encontrado na estrutura\n"); }
                           }
                           break;
                       }
                case 3:{
                           char* x = new_string ("Elemento para pesquisar: ");
                           if (x != NULL) {
                               if (rehash_pesquisar(rehash,x) != -1) {
                                   printf("Elemento encontrado\n");
                               } else {
                                   printf("Elemento não encontrado\n");
                               }
                           }
                           break;
                       }
                case 4:{
                           rehash_imprimir(rehash);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        hash_rehash_free(&rehash);
        printf("FIM: Tabela Hash c/ Rehash\n\n");
    }
}

void menuHashIndireta()
{
    int m;
    do {
        printf("Digite a capacidade da tabela [mínimo: 2]: ");
        scanf("%d",&m);
        if (m < 2) { printf("Capacidade inválida, tente novamente\n\n"); }
    } while (m < 2);
    printf("\n");

    Indireta* indireta = tabela_indireta_inicializar(m);
    if (indireta != NULL) {
        while (1) {
            int op = menu_metodos("Tabela Hash Indireta");
            printf("\n");
            if (!op) { break; }
            switch (op) {
                case 1:{
                           char* x = new_string ("Elemento para inserir: ");
                           if (x != NULL) { indireta_inserir(indireta,x); }
                           break;
                       }
                case 2:{
                           char* x = new_string ("Elemento para remover: ");
                           if (x != NULL) {
                               if(indireta_remover(indireta,x)) {
                                   printf("REMOVIDO: %s\n", x);
                                   free(x);
                               } else { printf("Elemento não encontrado na estrutura\n"); }
                           }
                           break;
                       }
                case 3:{
                           char* x = new_string ("Elemento para pesquisar: ");
                           if (x != NULL) {
                               if (indireta_pesquisar(indireta,x)) {
                                   printf("Elemento encontrado\n");
                               } else {
                                   printf("Elemento não encontrado\n");
                               }
                           }
                           break;
                       }
                case 4:{
                           indireta_imprimir(indireta);
                           break;
                       }
                default:{
                            printf("Opção inválida\n");
                            break;
                        }
            }
            printf("\n");
        }
        tabela_indireta_free(&indireta);
        printf("FIM: Tabela Hash Indireta c/ Lista Simples\n\n");
    }
}
