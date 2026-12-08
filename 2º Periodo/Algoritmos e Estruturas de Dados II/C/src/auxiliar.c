#include "../include/bibc.h"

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

// -- Array Output

static void randV (int *v, int n)
{
    // Valores Numéricos possíveis: 0 -> 2*n-1
    for (int* ptr = v; ptr < v + n; ptr++) { *ptr = rand() % (2*n); }
}

static void selfV (int *v, int n)
{
    for (int i = 0; i < n; i++) {
        printf("%dº elemento: ", i+1);
        scanf("%d",(v+i));
    }
    printf("\n");
}

int* gerar_vetor (int *n)
{
    int op;

    do {
        printf("Capacidade do vetor [MIN=3;MAX=50]: ");
        scanf("%d",n);
        if (*n <= 2 || *n >50) { printf("Capacidade inválida - Capacidade [MÍNIMA,MÁXIMA] = [3,50]\n\n"); }
    } while (*n <= 2 || *n > 50);

    int *v = (int*)malloc(*n * sizeof(int));
    if (v == NULL) { mallocErr("<int*> New INT array"); }
    else {
        printf("\n----- Preencher Vetor -----\n");
        do {
            printf("1. Valores Aleatórios\n2. Preencher Valores\nEscolha: ");
            scanf("%d",&op);
            if (op < 1 || op > 2) { printf("Opção inválida, tente novamente\n\n"); }
        } while (op < 1 || op > 2);
        
        printf("\n");

        switch (op) {
            case 1: randV(v,*n); break;
            case 2: selfV(v,*n); break;
        }
    }
    return v;
}

int* copiar_vetor (int *v, int n)
{
    int *resp = NULL;
    if (v != NULL) {
        resp = (int*)malloc(n * sizeof(int));
        if (resp == NULL) { mallocErr("<int*>Array Copy"); }
        else {
            for (int i = 0; i < n; i++) { resp[i] = v[i]; }
        }
    } else { printf("Invalid Arguments\n"); }
    return resp;
}

void printv(int *v, int n)
{
    if (v != NULL) {
        printf("[");
        for (int i = 0; i < n; i++) { printf("%d%s",v[i],(i < n-1 ? ", " : "]\n")); }
    } else { printf("NULL Array\n"); }
}
