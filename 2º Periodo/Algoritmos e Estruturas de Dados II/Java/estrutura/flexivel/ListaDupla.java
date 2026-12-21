package estrutura.flexivel;

import estrutura.interfaces.OperacoesLista;

public class ListaDupla<T extends Comparable<T>> implements OperacoesLista<T>
{
    private int n;
    private CelulaDupla<T> primeiro;
    private CelulaDupla<T> ultimo;

    public ListaDupla () {
        this.n = 0;
        this.primeiro = new CelulaDupla<>();
        this.ultimo = this.primeiro;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private boolean isEmpty() { return this.primeiro == this.ultimo; }

    // --[[ ===== Métodos Públicos ===== ]]--
    // 1. Inserções
    //  1.1 Inserir Fim
    @Override
    public void inserir (T elemento) {
        if (elemento == null) throw new IllegalArgumentException("Elemento inválido");

        CelulaDupla<T> novo = new CelulaDupla<>(elemento);

        novo.ant = ultimo;
        ultimo.prox = novo;
        ultimo = novo;

        this.n++;
    }

    //  1.2 Inserir Início
    @Override
    public void inserirInicio (T elemento) {
        inserirPos(elemento,0);
    }

    //  1.3 Inserir Posição
    @Override
    public void inserirPos (T elemento, int pos) {
        if (pos < 0 || pos > n) throw new IllegalArgumentException("Posição inválida");
        if (elemento == null) throw new IllegalArgumentException("Elemento inválido");

        if (pos == n) inserir(elemento);
        else {
            CelulaDupla<T> i = primeiro;

            for (int j = 0; j < pos; j++)
                i = i.prox;

            CelulaDupla<T> novo = new CelulaDupla<>(elemento);

            novo.ant = i;
            novo.prox = i.prox;

            i.prox.ant = novo;
            i.prox = novo;

            this.n++;
        }
    }

    // 2. Remoções
    //  2.1 Remover Fim
    @Override
    public T remover () {
        if (isEmpty()) throw new RuntimeException("Lista vazia");

        T elemento = ultimo.elemento;

        CelulaDupla<T> tmp = ultimo;

        ultimo = ultimo.ant;
        ultimo.prox = null;

        tmp.ant = null;
        this.n--;

        return elemento;
    }

    //  2.2 Remover Início
    @Override
    public T removerInicio () {
        return removerPos(0);
    }

    //  2.3 Remover Posição
    @Override
    public T removerPos (int pos) {
        if (isEmpty()) throw new RuntimeException("Lista vazia");
        if (pos < 0 || pos >= n) throw new IllegalArgumentException("Posição inválida");

        T elemento;

        if (pos == n-1) elemento = remover();
        else {
            CelulaDupla<T> i = primeiro.prox;

            for (int j = 0; j < pos; j++)
                i = i.prox;

            elemento = i.elemento;

            i.ant.prox = i.prox;
            i.prox.ant = i.ant;

            i.ant = i.prox = null;

            this.n--;
        }

        return elemento;
    }

    // 3. Pesquisar
    @Override
    public Boolean pesquisar (T elemento) {
        Boolean resp = false;

        for (CelulaDupla<T> i = primeiro.prox; i != null && !resp; i = i.prox) {
            if (i.elemento.equals(elemento)) resp = true;
        }

        return resp;
    }

    // 4. Imprimir
    @Override
    public void imprimir () {
        System.out.println("===== Lista Duplamente Encadeada =====");
        System.out.print("Lista: [");

        for (CelulaDupla<T> i = primeiro.prox; i != null; i = i.prox)
            System.out.printf("%s%s",i.elemento,(i.prox != null ? ", " : ""));

        System.out.println("]");
    }

    @Override
    @SuppressWarnings("unchecked")
    public T[] getDados () {
        T[] dados = (T[]) new Comparable<?>[n];

        int j = 0;
        for (CelulaDupla<T> i = primeiro.prox; i != null; i = i.prox) dados[j++] = i.elemento;

        return dados;
    }
}
