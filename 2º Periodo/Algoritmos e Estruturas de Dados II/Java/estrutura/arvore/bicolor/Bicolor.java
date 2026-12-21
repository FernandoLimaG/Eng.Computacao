package estrutura.arvore.bicolor;

import estrutura.interfaces.RemocaoPorValor;

// Implementação Rubro-Negra: Left-Leaning Red-Black Tree (LLRB)
public class Bicolor<T extends Comparable<T>> implements RemocaoPorValor<T>
{
    private int n;
    private No<T> raiz;
    private static final boolean VERMELHO = true;
    private static final boolean PRETO = false;

    public Bicolor () { 
        this.n = 0;
        this.raiz = null;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    // Métodos Auxiliares
    private boolean vermelho (No<T> no) {
        return no != null && no.cor == VERMELHO;
    }

    private void trocarCores (No<T> no) {
        no.cor = !no.cor;
        no.esq.cor = !no.esq.cor;
        no.dir.cor = !no.dir.cor;
    }

    // 1. Rotações
    //  1.1 Rotação Esquerda
    private No<T> rotacaoEsq (No<T> no) {
        No<T> novo = no.dir;

        no.dir = novo.esq;
        novo.esq = no;

        novo.cor = no.cor;
        no.cor = VERMELHO;

        return novo;
    }

    //  1.2 Rotação Direita
    private No<T> rotacaoDir (No<T> no) {
        No<T> novo = no.esq;

        no.esq = novo.dir;
        novo.dir = no;

        novo.cor = no.cor;
        no.cor = VERMELHO;

        return novo;
    }

    // 2. Balancear
    private No<T> balancear (No<T> no) {
        if (vermelho(no.dir))
            no = rotacaoEsq(no);

        if (vermelho(no.esq) && vermelho(no.esq.esq))
            no = rotacaoDir(no);

        if (vermelho(no.esq) && vermelho(no.dir))
            trocarCores(no);

        return no;
    }

    // 3. Métodos Auxiliares de Remoção
    //  3.1 Mover Vermelho para Esquerda
    private No<T> moverVermelhoEsq (No<T> no) {
        trocarCores(no);

        if (vermelho(no.dir.esq)) {
            no.dir = rotacaoDir(no.dir);
            no = rotacaoEsq(no);
            trocarCores(no);
        }

        return no;
    }

    //  3.2 Mover Vermelho para Direita
    private No<T> moverVermelhoDir (No<T> no) {
        trocarCores(no);

        if (vermelho(no.esq.esq)) {
            no = rotacaoDir(no);
            trocarCores(no);
        }

        return no;
    }

    //  3.3 Pesquisar Menor Elemento
    private No<T> menor (No<T> no) {
        while (no.esq != null)
            no = no.esq;

        return no;
    }

    //  3.4 Remover Menor Elemento
    private No<T> removerMenor (No<T> no) {
        if (no.esq == null) no = null;
        else {
            if (!vermelho(no.esq) && !vermelho(no.esq.esq))
                no = moverVermelhoEsq(no);

            no.esq = removerMenor(no.esq);
            no = balancear(no);
        }

        return no;
    }

    // 4. Inserir
    private No<T> inserir (T elemento, No<T> no) {
        if (no == null) no = new No<>(elemento);
        else {
            int cmp = elemento.compareTo(no.elemento);

            if (cmp < 0) no.esq = inserir(elemento,no.esq);
            else if (cmp > 0) no.dir = inserir(elemento,no.dir);
            else throw new IllegalArgumentException("Duplicatas não são permitidas");

            if (vermelho(no.dir) && !vermelho(no.esq))
                no = rotacaoEsq(no);

            if (vermelho(no.esq) && vermelho(no.esq.esq))
                no = rotacaoDir(no);

            if (vermelho(no.esq) && vermelho(no.dir))
                trocarCores(no);
        }

        return no;
    }

    // 5. Remover
    private No<T> remover (T elemento, No<T> no) {
        if (elemento.compareTo(no.elemento) < 0) {
            if (!vermelho(no.esq) && !vermelho(no.esq.esq))
                no = moverVermelhoEsq(no);

            no.esq = remover(elemento,no.esq);
        }
        else {
            if (vermelho(no.esq))
                no = rotacaoDir(no);

            if (elemento.compareTo(no.elemento) == 0 && no.dir == null)
                no = null;
            else {
                if (!vermelho(no.dir) && !vermelho(no.dir.esq))
                    no = moverVermelhoDir(no);

                if (elemento.compareTo(no.elemento) == 0) {
                    No<T> menor = menor(no.dir);

                    no.elemento = menor.elemento;
                    no.dir = removerMenor(no.dir);
                }
                else no.dir = remover(elemento,no.dir);
            }
        }

        if (no != null)
            no = balancear(no);

        return no;
    }

    // 6. Pesquisar
    private Boolean pesquisar (T elemento, No<T> no) {
        Boolean resp;

        if (no == null) resp = false;
        else {
            int cmp = elemento.compareTo(no.elemento);

            if (cmp == 0) resp = true;
            else if (cmp < 0) resp = pesquisar(elemento,no.esq);
            else resp = pesquisar(elemento,no.dir);
        }

        return resp;
    }

    // 7. Caminhamentos
    //  7.1 Em Ordem
    private void emOrdem (No<T> no) {
        if (no != null) {
            emOrdem(no.esq);
            System.out.print(no.elemento + " ");
            emOrdem(no.dir);
        }
    }

    //  7.2 Pré Ordem
    private void preOrdem (No<T> no) {
        if (no != null) {
            System.out.print(no.elemento + " ");
            preOrdem(no.esq);
            preOrdem(no.dir);
        }
    }

    //  7.3 Pós Ordem
    private void posOrdem (No<T> no) {
        if (no != null) {
            posOrdem(no.esq);
            posOrdem(no.dir);
            System.out.print(no.elemento + " ");
        }
    }

    //  8 GetDados() pré-ordem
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
        if (elemento == null) throw new RuntimeException("Elemento inválido");

        this.raiz = inserir(elemento,raiz);
        this.raiz.cor = PRETO;
        this.n++;
    }

    @Override
    public T remover (T elemento) {
        if (elemento == null) throw new RuntimeException("Elemento inválido");

        if (!pesquisar(elemento)) throw new RuntimeException("Elemento não encontrado na estrutura");

        if (!vermelho(raiz.esq) && !vermelho(raiz.dir)) raiz.cor = VERMELHO;

        this.raiz = remover(elemento,raiz);

        if (raiz != null) raiz.cor = PRETO;

        this.n--;

        return elemento;
    }

    @Override
    public Boolean pesquisar (T elemento) {
        return elemento != null && pesquisar(elemento,raiz);
    }

    @Override
    public void imprimir () {
        System.out.println("===== Árvore Bicolor =====");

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
