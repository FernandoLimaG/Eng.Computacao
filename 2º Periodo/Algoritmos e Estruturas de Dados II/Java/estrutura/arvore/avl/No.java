package estrutura.arvore.avl;

class No<T>
{
    T elemento;
    No<T> esq,dir;
    int nivel;

    public No (T elemento) {
        this.elemento = elemento;
        this.esq = this.dir = null;
        this.nivel = 1;
    }
}
