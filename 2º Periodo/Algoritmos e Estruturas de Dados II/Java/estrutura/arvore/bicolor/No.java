package estrutura.arvore.bicolor;

class No<T>
{
    T elemento;
    No<T> esq,dir;
    boolean cor;

    public No (T elemento) {
        this.elemento = elemento;
        this.esq = this.dir = null;
        this.cor = true;
    }
}
