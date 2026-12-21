package estrutura.hash;

import estrutura.interfaces.RemocaoPorValor;

public class Rehash<T extends Comparable<T>> implements RemocaoPorValor<T>
{
    private int n;
    private int tam;
    private T[] tabela;

    @SuppressWarnings("unchecked")
    public Rehash (int tam) {
        if (tam < 3) throw new IllegalArgumentException("Erro de instância: Capacidade inválida");

        this.n = 0;
        this.tam = tam;
        this.tabela = (T[]) new Comparable<?>[tam];
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private long soma (T elemento) {
        String s = elemento.toString();
        long soma = 0;

        for (int i = 0; i < s.length(); i++)
            soma += s.charAt(i);

        return soma;
    }

    private int hash (T elemento) {
        return (int)(soma(elemento) % tam);
    }

    private int rehash (T elemento) {
        return (int)((soma(elemento)+1) % tam);
    }

    private boolean isPosLivre (int i) {
        return this.tabela[i] == null;
    }

    private boolean validar (T elemento) {
        return elemento != null && !elemento.toString().isEmpty();
    }

    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) {
        if (!validar(elemento)) throw new IllegalArgumentException("Parâmetro de inserção inválido");

        boolean add = false;
        int pos = hash(elemento);

        if (isPosLivre(pos)) {
            tabela[pos] = elemento;
            add = true;
        } else {
            pos = rehash(elemento);

            if (isPosLivre(pos)) {
                tabela[pos] = elemento;
                add = true;
            } else throw new RuntimeException("Colisão: Hash e Rehash ocupados");
        }

        if (add) this.n++;
    }

    @Override
    public T remover (T elemento) {
        if (!validar(elemento)) throw new IllegalArgumentException("Parâmetro de remoção inválido");

        T out = null;
        int pos = hash(elemento);

        if (elemento.equals(tabela[pos])) {
            out = tabela[pos];
            tabela[pos] = null;
        }
        else {
            pos = rehash(elemento);

            if (elemento.equals(tabela[pos])) {
                out = tabela[pos];
                tabela[pos] = null;
            }
        }

        if (out != null) this.n--;

        return out;
    }

    @Override
    public Boolean pesquisar (T elemento) {
        if (!validar(elemento)) throw new IllegalArgumentException("Parâmetro de pesquisa inválido");

        Boolean resp = false;
        int pos = hash(elemento);

        if (elemento.equals(tabela[pos])) resp = true;
        else {
            pos = rehash(elemento);

            if (elemento.equals(tabela[pos])) resp = true;
        }

        return resp;
    }

    @Override
    public void imprimir () {
        System.out.println("===== Tabela Hash: Rehash =====");

        for (int i = 0; i < tam; i++) {
            String tipo = "---";

            if (!isPosLivre(i))
                tipo = (hash(tabela[i]) == i ? "HASH" : "REHASH");

            System.out.printf("%02dº \t  %-11s  %6s\n",
                i+1,
                (isPosLivre(i) ? " --- " : tabela[i]),
                tipo);

            if (i < tam-1)
                System.out.println("--------------------------------");
        }

        System.out.println("================================");
    }

    @Override
    @SuppressWarnings("unchecked")
    public T[] getDados () {
        int j = 0;
        T[] dados = (T[]) new Comparable<?>[n];

        for (int i = 0; i < tam; i++) {
            if (tabela[i] != null) dados[j++] = tabela[i];
        }

        return dados;
    }
}
