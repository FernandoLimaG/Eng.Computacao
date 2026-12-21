package estrutura.arvore.avl;

import estrutura.interfaces.RemocaoPorValor;

public class Avl<T extends Comparable<T>> implements RemocaoPorValor<T>
{
    private int n;
    private No<T> raiz;

    public Avl () {
        this.n = 0;
        this.raiz = null;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    // Métodos Auxiliares
    private int nivel (No<T> no) {
        return (no == null) ? 0 : no.nivel;
    }

    private void atualizarNivel (No<T> no) {
        no.nivel = 1 + Math.max(nivel(no.esq),nivel(no.dir));
    }

    private int fator (No<T> no) {
        return nivel(no.dir) - nivel(no.esq);
    }

    // 1. Rotações
    //  1.1 Rotação Esquerda
    private No<T> rotacaoEsq (No<T> no) {
        No<T> novo = no.dir;

        no.dir = novo.esq;
        novo.esq = no;

        atualizarNivel(no);
        atualizarNivel(novo);

        return novo;
    }

    //  1.2 Rotação Direita
    private No<T> rotacaoDir (No<T> no) {
        No<T> novo = no.esq;

        no.esq = novo.dir;
        novo.dir = no;

        atualizarNivel(no);
        atualizarNivel(novo);

        return novo;
    }

    //  1.3 Rotação Esquerda-Direita
    private No<T> rotacaoEsqDir (No<T> no) {
        no.esq = rotacaoEsq(no.esq);
        return rotacaoDir(no);
    }

    //  1.4 Rotação Direita-Esquerda
    private No<T> rotacaoDirEsq (No<T> no) {
        no.dir = rotacaoDir(no.dir);
        return rotacaoEsq(no);
    }

    // 2. Balancear
    private No<T> balancear (No<T> no) {
        if (no != null) {
            atualizarNivel(no);
            int fb = fator(no);

            if (fb > 1) {
                if (fator(no.dir) < 0)
                    no = rotacaoDirEsq(no);
                else
                    no = rotacaoEsq(no);
            }
            else if (fb < -1) {
                if (fator(no.esq) > 0)
                    no = rotacaoEsqDir(no);
                else
                    no = rotacaoDir(no);
            }
        }

        return no;
    }

    // 3. Inserir
    private No<T> inserir (T elemento, No<T> no) {
        if (no == null) no = new No<>(elemento);
        else {
            int cmp = elemento.compareTo(no.elemento);

            if (cmp < 0) no.esq = inserir(elemento,no.esq);
            else if (cmp > 0) no.dir = inserir(elemento,no.dir);
            else throw new IllegalArgumentException("Duplicatas não são permitidas");
        }

        return balancear(no);
    }

    // 4. Remover
    private No<T> remover (T elemento, No<T> no) {
        if (no == null)
            throw new RuntimeException("Elemento não encontrado na estrutura");
        else {
            int cmp = elemento.compareTo(no.elemento);

            if (cmp < 0) no.esq = remover(elemento,no.esq);
            else if (cmp > 0) no.dir = remover(elemento,no.dir);
            else {
                if (no.esq == null) no = no.dir;
                else if (no.dir == null) no = no.esq;
                else {
                    No<T> maior = no.esq;

                    while (maior.dir != null)
                        maior = maior.dir;

                    no.elemento = maior.elemento;
                    no.esq = remover(maior.elemento,no.esq);
                }
            }
        }

        return balancear(no);
    }

    // 5. Pesquisar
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

    // 6. Caminhamentos
    //  6.1 Em Ordem
    private void emOrdem (No<T> no) {
        if (no != null) {
            emOrdem(no.esq);
            System.out.print(no.elemento + " ");
            emOrdem(no.dir);
        }
    }

    //  6.2 Pré Ordem
    private void preOrdem (No<T> no) {
        if (no != null) {
            System.out.print(no.elemento + " ");
            preOrdem(no.esq);
            preOrdem(no.dir);
        }
    }

    //  6.3 Pós Ordem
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
        if (elemento == null) throw new RuntimeException("Elemento inválido");

        this.raiz = inserir(elemento,raiz);
        this.n++;
    }

    @Override
    public T remover (T elemento) {
        if (elemento == null) throw new RuntimeException("Elemento inválido");

        this.raiz = remover(elemento,raiz);
        this.n--;

        return elemento;
    }

    @Override
    public Boolean pesquisar (T elemento) {
        return elemento != null && pesquisar(elemento,raiz);
    }

    @Override
    public void imprimir () {
        System.out.println("===== Árvore AVL =====");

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
