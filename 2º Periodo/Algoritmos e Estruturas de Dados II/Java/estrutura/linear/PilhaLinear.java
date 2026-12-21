package estrutura.linear;

import estrutura.interfaces.RemocaoSequencial;

import java.util.Arrays;

public class PilhaLinear<T extends Comparable <T>> implements RemocaoSequencial<T>
{
    private T[] pilha;
    final int cap;
    int n;

    @SuppressWarnings("unchecked")
    public PilhaLinear (int cap) {
        if (cap <= 2) throw new IllegalArgumentException ("Capacidade inválida");

        this.n = 0;
        this.cap = cap;
        this.pilha = (T[]) new Comparable<?>[cap];
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private boolean isEmpty() { return this.n == 0; }
    private boolean isFull() { return this.n == this.cap; }

    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) {
        if (isFull()) throw new RuntimeException ("Stack Overflow");
        this.pilha[n++] = elemento;
    }

    @Override
    public T remover () {
        if (isEmpty()) throw new RuntimeException ("Stack Underflow");
        return this.pilha[--n];
    }

    @Override
    public Boolean pesquisar (T elemento) {
        Boolean resp = false;
        if (!isEmpty()) {
            for (int i = 0; i < this.n && !resp; i++) {
                if (elemento.equals(pilha[i])) resp = true;
            }
        }
        return resp;
    }

    @Override
    public void imprimir () {
        System.out.println("===== Pilha Linear =====");
        System.out.print("Pilha: [");
        for (int i = n-1; i >= 0; i--) System.out.printf("%s%s",pilha[i],(i > 0 ? ", " : ""));
        System.out.println("]");
    }

    @Override
    public T[] getDados () {
        return Arrays.copyOf(pilha,n);
    }
}
