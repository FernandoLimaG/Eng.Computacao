package ordenacao;

import estrutura.interfaces.Estrutura;

public final class Ordenador
{
    private Ordenador () {}

    // --[[ ===== Métodos Públicos ===== ]]--
    // 1. Bubble Sort
    public static <T extends Comparable<T>> T[] bubbleSort (Estrutura<T> estrutura) {
        T[] vetor = estrutura.getDados();
        int n = vetor.length;

        for (int i = 0; i < n-1; i++) {
            for (int j = 0; j < n - i - 1; j++) {
                if (vetor[j].compareTo(vetor[j+1]) > 0) swap(vetor,j,j+1);
            }
        }

        return vetor;
    }

    // 2. Selection Sort
    public static <T extends Comparable<T>> T[] selectionSort (Estrutura<T> estrutura) {
        T[] vetor = estrutura.getDados();
        int n = vetor.length;

        for (int i = 0; i < n-1; i++) {
            int menor = i;
            for (int j = i+1; j < n; j++) {
                if (vetor[j].compareTo(vetor[menor]) < 0) menor = j;
            }

            if (menor != i) swap(vetor,i,menor);
        }

        return vetor;
    }

    // 3. Insertion Sort
    public static <T extends Comparable<T>> T[] insertionSort (Estrutura<T> estrutura) {
        T[] vetor = estrutura.getDados();
        int n = vetor.length;

        for (int i = 1; i < n; i++) {
            T tmp = vetor[i];
            int j = i-1;

            while (j >= 0 && vetor[j].compareTo(tmp) > 0) {
                vetor[j+1] = vetor[j];
                j--;
            }

            vetor[j+1] = tmp;
        }

        return vetor;
    }

    // 4. Merge Sort
    public static <T extends Comparable<T>> T[] mergeSort (Estrutura<T> estrutura) {
        T[] vetor = estrutura.getDados();
        T[] aux = vetor.clone();

        distribuir(vetor,aux,0,vetor.length-1);

        return vetor;
    }

    // 5. Heap Sort
    public static <T extends Comparable<T>> T[] heapSort (Estrutura<T> estrutura) {
        T[] vetor = estrutura.getDados();
        int n = vetor.length;

        construir(vetor,n);
        reconstruir(vetor,n);

        return vetor;
    }

    // 6. Quick Sort
    public static <T extends Comparable<T>> T[] quickSort (Estrutura<T> estrutura) {
        T[] vetor = estrutura.getDados();

        quickSort(vetor,0,vetor.length-1);

        return vetor;
    }

    // --[[ ===== Métodos Privados ===== ]]--
    // 1. Merge Sort
    //  1.1 Distribuir
    private static <T extends Comparable<T>> void distribuir (T[] vetor, T[] aux, int esq, int dir) {
        if (esq < dir) {
            int meio = esq + (dir-esq)/2;

            distribuir(vetor,aux,esq,meio);
            distribuir(vetor,aux,meio+1,dir);
            intercalar(vetor,aux,esq,meio,dir);
        }
    }

    //  1.2 Intercalar
    private static <T extends Comparable<T>> void intercalar (T[] vetor, T[] aux, int esq, int meio, int dir) {
        for (int i = esq; i <= dir; i++)
            aux[i] = vetor[i];

        int i = esq;
        int j = meio+1;
        int k = esq;

        while (i <= meio && j <= dir) {
            if (aux[i].compareTo(aux[j]) <= 0)
                vetor[k++] = aux[i++];
            else
                vetor[k++] = aux[j++];
        }

        while (i <= meio) vetor[k++] = aux[i++];
        while (j <= dir) vetor[k++] = aux[j++];
    }

    // 2. Heap Sort
    //  2.1 Heapify
    private static <T extends Comparable<T>> void heapify (T[] vetor, int n, int i) {
        int maior = i;
        int esq = 2*i+1;
        int dir = 2*i+2;

        if (esq < n && vetor[esq].compareTo(vetor[maior]) > 0)
            maior = esq;

        if (dir < n && vetor[dir].compareTo(vetor[maior]) > 0)
            maior = dir;

        if (maior != i) {
            swap(vetor,i,maior);
            heapify(vetor,n,maior);
        }
    }

    //  2.2 Construir
    private static <T extends Comparable<T>> void construir (T[] vetor, int n) {
        for (int i = n/2-1; i >= 0; i--)
            heapify(vetor,n,i);
    }

    //  2.3 Reconstruir
    private static <T extends Comparable<T>> void reconstruir (T[] vetor, int n) {
        for (int i = n-1; i > 0; i--) {
            swap(vetor,0,i);
            heapify(vetor,i,0);
        }
    }

    // 3. Quick Sort
    private static <T extends Comparable<T>> void quickSort (T[] vetor, int esq, int dir) {
        if (esq < dir) {
            int i = esq;
            int j = dir;
            T pivo = vetor[esq + (dir-esq)/2];

            while (i <= j) {
                while (vetor[i].compareTo(pivo) < 0) i++;
                while (vetor[j].compareTo(pivo) > 0) j--;

                if (i <= j) {
                    swap(vetor,i,j);
                    i++;
                    j--;
                }
            }

            if (esq < j) quickSort(vetor,esq,j);
            if (i < dir) quickSort(vetor,i,dir);
        }
    }

    // 4. Swap
    private static <T> void swap (T[] vetor, int i, int j) {
        T tmp = vetor[i];
        vetor[i] = vetor[j];
        vetor[j] = tmp;
    }
}
