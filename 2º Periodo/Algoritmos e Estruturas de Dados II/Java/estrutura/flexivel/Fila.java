package estrutura.flexivel;

import estrutura.interfaces.RemocaoSequencial;

public class Fila<T extends Comparable<T>> implements RemocaoSequencial<T>
{
    private int n;
    private Celula<T> primeiro;
    private Celula<T> ultimo;

    public Fila () {
        this.primeiro = new Celula<>();
        this.ultimo = this.primeiro;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private boolean isEmpty() { return this.primeiro == this.ultimo; }

    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) {
        if (elemento == null) throw new IllegalArgumentException("Elemento inválido");

        ultimo.prox = new Celula<>(elemento);
        ultimo = ultimo.prox;
        n++;
    }

    @Override
    public T remover () {
        if (isEmpty()) throw new RuntimeException("Queue Underflow");

        Celula<T> tmp = primeiro.prox;
        T elemento = tmp.elemento;

        primeiro.prox = tmp.prox;

        if (tmp == ultimo)
            ultimo = primeiro;

        tmp.prox = null;
        n--;

        return elemento;
    }

    @Override
    public Boolean pesquisar (T elemento) {
        Boolean resp = false;

        for (Celula<T> i = primeiro.prox; i != null && !resp; i = i.prox) {
            if (i.elemento.equals(elemento)) resp = true;
        }

        return resp;
    }

    @Override
    public void imprimir () {
        System.out.println("===== Fila Flexível =====");
        System.out.print("Fila: [");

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
