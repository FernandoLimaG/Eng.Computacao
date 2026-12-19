package estrutura.arvore.trie;

class No
{
    // Hash Trie: ENDEREÇAMENTO DIRETO -> 256 bits [0:255]
    private final int HASH = 256;

    private char elemento;
    private boolean folha;
    private No[] filhos;

    public No (char elemento) {
        this.elemento = elemento;
        this.folha = false;
        this.filhos = new No[HASH];
    }

    public No () { this('\0'); }

    // --Getters
    public char getElemento () { return this.elemento; }
    public boolean getFolha () { return this.folha; }
    public No getFilho (char elemento) { return filhos[elemento]; }
    public int getHash () { return this.HASH; }

    // --Setters
    public void setFilho (No filho) { this.filhos[filho.elemento] = filho; }
    public void setFolha (boolean folha) { this.folha = folha; }
}
