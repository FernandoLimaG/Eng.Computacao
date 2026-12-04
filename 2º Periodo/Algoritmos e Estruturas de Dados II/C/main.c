#include "include/bibc.h"

// -- TESTING: MAX structure capacity
#define MAX 5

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
            case 4:{ menuFilaFlexivel(); break; }
            case 5:{ menuPilhaFlexivel(); break; }
            case 6:{ menuListaFlexivel(); break; }
            //case 7:{ menuFilaDupla(); break; }
            //case 8:{ menuPilhaDupla(); break; }
            //case 9:{ menuListaDupla(); break; }
            case 10:{ menuAbp(); break; }
            //case 11:{ menuAvl(); break; }
            //case 12:{ menuTrie(); break; }
            //case 13:{ menuHashReserva(); break; }
            //case 14:{ menuHashRehash(); break; }
            //case 15:{ menuHashIndireta(); break; }
            default:{ printf(/*"Opção inválida\n"*/"[INOP]\n\n"); break; }
        }
    }

    printf("FIM DO PROGRAMA\n");
    return 0;
}
