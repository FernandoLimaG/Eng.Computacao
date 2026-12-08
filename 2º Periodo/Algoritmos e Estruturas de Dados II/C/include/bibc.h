#ifndef BIBC_H
#define BIBC_H

// -- STD C libs
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <math.h>

// ===== Custom Libs =====
//  1. Errors ++
#include "errors.h"

//  2. Array-Based
#include "filaEstatica.h"
#include "pilhaEstatica.h"
#include "listaEstatica.h"

//  3. Pointer-based
#include "celula.h"
#include "celulaDupla.h"
#include "filaFlexivel.h"
#include "pilhaFlexivel.h"
#include "listaFlexivel.h"
#include "filaDupla.h"
#include "pilhaDupla.h"
#include "listaDupla.h"

//  4. Trees
#include "abp.h"
#include "avl.h"
#include "bicolor.h"
#include "arvore234.h"
#include "trie.h"

//  5. Tables
#include "hashReserva.h"
#include "hashRehash.h"
#include "hashIndireta.h"

//  6. Aux
#include "menu.h"
#include "auxiliar.h"

//  7. Ordenação
#include "ordenacao.h"

#endif //BIBC_H
