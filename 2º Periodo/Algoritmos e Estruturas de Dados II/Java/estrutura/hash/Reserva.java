package estrutura.hash;

import estrutura.interfaces.RemocaoPorValor;

public class Reserva implements RemocaoPorValor<String>
{
    private int principal;
    private int reserva;
    private int n;
    private String[] tabela;

    public Reserva (int principal, int reserva) {
        if (principal < 3 || reserva < 2) throw new IllegalArgumentException ("Erro de instância: Valores para definição de tabela inválidos");

        this.principal = principal;
        this.reserva = reserva;
        this.tabela = new String[(principal + reserva)];
        this.n = 0;
    }

    private int hash (String s) {
        int soma = 0;
        for (int i = 0; i < s.length(); i++) soma += s.charAt(i);
        return soma % this.principal;
    }

    private boolean isFull () { return n == principal + reserva; }
    private boolean isEmpty () { return n == 0; }
    private boolean isPosLivre (int i) { return this.tabela[i] == null; }
    private boolean validar (String s) { return !s.isEmpty() && s != null; }

    @Override
    public void inserir (String str) {
        if (!validar(str)) throw new IllegalArgumentException ("Parâmetro de inserção inválido");
        if (isFull()) throw new RuntimeException ("Tabela cheia - Overflow");


        int pos = hash (str);

        if (isPosLivre(pos)) {
            this.tabela[pos] = str;
            n++;
        } else {
            for (int i = 0; i < this.reserva; i++) {
                pos = this.principal + i;
                if (isPosLivre(pos)) {
                    this.tabela[pos] = str;
                    n++;
                    break;
                }
            }
        }
    }

    public String remover (String str) {
        String out = null;
        int pos = hash(str);

        if (tabela[pos] != null && str.equals(tabela[pos])) {
            out = str;
            tabela[pos] = null;
            n--;
        } else {
            for (int i = 0; i < (principal + reserva) && out == null; i++) {
                pos = principal + i;
                if (tabela[pos] != null && str.equals(tabela[pos])) {
                    out = str;
                    tabela[pos] = null;
                    n--;
                }
            }
        }

        return out;
    }

    @Override
    public Boolean pesquisar (String str) {
        if (!validar(str)) throw new IllegalArgumentException ("Parâmetro de inserção inválido");
        if (isFull()) throw new RuntimeException ("Tabela cheia - Overflow");

        int pos = hash(str);
        Boolean resp = false;

        if (tabela[pos] != null && str.equals(tabela[pos])) resp = true;
        else {
            for (int i = 0; i < (principal + reserva) && !resp; i++) {
                pos = principal + i;
                if (tabela[pos] != null && str.equals(tabela[pos])) resp = true;
            }
        }

        return resp;
    }

    @Override 
    public void imprimir () {
        System.out.println("===== Tabela Hash: Reserva =====");
        if (isEmpty()) System.out.println("Tabela vazia");
        else {
            for (int i = 0; i < (principal + reserva); i++) {
                System.out.printf("%02dº \t  %-11s  %9s\n", i+1, (tabela[i] == null ? " --- " : tabela[i]), (i < principal ? "PRINCIPAL" : "RESERVA"));
                if (i < (reserva + principal) - 1) System.out.println("--------------------------------");
            }
            System.out.println("================================");
        }
    }

    @Override
    public String[] getDados () {
        int j = 0;
        String[] dados = new String[n];

        for (int i = 0; i < tabela.length; i++) {
            if (tabela[i] != null) dados[j++] = tabela[i];
        }

        return dados;
    }
}
