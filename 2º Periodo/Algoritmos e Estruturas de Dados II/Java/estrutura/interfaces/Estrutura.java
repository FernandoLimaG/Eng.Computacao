package estrutura.interfaces;

public interface Estrutura <T>
{
    void inserir (T elemento);
    Boolean pesquisar (T elemento);
    void imprimir ();
    String toString ();
}
