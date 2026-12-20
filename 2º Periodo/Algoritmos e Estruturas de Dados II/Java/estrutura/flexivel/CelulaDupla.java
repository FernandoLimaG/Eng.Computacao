package estrutura.flexivel;

class CelulaDupla<T>
{
    T elemento;
    CelulaDupla<T> ant,prox;

    public CelulaDupla (T elemento) {
        this.elemento = elemento;
        this.ant = this.prox = null;
    }

    public CelulaDupla () { this(null); }
}
