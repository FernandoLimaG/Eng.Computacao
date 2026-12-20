package estrutura.interfaces;

public interface OperacoesLista<T> extends RemocaoSequencial<T>
{
    void inserirInicio (T elemento);
    void inserirPos (T elemento, int pos);

    T removerInicio ();
    T removerPos (int pos);
}
