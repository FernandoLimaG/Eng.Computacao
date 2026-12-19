package estrutura.arvore.arvore234;

class No<T extends Comparable<T>>
{
    T[] elementos;
    No<T>[] filhos;
    int n;
    boolean folha;

    @SuppressWarnings("unchecked")
    public No (boolean folha) {
        this.elementos = (T[]) new Comparable<?>[3];
        this.filhos = (No<T>[]) new No<?>[4];
        this.n = 0;
        this.folha = folha;
    }

    public No () { this(true); }
}
