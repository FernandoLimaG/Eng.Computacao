#include "../include/bibc.h"

Celula* nova_celula (char* s)
{
    Celula* nova = (Celula*)malloc(sizeof(Celula));
    if (nova == NULL) { mallocErr("<celula>Célula Simples\n"); }
    else {
        nova->elemento = s;
        nova->prox = NULL;
    }
    return nova;
}
