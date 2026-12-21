// --[[ ===== Pacotes =====]]--
// -- Auxiliares
import auxiliar.*;

// -- Estruturas 
//  0. Interface Genérica
import estrutura.interfaces.*;

//  1. Lineares
//      1.1. Pilha
//      1.2. Fila
//      1.3. Lista
//      1.4. Lista Circular
import estrutura.linear.*;

//  2. Flexíveis
//      2.1. Pilha
//      2.2. Fila
//      2.3. Lista
//      2.4. Lista Duplamente Encadeada
import estrutura.flexivel.*;

//  3. Árvores
//      3.1. Abp
//      3.2. Avl
//      3.3. Bicolor
//      3.4. 2-3-4
//      3.5. Trie
import estrutura.arvore.abp.*;
import estrutura.arvore.avl.*;
import estrutura.arvore.trie.*;
import estrutura.arvore.bicolor.*;
import estrutura.arvore.arvore234.*;

//  4. Tabelas
//      4.1. Tabela hash c/ Reserva
//      4.2. Tabela hash c/ Rehash
//      4.3. Tabela hash indireta c/ Lista simples
import estrutura.hash.*;

// --[[ ===== Java Libs =====]]--
import java.util.Scanner;
import java.util.function.Function;

public class Main
{
    public static void main (String[] args)
    {
        Scanner sc = new Scanner (System.in);

        // --Entrada TUI:
        while (true) {
            int op = Menu.estruturas(sc);
            System.out.println();
            
            // --User Exit
            if (op == 0) break;

            try {
                switch (op) {
                    case 1: {
                        int classe = Menu.lineares(sc);
                        System.out.println();
                        int cap = Auxiliar.lerInt("Capacidade máxima da estrutura: ",sc);
                        System.out.println();
                        
                        if (classe >= 1 && classe <= 4) escolherTipo(1,classe,cap,sc);
                        else if (classe != 0) Auxiliar.opcaoInvalida();
                        break;
                    }

                    case 2: {
                        int classe = Menu.flexiveis(sc);
                        System.out.println();

                        if (classe >= 1 && classe <= 4) escolherTipo(2,classe,0,sc);
                        else if (classe != 0) Auxiliar.opcaoInvalida();
                        break;
                    }

                    case 3: {
                        int classe = Menu.arvores(sc);
                        System.out.println();

                        if (classe >= 1 && classe <= 4) escolherTipo(3,classe,0,sc);
                        else if (classe == 5) {
                            Estrutura<String> obj = new Trie();
                            Menu.executar(obj, s -> s.trim(), sc);
                        } else if (classe != 0) Auxiliar.opcaoInvalida();
                        break;
                    }

                    // Tabelas Hash
                    case 4: {
                        int estrutura = Menu.tabelas(sc);
                        System.out.println();

                        switch (estrutura) {
                            case 1:
                                int principal = Auxiliar.lerInt("Capacidade principal: ",sc);
                                int reserva = Auxiliar.lerInt("Capacidade reserva: ",sc);
                                System.out.println();

                                Estrutura<String> obj = new Reserva(principal,reserva);
                                Menu.executar(obj,s -> s,sc);
                                break;

                            // -- Case 2 e 3 agrupados: Mesma chamada
                            case 2:
                            case 3:
                                int tam = Auxiliar.lerInt("Capacidade da tabela: ",sc);
                                System.out.println();

                                escolherTipo(4,estrutura,tam,sc);
                                break;

                            case 0:
                                break;

                            default:
                                Auxiliar.opcaoInvalida();
                                break;
                        }
                        break;
                    }

                    default: {
                        Auxiliar.opcaoInvalida();
                        break;
                    }
                }
            } catch (IllegalArgumentException e) {
                System.out.println("Erro: " + e.getMessage());
                System.out.println();
            }
        }

        System.out.println("FIM DO PROGRAMA");
        sc.close();
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private static void escolherTipo (int categoria, int estrutura, int cap, Scanner sc)
    {
        int op = Auxiliar.lerInt("===== Tipo de Dado =====\n1. Integer\n2. Double\n3. String\nEscolha: ",sc);
        System.out.println();

        switch (op) {
            case 1:
                executar(categoria,estrutura,cap,Integer::parseInt,sc);
                break;
            case 2:
                executar(categoria,estrutura,cap,Double::parseDouble,sc);
                break;
            case 3:
                executar(categoria,estrutura,cap,s -> s,sc);
                break;
            default:
                Auxiliar.opcaoInvalida();
                break;
        }
    }

    private static <T extends Comparable<T>> void executar (int categoria, int estrutura, int cap, Function<String,T> conversor, Scanner sc)
    {
        Estrutura<T> obj = null;

        switch (categoria) {

            // Estruturas Lineares
            case 1:
                switch (estrutura) {
                    case 1:
                        obj = new PilhaLinear<>(cap);
                        break;
                    case 2:
                        obj = new FilaLinear<>(cap);
                        break;
                    case 3:
                        obj = new FilaCircular<>(cap);
                        break;
                    case 4:
                        obj = new ListaLinear<>(cap);
                        break;
                    default:
                        Auxiliar.opcaoInvalida();
                        break;
                }
                break;

            // Estruturas Flexíveis
            case 2:
                switch (estrutura) {
                    case 1:
                        obj = new Pilha<>();
                        break;
                    case 2:
                        obj = new Fila<>();
                        break;
                    case 3:
                        obj = new Lista<>();
                        break;
                    case 4:
                        obj = new ListaDupla<>();
                        break;
                    default:
                        Auxiliar.opcaoInvalida();
                        break;
                }
                break;

            // Árvores
            case 3:
                switch (estrutura) {
                    case 1:
                        obj = new Abp<>();
                        break;
                    case 2:
                        obj = new Avl<>();
                        break;
                    case 3:
                        obj = new Bicolor<>();
                        break;
                    case 4:
                        obj = new Arvore234<>();
                        break;
                    default:
                        Auxiliar.opcaoInvalida();
                        break;
                }
                break;

            // Tabelas Hash
            case 4:
                switch (estrutura) {
                    case 2:
                        obj = new Rehash<>(cap);
                        break;
                    case 3:
                        obj = new Indireta<>(cap);
                        break;
                    default:
                        Auxiliar.opcaoInvalida();
                        break;
                }
                break;

            default:
                Auxiliar.opcaoInvalida();
                break;
        }

        if (obj instanceof OperacoesLista<T> lista) Menu.executarLista(lista,conversor,sc);
        else if (obj != null) Menu.executar(obj,conversor,sc);
    }
}
