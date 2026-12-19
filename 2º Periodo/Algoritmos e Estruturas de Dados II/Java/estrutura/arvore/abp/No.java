package estrutura.arvore.abp;

class No<T>
{
    protected T elemento;
    protected No<T> esq;
    protected No<T> dir;

    public No (T elemento) {
        this.elemento = elemento;
        this.esq = this.dir = null;
    }
}
