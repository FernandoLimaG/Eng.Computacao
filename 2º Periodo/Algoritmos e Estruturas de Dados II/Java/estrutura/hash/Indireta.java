package estrutura.hash;

import estrutura.flexivel.Lista;
import estrutura.interfaces.RemocaoPorValor;

public class Indireta<T extends Comparable<T>> implements RemocaoPorValor<T>
{
    private Lista<T>[] tabela;
    private int tam;

    @SuppressWarnings("unchecked")
    public Indireta (int tam) {
        if (tam < 3) throw new IllegalArgumentException("Erro de instância: Capacidade inválida");

        this.tam = tam;
        this.tabela = (Lista<T>[]) new Lista<?>[tam];

        for (int i = 0; i < tam; i++)
            this.tabela[i] = new Lista<>();
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private int hash (T elemento) {
        String s = elemento.toString();
        long soma = 0;

        for (int i = 0; i < s.length(); i++)
            soma += s.charAt(i);

        return (int)(soma % tam);
    }

    private boolean validar (T elemento) {
        return elemento != null && !elemento.toString().isEmpty();
    }

    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) {
        if (!validar(elemento)) throw new IllegalArgumentException("Parâmetro de inserção inválido");

        int pos = hash(elemento);

        tabela[pos].inserir(elemento);
    }

    @Override
    public T remover (T elemento) {
        if (!validar(elemento)) throw new IllegalArgumentException("Parâmetro de remoção inválido");

        int pos = hash(elemento);

        return tabela[pos].remover(elemento);
    }

    @Override
    public Boolean pesquisar (T elemento) {
        if (!validar(elemento)) throw new IllegalArgumentException("Parâmetro de pesquisa inválido");

        int pos = hash(elemento);

        return tabela[pos].pesquisar(elemento);
    }

    @Override
    public void imprimir () {
        System.out.println("===== Tabela Hash: Indireta =====");

        for (int i = 0; i < tam; i++) {
            System.out.printf("%02dº \t ",i+1);
            tabela[i].imprimir(false);

            if (i < tam-1)
                System.out.println("--------------------------------");
        }

        System.out.println("================================");
    }
}
