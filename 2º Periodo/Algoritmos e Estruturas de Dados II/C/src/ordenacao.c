#include "../include/bibc.h"

static void swap (int *v, int i, int j)
{
    int tmp = v[i];
    v[i] = v[j];
    v[j] = tmp;
}

static int validar (int* v, int n)
{
    int resp = 1;
    if (v == NULL || n <= 2) { resp = 0; }
    return resp;
}

void bubble_sort (int *v, int n)
{
    if (validar(v,n)) {
        int trocou = 1;
        for (int i = 0; i < n && trocou; i++) {
            trocou = 0;
            for (int j = 0; j < n-i-1; j++) {
                if (v[j] > v[j+1]) {
                    swap (v,j,j+1);
                    trocou = 1;
                }
            }
        }
    }
}

void insertion_sort (int *v, int n)
{
    if (validar(v,n)) {
        for (int i = 1; i < n; i++) {
            int chave = v[i];
            int j = i-1;
            while (j >= 0 && chave < v[j]) {
                v[j+1] = v[j];
                j--;
            }
            v[j+1] = chave;
        }
    }
}

void selection_sort (int *v, int n)
{
    if (validar(v,n)) {
        for (int i = 0; i < n-1; i++) {
            int menor = i;
            for (int j = i+1; j < n; j++) {
                if (v[j] < v[menor]) { menor = j; }
            }
            swap (v,i,menor);
        }
    }
}

static void reconstruir (int *v, int n, int i)
{
    int maior = i;
    int esq = 2*i + 1;
    int dir = 2*i + 2;

    if (esq < n && v[esq] > v[maior]) { maior = esq; }
    if (dir < n && v[dir] > v[maior]) { maior = dir; }

    if (maior != i) {
        swap(v,i,maior);
        reconstruir(v,n,maior);
    }
}

static void construir (int *v, int n)
{
    for (int i = n/2 - 1; i >= 0; i--) {
        reconstruir(v,n,i);
    }
}

static void heap (int *v, int n)
{
    construir(v,n);

    for (int i = n-1; i > 0; i--) {
        swap(v,0,i);
        reconstruir(v,i,0);
    }
}

void heap_sort (int *v, int n)
{
    if (validar(v,n)) { heap(v,n); }
    else { printf("Invalid Arguments\n"); }
}

static void merge (int *v, int esq, int meio, int dir)
{
    int tmpLen = dir - esq + 1;
    int *tmp = (int*)malloc(tmpLen * sizeof(int));
    if (tmp != NULL) {
        int i = esq;
        int j = meio + 1;
        int k = 0;

        while (i <= meio && j <= dir) {
            if (v[i] <= v[j]) { tmp[k++] = v[i++]; }
            else { tmp[k++] = v[j++]; }
        }

        while (i <= meio) { tmp[k++] = v[i++]; }
        while (j <= dir) { tmp[k++] = v[j++]; }

        for (i = 0; i < tmpLen; i++) { v[esq + i] = tmp[i]; }

    } else { mallocErr("<int*>tmp array - MergeSort"); exit(1); }
}

static void sort (int *v, int esq, int dir)
{
    if (esq < dir) {
        int meio = (esq + dir)/2;
        sort(v,esq,meio);
        sort(v,meio+1,dir);
        merge(v,esq,meio,dir);
    }
}

void merge_sort (int *v, int n)
{
    if (validar(v,n)) { sort(v,0,n-1); }
    else { printf("Invalid Arguments\n"); }
}

static void quick (int* v, int esq, int dir)
{
    int i = esq;
    int j = dir;
    int pivo = v[(esq+dir)/2];

    while (i<=j) {
        while (pivo > v[i]) { i++; }
        while (pivo < v[j]) { j--; }

        if (i<=j) {
            swap(v,i,j);
            i++;
            j--;
        }
    }

    if (dir > i) { quick(v,i,dir); }
    if (esq < j) { quick(v,esq,j); }
}

void quick_sort (int *v, int n)
{
    if (validar(v,n)) { quick(v,0,n-1); }
    else { printf("Invalid Arguments\n"); }
}
