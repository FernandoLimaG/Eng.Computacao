package estrutura.linear;

import estrutura.interfaces.RemocaoSequencial;

import java.util.Arrays;

public class FilaCircular<T extends Comparable<T>> implements RemocaoSequencial<T>
{
    private T[] fila;
    private final int cap;
    private int n;
    private int primeiro, ultimo;

    @SuppressWarnings("unchecked")
    public FilaCircular (int cap) {
        if (cap <= 2) throw new IllegalArgumentException("Capacidade inválida");

        this.n = 0;
        this.cap = cap;
        this.primeiro = this.ultimo = 0;
        this.fila = (T[]) new Comparable<?>[cap];
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private boolean isFull() { return n == cap; }
    private boolean isEmpty() { return this.n == 0; }

    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) {
        if (elemento == null) throw new IllegalArgumentException("Elemento inválido");
        if (isFull()) throw new RuntimeException ("Queue Overflow");

        this.fila[ultimo] = elemento;
        this.ultimo = (ultimo + 1) % cap;
        this.n++;
    }

    @Override
    public T remover () {
        if (isEmpty()) throw new RuntimeException("Queue Underflow");

        T elemento = this.fila[primeiro];
        this.primeiro = (primeiro + 1) % cap;
        this.n--;
        return elemento;
    }

    @Override
    public Boolean pesquisar (T elemento) {
        Boolean resp = false;

        if (!isEmpty()) {
            for (int i = 0; i < this.n && !resp; i++) {
                if (fila[i].equals(elemento)) resp = true;
            }
        }

        return resp;
    }

    @Override
    public void imprimir () {
        System.out.println("===== Fila Linear =====");
        System.out.print("Fila: [");
        for (int i = 0; i < n; i++) System.out.printf("%s%s",fila[i],(i < n-1 ? ", " : ""));
        System.out.println("]");
    }

    // 5. Retorna Cópia dos dados internos 
    //  - Mantém segurança para dados não serem passíveis de modificação externa.
    @Override
    public T[] getDados () {
        return Arrays.copyOf(fila,n);
    }
}
