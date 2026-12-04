#include "../include/bibc.h"

CelulaDupla* nova_celula_dupla (char* s)
{
    CelulaDupla* nova = (CelulaDupla*)malloc(sizeof(CelulaDupla));
    if (nova == NULL) { mallocErr("<celulaDupla>Célula Dupla\n"); }
    else {
        nova->elemento = s;
        nova->prox = NULL;
        nova->ant = NULL;
    }
    return nova;
}
