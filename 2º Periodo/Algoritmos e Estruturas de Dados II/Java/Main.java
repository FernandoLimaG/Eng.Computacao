import auxiliar.Menu;
import auxiliar.Auxiliar;

// -- Estruturas
//  0. Interface Genérica
import estrutura.interfaces.Estrutura;

//  1. Lineares
//      1.1. Pilha
//      1.2. Fila
//      1.3. Lista
//import estrutura.linear.*;

//  2. Flexíveis
//      2.1. Pilha
//      2.2. Fila
//      2.3. Lista
//import estrutura.flexivel.*;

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

            switch (op) {
                case 3: {
                    int classe = Menu.arvores(sc);
                    System.out.println();
                    switch (classe) {
                        case 1: {
                            Estrutura<Integer> obj = new Abp<Integer>();
                            Menu.executar(obj, s -> Integer.parseInt(s.trim()), sc);
                            break;
                        }
                        case 2: {
                            Estrutura<Integer> obj = new Avl<Integer>();
                            Menu.executar(obj, s -> Integer.parseInt(s.trim()), sc);
                            break;
                        }
                        case 3: {
                            Estrutura<Integer> obj = new Bicolor<Integer>();
                            Menu.executar(obj, s -> Integer.parseInt(s.trim()), sc);
                            break;
                        }
                        case 4: {
                            Estrutura<Integer> obj = new Arvore234<Integer>();
                            Menu.executar(obj, s -> Integer.parseInt(s.trim()), sc);
                            break;
                        }
                        case 5: {
                            Estrutura<String> obj = new Trie();
                            Menu.executar(obj, s -> s.trim(), sc);
                            break;
                        }
                        default: {
                            Auxiliar.opcaoInvalida();
                            break;
                        }
                    }
                    break;
                }
                case 4:{
                    int classe = Menu.tabelas(sc);
                    System.out.println();
                    switch (classe) {
                        case 1: {
                            int principal = Auxiliar.lerInt("Capacidade principal da tabela: ",sc);
                            int reserva = Auxiliar.lerInt("Capacidade reserva da tabela: ",sc);
                            Estrutura<String> obj = new Reserva(principal,reserva);
                            Menu.executar(obj, s -> s.trim(), sc);
                            break;
                        }
                    }
                    break;
                }
                default: {
                    //Auxiliar.opcaoInvalida();
                    System.out.println("[INOP]");
                    break;
                }
            }
        }

        System.out.println("FIM DO PROGRAMA");
        sc.close();
    }
}
