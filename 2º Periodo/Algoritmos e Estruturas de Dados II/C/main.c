#include "include/bibc.h"

void estruturas ()
{
    while (1) {
        int op = menu_estruturas();
        printf("\n");
        if (!op) { break; }
        switch(op) {
            case 1:{ menuFilaEstatica(); break; }
            case 2:{ menuPilhaEstatica(); break; }
            case 3:{ menuListaEstatica(); break; }
            case 4:{ menuFilaFlexivel(); break; }
            case 5:{ menuPilhaFlexivel(); break; }
            case 6:{ menuListaFlexivel(); break; }
            case 7:{ menuFilaDupla(); break; }
            case 8:{ menuPilhaDupla(); break; }
            case 9:{ menuListaDupla(); break; }
            case 10:{ menuAbp(); break; }
            case 11:{ menuAvl(); break; }
            case 12:{ menuBicolor(); break; }
            case 13:{ menu234(); break; }
            case 14:{ menuTrie(); break; }
            case 15:{ menuHashReserva(); break; }
            case 16:{ menuHashRehash(); break; }
            case 17:{ menuHashIndireta(); break; }
            default:{ printf("Opção inválida\n\n"); break; }
        }
    }
    printf("FIM: Estruturas de Dados\n");
}

int main (void)
{
    // -- SEED: Random Array GEN
    srand(time(NULL));

    while (1) {
        int op = menu_principal();
        printf("\n");
        if (!op) { break; }
        switch(op) {
            case 1:{ estruturas(); break; }
            case 2:{ menu_ordenacao(); break; }
            default:{ printf("Opção inválida\n"); break; }
        }
        printf("\n");
    }

    printf("FIM DO PROGRAMA\n");
    return 0;
}
