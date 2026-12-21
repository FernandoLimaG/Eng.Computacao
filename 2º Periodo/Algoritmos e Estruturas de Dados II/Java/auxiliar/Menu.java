package auxiliar;

// Auxiliares e Interface
import auxiliar.Auxiliar;
import estrutura.interfaces.Estrutura;

// Estruturas
import estrutura.interfaces.OperacoesLista;
import estrutura.interfaces.RemocaoPorValor;
import estrutura.interfaces.RemocaoSequencial;

// Ordenação
import ordenacao.Ordenador;

// Java Libs
import java.util.Arrays;
import java.util.Scanner;
import java.util.function.Function;

public class Menu
{
    // --[[ ===== Métodos Públicos ===== ]]--
    public static int estruturas (Scanner sc)
    {
        System.out.println("===== Menu Estruturas =====");
        System.out.print("1. Lineares\n2. Flexíveis\n3. Árvores\n4. Tabelas Hash\n0. Sair\nEscolha: ");
        return Integer.parseInt(sc.nextLine().trim());
    }

    public static int lineares (Scanner sc )
    {
        System.out.println("===== Menu Estruturas: Lineares =====");
        System.out.print("1. Pilha\n2. Fila\n3. Fila Circular\n4. Lista\n0. Retornar\nEscolha: ");
        return Integer.parseInt(sc.nextLine());
    }

    public static int flexiveis (Scanner sc )
    {
        System.out.println("===== Menu Estruturas: Flexíveis =====");
        System.out.print("1. Pilha\n2. Fila\n3. Lista\n4. Lista Dupla\n0. Retornar\nEscolha: ");
        return Integer.parseInt(sc.nextLine());
    }

    public static int arvores (Scanner sc)
    {
        System.out.println("===== Menu Estruturas: Árvores =====");
        System.out.print("1. ABP\n2. AVL\n3. Bicolor\n4. 2-3-4\n5. Trie\n0. Retornar\nEscolha: ");
        return Integer.parseInt(sc.nextLine().trim());
    }

    public static int tabelas (Scanner sc)
    {
        System.out.println("===== Menu Estruturas: Tabelas Hash =====");
        System.out.print("1. Direta com Reserva\n2. Direta com Rehash\n3. Indireta com Lista Simples\n0. Retornar\nEscolha: ");
        return Integer.parseInt(sc.nextLine().trim());
    }

    public static <T extends Comparable<T>> void executar (Estrutura<T> estrutura, Function<String, T> conversor, Scanner sc)
    {
        while (true) {
            int op = metodos(sc);
            System.out.println();

            if (op == 0) break;

            try {
                switch (op) {
                    case 1:
                        estrutura.inserir(lerValor("Elemento para inserir: ",conversor,sc));
                        break;
                    case 2:
                        remover(estrutura,conversor,sc);
                        break;
                    case 3:
                        if (estrutura.pesquisar(lerValor("Elemento para pesquisar: ",conversor,sc))) {
                            System.out.println("Elemento encontrado na estrutura");
                        } else { System.out.println("Elemento não encontrado na estrutura"); }
                        break;
                    case 4:
                        estrutura.imprimir();
                        break;
                    case 5:
                        executarOrdenacao(estrutura,sc);
                        break;
                    default:
                        Auxiliar.opcaoInvalida();
                        break;
                }
            } catch (Exception e) { System.out.println("Erro: " + e.getMessage()); }

            System.out.println();
        }

        System.out.println("FIM: " + estrutura.getClass().getSimpleName() + "\n");
    }

    public static <T extends Comparable<T>> void executarLista (OperacoesLista<T> lista, Function<String, T> conversor, Scanner sc)
    {
        while (true) {
            int op = metodosLista(sc);
            System.out.println();

            if (op == 0) break;

            try {
                switch (op) {
                    case 1:
                        lista.inserirInicio(lerValor("Elemento para inserir: ",conversor,sc));
                        break;
                    case 2:
                        lista.inserir(lerValor("Elemento para inserir: ",conversor,sc));
                        break;
                    case 3:
                        T elemento = lerValor("Elemento para inserir: ",conversor,sc);
                        int pos = Auxiliar.lerInt("Posição para inserir: ",sc);
                        lista.inserirPos(elemento,pos);
                        break;
                    case 4:
                        System.out.println("REMOVIDO: " + lista.removerInicio());
                        break;
                    case 5:
                        System.out.println("REMOVIDO: " + lista.remover());
                        break;
                    case 6:
                        System.out.println("REMOVIDO: " + lista.removerPos(Auxiliar.lerInt("Posição para remover: ",sc)));
                        break;
                    case 7:
                        if (lista.pesquisar(lerValor("Elemento para pesquisar: ",conversor,sc))) {
                            System.out.println("Elemento encontrado na estrutura");
                        } else { System.out.println("Elemento não encontrado na estrutura"); }
                        break;
                    case 8:
                        lista.imprimir();
                        break;
                    case 9:
                        executarOrdenacao(lista,sc);
                        break;
                    default:
                        Auxiliar.opcaoInvalida();
                        break;
                }
            } catch (Exception e) { System.out.println("Erro: " + e.getMessage()); }

            System.out.println();
        }

        System.out.println("FIM: " + lista.getClass().getSimpleName() + "\n");
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private static int metodos (Scanner sc)
    {
        System.out.println("===== Métodos =====");
        return Auxiliar.lerInt("1. Inserir\n2. Remover\n3. Pesquisar\n4. Imprimir\n5. Ordenar\n0. Retornar\nEscolha: ",sc);
    }

    private static int metodosLista (Scanner sc)
    {
        System.out.println("===== Métodos Lista =====");
        System.out.println("1. Inserir Início\n2. Inserir Fim\n3. Inserir Posição");
        System.out.println("4. Remover Início\n5. Remover Fim\n6. Remover Posição");
        System.out.println("7. Pesquisar\n8. Imprimir\n9. Ordenar\n0. Retornar");
        System.out.print("Escolha: ");
        return Integer.parseInt(sc.nextLine());
    }

    private static int metodosOrdenacao (Scanner sc) {
        System.out.println("===== Métodos de Ordenação =====");
        return Auxiliar.lerInt("1. Bubble Sort\n2. Selection Sort\n3. Insertion Sort\n4. Merge Sort\n5. Heap Sort\n6. Quick Sort\n0. Retornar\nEscolha: ",sc);
    }

    private static <T> void remover (Estrutura<T> estrutura, Function<String, T> conversor, Scanner sc)
    {
        T out = null;
        if (estrutura instanceof RemocaoSequencial<T> obj) {
            out = obj.remover();
        } else if (estrutura instanceof RemocaoPorValor<T> obj) {
            T elemento = lerValor("Elemento para remover: ",conversor,sc);
            if (elemento != null) out = obj.remover(elemento);
        } else throw new UnsupportedOperationException("Remoção não suportada pela estrutura");

        if (out != null) System.out.println("REMOVIDO: " + out);
    }

    private static <T extends Comparable<T>> void executarOrdenacao (Estrutura<T> estrutura, Scanner sc)
    {
        while (true) {
            int op = metodosOrdenacao(sc);
            System.out.println();

            if (op == 0) break;

            try {
                T[] ordenado;
                String metodo;

                switch (op) {
                    case 1:
                        metodo = "Bubble Sort";
                        ordenado = Ordenador.bubbleSort(estrutura);
                        break;
                    case 2:
                        metodo = "Selection Sort";
                        ordenado = Ordenador.selectionSort(estrutura);
                        break;
                    case 3:
                        metodo = "Insertion Sort";
                        ordenado = Ordenador.insertionSort(estrutura);
                        break;
                    case 4:
                        metodo = "Merge Sort";
                        ordenado = Ordenador.mergeSort(estrutura);
                        break;
                    case 5:
                        metodo = "Heap Sort";
                        ordenado = Ordenador.heapSort(estrutura);
                        break;
                    case 6:
                        metodo = "Quick Sort";
                        ordenado = Ordenador.quickSort(estrutura);
                        break;
                    default:
                        Auxiliar.opcaoInvalida();
                        continue;
                }

                System.out.println("===== Ordenação =====");
                System.out.println("Vetor original: " + Arrays.toString(estrutura.getDados()));
                System.out.println(metodo + ": " + Arrays.toString(ordenado));

            } catch (Exception e) {
                System.out.println("Erro: " + e.getMessage());
            }

            System.out.println();
        }

        System.out.println("FIM: Ordenação");
    }

    private static <T> T lerValor (String s, Function<String, T> conversor, Scanner sc)
    {
        T out;

        System.out.print(s);
        String entrada = sc.nextLine().trim();
        try { out = conversor.apply(entrada); }
        catch (RuntimeException e) { 
            System.out.println("Entrada inválida para o tipo esperado"); 
            out = null;
        }
        return out;
    }
}
