package estrutura.arvore.arvore234;

import estrutura.interfaces.RemocaoPorValor;

public class Arvore234<T extends Comparable<T>> implements RemocaoPorValor<T>
{
    private int n;
    private No<T> raiz;

    public Arvore234 () {
        this.n = 0;
        this.raiz = null;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    // Métodos Auxiliares
    private int posicao (T elemento, No<T> no) {
        int i = 0;

        while (i < no.n && elemento.compareTo(no.elementos[i]) > 0)
            i++;

        return i;
    }

    private T menor (No<T> no) {
        while (!no.folha)
            no = no.filhos[0];

        return no.elementos[0];
    }

    private T maior (No<T> no) {
        while (!no.folha)
            no = no.filhos[no.n];

        return no.elementos[no.n-1];
    }

    // 1. Dividir (Split)
    private void dividir (No<T> no, int i) {
        No<T> filho = no.filhos[i];
        No<T> novo = new No<>(filho.folha);

        T meio = filho.elementos[1];

        novo.elementos[0] = filho.elementos[2];
        novo.n = 1;

        if (!filho.folha) {
            novo.filhos[0] = filho.filhos[2];
            novo.filhos[1] = filho.filhos[3];

            filho.filhos[2] = null;
            filho.filhos[3] = null;
        }

        filho.elementos[1] = null;
        filho.elementos[2] = null;
        filho.n = 1;

        for (int j = no.n; j > i; j--)
            no.filhos[j+1] = no.filhos[j];

        no.filhos[i+1] = novo;

        for (int j = no.n-1; j >= i; j--)
            no.elementos[j+1] = no.elementos[j];

        no.elementos[i] = meio;
        no.n++;
    }

    // 2. Fundir (Merge)
    private void fundir (No<T> no, int i) {
        No<T> esq = no.filhos[i];
        No<T> dir = no.filhos[i+1];

        int n = esq.n;

        esq.elementos[n] = no.elementos[i];

        for (int j = 0; j < dir.n; j++)
            esq.elementos[n+1+j] = dir.elementos[j];

        if (!esq.folha) {
            for (int j = 0; j <= dir.n; j++)
                esq.filhos[n+1+j] = dir.filhos[j];
        }

        esq.n += dir.n + 1;

        for (int j = i; j < no.n-1; j++)
            no.elementos[j] = no.elementos[j+1];

        for (int j = i+1; j < no.n; j++)
            no.filhos[j] = no.filhos[j+1];

        no.elementos[no.n-1] = null;
        no.filhos[no.n] = null;
        no.n--;
    }

    // 3. Redistribuições
    //  3.1 Redistribuir a partir do irmão Esquerdo
    private void redistribuirEsq (No<T> no, int i) {
        No<T> filho = no.filhos[i];
        No<T> irmao = no.filhos[i-1];

        for (int j = filho.n-1; j >= 0; j--)
            filho.elementos[j+1] = filho.elementos[j];

        if (!filho.folha) {
            for (int j = filho.n; j >= 0; j--)
                filho.filhos[j+1] = filho.filhos[j];

            filho.filhos[0] = irmao.filhos[irmao.n];
            irmao.filhos[irmao.n] = null;
        }

        filho.elementos[0] = no.elementos[i-1];
        no.elementos[i-1] = irmao.elementos[irmao.n-1];

        irmao.elementos[irmao.n-1] = null;

        filho.n++;
        irmao.n--;
    }

    //  3.2 Redistribuir a partir do irmão Direito
    private void redistribuirDir (No<T> no, int i) {
        No<T> filho = no.filhos[i];
        No<T> irmao = no.filhos[i+1];

        filho.elementos[filho.n] = no.elementos[i];

        if (!filho.folha) {
            filho.filhos[filho.n+1] = irmao.filhos[0];

            for (int j = 0; j < irmao.n; j++)
                irmao.filhos[j] = irmao.filhos[j+1];

            irmao.filhos[irmao.n] = null;
        }

        no.elementos[i] = irmao.elementos[0];

        for (int j = 0; j < irmao.n-1; j++)
            irmao.elementos[j] = irmao.elementos[j+1];

        irmao.elementos[irmao.n-1] = null;

        filho.n++;
        irmao.n--;
    }

    // 4. Inserir
    private void inserir (T elemento, No<T> no) {
        int i = posicao(elemento,no);

        if (no.folha) {
            for (int j = no.n-1; j >= i; j--)
                no.elementos[j+1] = no.elementos[j];

            no.elementos[i] = elemento;
            no.n++;
        }
        else {
            if (no.filhos[i].n == 3) {
                dividir(no,i);

                if (elemento.compareTo(no.elementos[i]) > 0)
                    i++;
            }

            inserir(elemento,no.filhos[i]);
        }
    }

    // 5. Remover
    private void remover (T elemento, No<T> no) {
        int i = posicao(elemento,no);

        if (i < no.n && elemento.compareTo(no.elementos[i]) == 0) {
            if (no.folha) {
                for (int j = i; j < no.n-1; j++)
                    no.elementos[j] = no.elementos[j+1];

                no.elementos[no.n-1] = null;
                no.n--;
            }
            else if (no.filhos[i].n > 1) {
                T maior = maior(no.filhos[i]);

                no.elementos[i] = maior;
                remover(maior,no.filhos[i]);
            }
            else if (no.filhos[i+1].n > 1) {
                T menor = menor(no.filhos[i+1]);

                no.elementos[i] = menor;
                remover(menor,no.filhos[i+1]);
            }
            else {
                fundir(no,i);
                remover(elemento,no.filhos[i]);
            }
        }
        else {
            if (no.folha)
                throw new RuntimeException("Elemento não encontrado na estrutura");

            if (no.filhos[i].n == 1) {
                if (i > 0 && no.filhos[i-1].n > 1)
                    redistribuirEsq(no,i);

                else if (i < no.n && no.filhos[i+1].n > 1)
                    redistribuirDir(no,i);

                else if (i < no.n)
                    fundir(no,i);

                else {
                    fundir(no,i-1);
                    i--;
                }
            }

            remover(elemento,no.filhos[i]);
        }
    }

    // 6. Pesquisar
    private Boolean pesquisar (T elemento, No<T> no) {
        Boolean resp;

        if (no == null) resp = false;
        else {
            int i = posicao(elemento,no);

            if (i < no.n && elemento.compareTo(no.elementos[i]) == 0)
                resp = true;
            else if (no.folha)
                resp = false;
            else
                resp = pesquisar(elemento,no.filhos[i]);
        }

        return resp;
    }

    // 7. Caminhamentos
    //  7.1 Em Ordem
    private void emOrdem (No<T> no) {
        if (no != null) {
            for (int i = 0; i < no.n; i++) {
                emOrdem(no.filhos[i]);
                System.out.print(no.elementos[i] + " ");
            }

            emOrdem(no.filhos[no.n]);
        }
    }

    //  7.2 Pré Ordem
    private void preOrdem (No<T> no) {
        if (no != null) {
            for (int i = 0; i < no.n; i++)
                System.out.print(no.elementos[i] + " ");

            for (int i = 0; i <= no.n; i++)
                preOrdem(no.filhos[i]);
        }
    }

    //  7.3 Pós Ordem
    private void posOrdem (No<T> no) {
        if (no != null) {
            for (int i = 0; i <= no.n; i++)
                posOrdem(no.filhos[i]);

            for (int i = 0; i < no.n; i++)
                System.out.print(no.elementos[i] + " ");
        }
    }

    //  8 getDados() pré-Ordem
    private int getDados (No<T> no, T[] dados, int i) {
        if (no != null) {
            for (int j = 0; j < no.n; j++)
                dados[i++] = no.elementos[j];

            for (int j = 0; j <= no.n; j++)
                i = getDados(no.filhos[j],dados,i);
        }

        return i;
    }

    // --[[ ===== Métodos Públicos ===== ]]--
    @Override
    public void inserir (T elemento) {
        if (elemento == null)
            throw new RuntimeException("Elemento inválido");

        if (pesquisar(elemento))
            throw new IllegalArgumentException("Duplicatas não são permitidas");

        if (raiz == null) raiz = new No<>();

        if (raiz.n == 3) {
            No<T> novo = new No<>(false);

            novo.filhos[0] = raiz;

            dividir(novo,0);

            this.raiz = novo;
        }

        inserir(elemento,raiz);
        this.n++;
    }

    @Override
    public T remover (T elemento) {
        if (elemento == null)
            throw new RuntimeException("Elemento inválido");

        if (!pesquisar(elemento))
            throw new RuntimeException("Elemento não encontrado na estrutura");

        remover(elemento,raiz);

        if (raiz.n == 0) {
            if (raiz.folha) raiz = null;
            else raiz = raiz.filhos[0];
        }

        this.n--;

        return elemento;
    }

    @Override
    public Boolean pesquisar (T elemento) {
        return elemento != null && pesquisar(elemento,raiz);
    }

    @Override
    public void imprimir () {
        System.out.println("===== Árvore 2-3-4 =====");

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
