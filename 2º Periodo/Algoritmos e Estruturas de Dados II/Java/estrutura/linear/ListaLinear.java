package estrutura.linear;

import estrutura.interfaces.OperacoesLista;

import java.util.Arrays;

public class ListaLinear<T extends Comparable<T>> implements OperacoesLista<T>
{
    private T[] lista;
    final int cap;
    int n;

    @SuppressWarnings("unchecked")
    public ListaLinear (int cap) {
        if (cap <= 2) throw new IllegalArgumentException("Capacidade inválida");

        this.n = 0;
        this.cap = cap;
        this.lista = (T[]) new Comparable<?>[cap];
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private boolean isEmpty() { return this.n == 0; }
    private boolean isFull() { return this.n == this.cap; }

    // --[[ ===== Métodos Públicos ===== ]]--
    // 1. Inserções
    //  1.1 Inserir Fim
    @Override
    public void inserir (T elemento) {
        inserirPos(elemento,n);
    }

    //  1.2 Inserir Início
    @Override
    public void inserirInicio (T elemento) {
        inserirPos(elemento,0);
    }

    //  1.3 Inserir Posição
    @Override
    public void inserirPos (T elemento, int pos) {
        if (isFull()) throw new RuntimeException("Lista cheia");
        if (pos < 0 || pos > n) throw new IllegalArgumentException("Posição inválida");
        if (elemento == null) throw new IllegalArgumentException("Elemento inválido");

        for (int i = n; i > pos; i--)
            this.lista[i] = this.lista[i-1];

        this.lista[pos] = elemento;
        this.n++;
    }

    // 2. Remoções
    //  2.1 Remover Fim
    @Override
    public T remover () {
        return removerPos(n-1);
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

        T elemento = this.lista[pos];

        for (int i = pos; i < n-1; i++)
            this.lista[i] = this.lista[i+1];

        this.lista[--n] = null;

        return elemento;
    }

    // 3. Pesquisar
    @Override
    public Boolean pesquisar (T elemento) {
        Boolean resp = false;

        if (!isEmpty()) {
            for (int i = 0; i < this.n && !resp; i++) {
                if (lista[i].equals(elemento)) resp = true;
            }
        }

        return resp;
    }

    // 4. Imprimir
    @Override
    public void imprimir () {
        System.out.println("===== Lista Linear =====");
        System.out.print("Lista: [");
        for (int i = 0; i < n; i++) System.out.printf("%s%s",lista[i],(i < n-1 ? ", " : ""));
        System.out.println("]");
    }

    // 5. Retorna Cópia dos dados internos 
    //  - Mantém segurança para dados não serem passíveis de modificação externa.
    @Override
    public T[] getDados () {
        return Arrays.copyOf(lista,n);
    }
}
