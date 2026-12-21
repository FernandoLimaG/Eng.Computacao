package estrutura.linear;

import estrutura.interfaces.RemocaoSequencial;

import java.util.Arrays;

public class FilaLinear<T extends Comparable<T>> implements RemocaoSequencial<T>
{
    private T[] fila;
    final int cap;
    int n;

    @SuppressWarnings("unchecked")
    public FilaLinear (int cap) {
        if (cap <= 2) throw new IllegalArgumentException("Capacidade inválida");

        this.n = 0;
        this.cap = cap;
        this.fila = (T[]) new Comparable<?>[cap];
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private boolean isEmpty() { return this.n == 0; }
    private boolean isFull() { return this.n == this.cap; }

    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) {
        if (isFull()) throw new RuntimeException("Queue Overflow");
        if (elemento == null) throw new IllegalArgumentException("Elemento inválido");

        this.fila[n++] = elemento;
    }

    @Override
    public T remover () {
        if (isEmpty()) throw new RuntimeException("Queue Underflow");

        T elemento = this.fila[0];

        for (int i = 0; i < n-1; i++)
            this.fila[i] = this.fila[i+1];

        this.fila[--n] = null;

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
