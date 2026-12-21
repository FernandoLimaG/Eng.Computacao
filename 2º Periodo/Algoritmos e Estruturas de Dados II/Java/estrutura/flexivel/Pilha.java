package estrutura.flexivel;

import estrutura.interfaces.RemocaoSequencial;

public class Pilha<T extends Comparable<T>> implements RemocaoSequencial<T>
{
    private int n;
    private Celula<T> primeiro;
    private Celula<T> ultimo;

    public Pilha () {
        this.n = 0;
        this.primeiro = new Celula<>();
        this.ultimo = this.primeiro;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private boolean isEmpty() { return this.primeiro == this.ultimo; }

    private void imprimir (Celula<T> i) {
        if (i != null) {
            imprimir(i.prox);
            System.out.printf("%s%s",i.elemento,(i != primeiro.prox ? ", " : ""));
        }
    }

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
        if (isEmpty()) throw new RuntimeException("Stack Underflow");

        Celula<T> i = primeiro;

        while (i.prox != ultimo)
            i = i.prox;

        T elemento = ultimo.elemento;

        ultimo = i;
        ultimo.prox = null;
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
        System.out.println("===== Pilha Flexível =====");
        System.out.print("Pilha: [");
        imprimir(primeiro.prox);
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
