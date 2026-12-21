package estrutura.flexivel;

import estrutura.interfaces.OperacoesLista;

public class Lista<T extends Comparable<T>> implements OperacoesLista<T>
{
    private int n;
    private Celula<T> primeiro;
    private Celula<T> ultimo;

    public Lista () {
        this.n = 0;
        this.primeiro = new Celula<>();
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

        ultimo.prox = new Celula<>(elemento);
        ultimo = ultimo.prox;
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
            Celula<T> i = primeiro;

            for (int j = 0; j < pos; j++)
                i = i.prox;

            Celula<T> novo = new Celula<>(elemento);

            novo.prox = i.prox;
            i.prox = novo;

            this.n++;
        }
    }

    // 2. Remoções
    //  2.1 Remover Fim
    @Override
    public T remover () {
        return removerPos(n-1);
    }

    //  2.1.1 Remover parametrizado - Aplicação tabela hash
    public T remover (T elemento) {
        T out = null;
        Celula<T> i = primeiro;

        while (i.prox != null && !i.prox.elemento.equals(elemento)) i = i.prox;

        if (i.prox != null) {
            Celula<T> tmp = i.prox;
            out = tmp.elemento;
            i.prox = tmp.prox;

            if (tmp == ultimo) ultimo = i;
               
            tmp.prox = null;
            this.n--;
        }

        return out;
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

        Celula<T> i = primeiro;

        for (int j = 0; j < pos; j++)
            i = i.prox;

        Celula<T> tmp = i.prox;
        T elemento = tmp.elemento;

        i.prox = tmp.prox;

        if (tmp == ultimo)
            ultimo = i;

        tmp.prox = null;
        this.n--;

        return elemento;
    }

    // 3. Pesquisar
    @Override
    public Boolean pesquisar (T elemento) {
        Boolean resp = false;

        for (Celula<T> i = primeiro.prox; i != null && !resp; i = i.prox) {
            if (i.elemento.equals(elemento)) resp = true;
        }

        return resp;
    }

    // 4. Imprimir
    @Override
    public void imprimir () { imprimir(true); }

    public void imprimir (boolean cabecalho) {
        if (cabecalho) {
            System.out.println("===== Lista Flexível =====");
            System.out.print("Lista: ");
        }

        System.out.print("[");

        for (Celula<T> i = primeiro.prox; i != null; i = i.prox)
            System.out.printf("%s%s",i.elemento,(i.prox != null ? ", " : ""));

        System.out.println("]");
    }

    @Override
    @SuppressWarnings("unchecked")
    public T[] getDados () {
        int j = 0;
        T[] dados = (T[]) new Comparable<?>[n];

        for (Celula<T> i = primeiro.prox; i != null; i = i.prox) dados[j++] = i.elemento;

        return dados;
    }
}
