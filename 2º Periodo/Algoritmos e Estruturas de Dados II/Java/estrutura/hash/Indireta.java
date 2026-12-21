package estrutura.hash;

import estrutura.flexivel.Lista;
import estrutura.interfaces.RemocaoPorValor;

public class Indireta<T extends Comparable<T>> implements RemocaoPorValor<T>
{
    private int n;
    private int tam;
    private Lista<T>[] tabela;

    @SuppressWarnings("unchecked")
    public Indireta (int tam) {
        if (tam < 3) throw new IllegalArgumentException("Erro de instância: Capacidade inválida");

        this.n = 0;
        this.tam = tam;
        this.tabela = (Lista<T>[]) new Lista<?>[tam];

        for (int i = 0; i < tam; i++) this.tabela[i] = new Lista<>();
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
        this.n++;
    }

    @Override
    public T remover (T elemento) {
        if (!validar(elemento)) throw new IllegalArgumentException("Parâmetro de remoção inválido");

        int pos = hash(elemento);
        T out = tabela[pos].remover(elemento);

        if (out != null) this.n--;

        return out;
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

    @Override
    @SuppressWarnings("unchecked")
    public T[] getDados () {
        int k = 0;
        T[] dados = (T[]) new Comparable<?>[n];

        for (int i = 0; i < tam; i++) {
            T[] lista = tabela[i].getDados();

            for (int j = 0; j < lista.length; j++) dados[k++] = lista[j];
        }

        return dados;
    }
}
