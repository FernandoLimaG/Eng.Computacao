package estrutura.arvore.trie;

import estrutura.interfaces.RemocaoPorValor;

public class Trie implements RemocaoPorValor<String>
{
    private int n;
    private No raiz;

    public Trie () {
        this.n = 0;
        this.raiz = new No();
    }

    // --[[ ===== Métodos Públicos ===== ]]--
    // 1. Inserir
    @Override
    public void inserir (String elemento) {
        if (elemento == null || elemento.isEmpty()) throw new RuntimeException("Elemento inválido");

        inserir(elemento,0,this.raiz);
        this.n++;
    }

    // 2. Remover
    @Override
    public String remover (String elemento) {
        if (elemento == null || elemento.isEmpty()) throw new RuntimeException("Elemento inválido");

        String out = remover(elemento,0,this.raiz);
        this.n--;

        return out;
    }

    // 3. Pesquisar
    @Override
    public Boolean pesquisar (String elemento) {
        boolean resp = false;

        if (elemento != null && !elemento.isEmpty())
            resp = pesquisar(elemento,0,this.raiz);

        return resp;
    }

    // 4. Imprimir
    @Override
    public void imprimir () {
        System.out.println("===== Árvore TRIE =====");
        imprimir("",this.raiz);
    }

    // 5. getDados()
    @Override
    public String[] getDados () {
        String[] dados = new String[n];

        getDados("",raiz,dados,0);

        return dados;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    private void inserir (String elemento, int i, No no) {
        int len = elemento.length();
        char c = elemento.charAt(i);
        No filho = no.getFilho(c);

        if (filho == null) {
            filho = new No(c);
            no.setFilho(filho);
        }

        if (i == len - 1) {
            if (filho.getFolha())
                throw new RuntimeException("Erro de inserção: Duplicatas não são permitidas");

            filho.setFolha(true);
        }
        else inserir(elemento,i+1,filho);
    }

    private String remover (String elemento, int i, No no) {
        String resp;
        int len = elemento.length();
        char c = elemento.charAt(i);
        No filho = no.getFilho(c);

        if (filho == null)
            throw new RuntimeException("Elemento não encontrado na estrutura");

        if (i == len - 1) {
            if (!filho.getFolha())
                throw new RuntimeException("Elemento não encontrado na estrutura");

            // Remoção lógica, preservando os nós e prefixos existentes
            filho.setFolha(false);
            resp = elemento;
        }
        else resp = remover(elemento,i+1,filho);

        return resp;
    }

    private Boolean pesquisar (String elemento, int i, No no) {
        boolean resp;
        int len = elemento.length();
        char c = elemento.charAt(i);
        No filho = no.getFilho(c);

        if (filho == null) resp = false;
        else if (i == len - 1) resp = filho.getFolha();
        else resp = pesquisar(elemento,i+1,filho);

        return resp;
    }

    private void imprimir (String s, No no) {
        if (no.getFolha()) System.out.println(s);

        for (int i = 0; i < no.getHash(); i++) {
            No filho = no.getFilho((char) i);

            if (filho != null)
                imprimir(s+filho.getElemento(),filho);
        }
    }

    private int getDados (String s, No no, String[] dados, int i) {
        if (no.getFolha())
            dados[i++] = s;

        for (int j = 0; j < no.getHash(); j++) {
            No filho = no.getFilho((char) j);

            if (filho != null)
                i = getDados(s+filho.getElemento(),filho,dados,i);
        }

        return i;
    }
}
