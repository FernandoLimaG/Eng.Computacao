package estrutura.arvore.abp;

import auxiliar.Auxiliar;
import estrutura.interfaces.RemocaoPorValor;

import java.util.Scanner;

public class Abp<T extends Comparable<T>> implements RemocaoPorValor<T>
{
    private int n;
    private No<T> raiz;

    public Abp () { this.raiz = null; }

    // --[[ ===== Métodos Privados ===== ]]--
    // 1. Inserir
    private No<T> inserir (T elemento, No<T> no) {
        if (no == null) no = new No<>(elemento);
        else {
            int cmp = elemento.compareTo(no.elemento);
            if (cmp < 0) no.esq = inserir(elemento,no.esq);
            else if (cmp > 0) no.dir = inserir(elemento,no.dir);
            else throw new IllegalArgumentException ("Duplicatas não são permitidas");
        }
        return no;
    }

    // 2. Remover
    private No<T> remover (T elemento, No<T> no) {
        if (no == null) throw new RuntimeException("Elemento não encontrado na estrutura");
           
        int cmp = elemento.compareTo(no.elemento);
        if (cmp < 0) no.esq = remover(elemento,no.esq);
        else if (cmp > 0) no.dir = remover(elemento,no.dir);
        else {
            if (no.esq == null) no = no.dir;
            else if (no.dir == null) no = no.esq;
            else {
                No<T> maior = no.esq;

                while (maior.dir != null) maior = maior.dir;

                no.elemento = maior.elemento;
                no.esq = remover(maior.elemento,no.esq);
            }
        }
        return no;
    }

    // 3. Pesquisar
    private Boolean pesquisar (T elemento, No<T> no) {
        Boolean resp;
        if (no == null) resp = false;
        else {
            int cmp = elemento.compareTo(no.elemento);
            if (cmp == 0) resp = true;
            else if (cmp < 0) resp = pesquisar (elemento,no.esq);
            else resp = pesquisar (elemento,no.dir);
        }
        return resp;
    }
    
    // 4. Caminhamentos
    //  4.1 Em Ordem
    private void emOrdem (No<T> no) {
        if (no != null) {
            emOrdem(no.esq);
            System.out.print(no.elemento + " ");
            emOrdem(no.dir);
        }
    }

    //  4.2 Em Ordem
    private void preOrdem (No<T> no) {
        if (no != null) {
            System.out.print(no.elemento + " ");
            preOrdem(no.esq);
            preOrdem(no.dir);
        }
    }

    //  4.3 Em Ordem
    private void posOrdem (No<T> no) {
        if (no != null) {
            posOrdem(no.esq);
            posOrdem(no.dir);
            System.out.print(no.elemento + " ");
        }
    }

    private int getDados (No<T> no, T[] dados, int i) {
        if (no != null) {
            dados[i++] = no.elemento;
            i = getDados(no.esq,dados,i);
            i = getDados(no.dir,dados,i);
        }
        return i;
    }
    
    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) { 
        this.raiz = inserir (elemento,raiz); 
        this.n++;
    }

    @Override
    public T remover (T elemento) {
        this.raiz = remover(elemento,this.raiz);
        this.n--;
        return elemento;
    }

    @Override
    public Boolean pesquisar (T elemento) { return pesquisar (elemento,raiz); }

    @Override
    public void imprimir () {
            System.out.println("===== Árvore ABP =====");

            System.out.print("Em Ordem: [ ");
            emOrdem(raiz);
            System.out.println("]");

            System.out.print("Pré Ordem: [ ");
            preOrdem(raiz);
            System.out.println("]");

            System.out.print("Pós Ordem: [ ");
            posOrdem(raiz);
            System.out.println("]");
    }

    @Override
    @SuppressWarnings("unchecked")
    public T[] getDados () {
        T[] dados = (T[]) new Comparable<?>[n];
        getDados(raiz,dados,0);
        return dados;
    }
}
