# Q20) Integração de Menu, leitura, impressão, loops, procedimentos, stack e heap.
.data
# TUI
op:     .asciz  "1 - Inserir elemento\n2 - Imprimir elemento\n3 - Ordenar elemento\n4 - Buscar elemento\n5 - Calcular estatísticas\n0 - Encerrar\nEscolha: "

# Input
tam:    .asciz  "Quantidade de elemento para inserir: "
askn:   .asciz  "º elemento: "
askx:   .asciz  "Elemento para buscar: "

# Output
sum:    .asciz  "Somatório dos elementos: "
med:    .asciz  "Média inteira dos elementos: "
big:    .asciz  "Maior elemento: "
low:    .asciz  "Menor elemento: "
indx:   .asciz  "Índice de ocorrência (-1 caso não exista): "

# Auxiliares e Formatação
fim:    .asciz  "FIM DO PROGRAMA\n"
menu:   .asciz  "===== MENU PRINCIPAL =====\n"
newp:   .asciz  "\n\n"
iniv:   .asciz  "Entradas: ["
endv:   .asciz  "]\n"
spcv:   .asciz  ", "
okord:  .asciz  "Ordenação realizada com sucesso!\n"

# Erros
in_err: .asciz  "Opção inválida, tente novamente\n\n"
cap_err:.asciz  "Capacidade inválida - Digite um valor MAIOR que 0 (zero)\n\n"

.text
.globl main
main:
    # ===== TABELA =====
    #   s0: N
    #   s1: Ponteiro para Heap (N entradas do usuário)
    #   s2: Somatório
    #   s3: Média (inteira)
    #   s4: Maior elemento
    #   s5: Menor elemento

# --[[ ========== TUI: Interface interativa do usuário ========== ]]--
    # a0: Opção do usuário - integer
    la  a0,menu
    li  a7,4
    ecall

    la  a0,op
    jal ra,ler_int
    mv  t0,a0

    li  a0,'\n' 
    li  a7,11
    ecall

    mv  a0,t0

    # 0. Sair
    beq a0,x0,end

    # 1. Ler quantidade de inteiros + alocar e preencher heap
    li  t0,1
    beq a0,t0,op1

    # 2. Imprimir entradas
    li  t0,2
    beq a0,t0,op2

    # 3. Ordenação ascendente dos elementos na heap - Bubble Sort
    li  t0,3
    beq a0,t0,op3

    # 4. Busca de valor alvo 'X' + impressão de 1º índice de ocorrência ou '0' caso não exista
    li  t0,4
    beq a0,t0,op4

    # 5. Soma, Média, Maior e Menor elemento
    li  t0,5
    beq a0,t0,op5

    # Opção inválida: input < 0 || input > 5
    la  a0,in_err
    jal ra,invalida

    j   main

# --[[ ERR: Erro de entrada (usuário) ]]--
invalida:
    li  a7,4
    ecall

    ret

# --[[ AUX: Leitura de Inteiros ]]--
ler_int:
    # Print mensagem
    li  a7,4
    ecall

    # Ler entrada
    li  a7,5
    ecall

    ret

op1:
    # Aquisição do valor de N (quantidade de elementos)
    la  a0,tam
    jal ra,ler_int
    mv  s0,a0

    # Alocação da HEAP - s1: Ponteiro para novo bloco**.
    li  a7,9
    ecall
    mv  s1,a0

    # Iteradores e ponteiros para loop
    mv  t0,x0
    mv  t1,s1

    #   **: Cada nova alocação na heap onde não há gerenciamento de memória configura 
    #       ==== "MEMORY LEAK" ==== já que o bloco anterior permanece ocupando espaço.
    #       Da mesma forma, mover o ponteiro s1 para para novo bloco configura 
    #       ==== "PERDA DE REFERÊNCIA" ==== para o bloco previamente utilizado.
    #   ---------------------------------------------------------------------------------
    #   Implementar posteriormente gerência de memória para a heap.
    #   Atualmente vamos aceitar a ocupação inútil da heap para desenvolvimento.

fill_heap:
    beq t0,s0,end_op

    addi a0,t0,1
    li  a7,1
    ecall

    la  a0,askn
    jal ra,ler_int
    sw  a0,0(t1)

    addi t0,t0,1
    addi t1,t1,4

    j   fill_heap

# --[[ Impressão dos elementos ]]--
op2:
    mv  t0,x0
    mv  t1,s1

    la  a0,iniv
    li  a7,4
    ecall

loop_print:
    lw  a0,0(t1)
    li  a7,1
    ecall

    addi t0,t0,1
    addi t1,t1,4

    beq t0,s0,end_print

    la  a0,spcv
    li  a7,4
    ecall

    j   loop_print

end_print:
    la  a0,endv
    li  a7,4
    ecall

    j   end_op

# --[[ Ordenação: Bubble Sort ]]--
op3:
    li  t0,0
    addi t2,s0,-1

loop_i:
    bge t0,t2,end_i

    li  t1,0
    sub t3,t2,t0
    mv  t4,s1

loop_j:
    bge  t1,t3,end_j

    lw  t5,0(t4)
    lw  t6,4(t4)

    ble  t5,t6,iterar

    sw  t6,0(t4)
    sw  t5,4(t4)

iterar:
    addi t1,t1,1
    addi t4,t4,4

    j   loop_j

end_j:
    addi t0,t0,1

    j   loop_i

end_i:
    # TUI: Aviso de ordenação concluída com sucesso
    la  a0,okord
    li  a7,4
    ecall

    j   end_op

# --[[ Busca Linear ]]--
op4:
    # Solicitar alvo de busca
    la  a0,askx
    jal ra,ler_int

    mv  t0,x0
    mv  t1,s1
    mv  t2,a0
    li  t3,-1   # Arbitrado como falso em estado inicial (flag: -1 p/ index inválido)

loop_busca:
    beq t0,s0,end_loop
    
    lw  a0,0(t1)

    beq a0,t2,achou

    addi t0,t0,1
    addi t1,t1,4

    j   loop_busca

achou:
    mv  t3,t0

end_loop:
    la  a0,indx
    li  a7,4
    ecall

    mv  a0,t3
    li  a7,1
    ecall

    j   end_op

op5:
    mv  t0,x0
    mv  t1,s1

    # a1: soma
    # a2: menor
    # a3: maior
    mv  a1,x0
    lw  a2,0(t1)
    lw  a3,0(t1)

loop_op5:
    beq t0,s0,end_op5

    lw  t2,0(t1)
    add a1,a1,t2

    blt t2,a2,troca_menor

pos_menor:
    bgt t2,a3,troca_maior

iterar_op5:
    addi t0,t0,1
    addi t1,t1,4

    j   loop_op5

troca_menor:
    mv  a2,t2

    j   pos_menor

troca_maior:
    mv  a3,t2

    j   iterar_op5

end_op5:
    mv  s2,a1
    div s3,a1,s0
    mv  s4,a2
    mv  s5,a3

    la  a0,sum
    li  a7,4
    ecall

    mv  a0,s2
    li  a7,1
    ecall 

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,med
    li  a7,4 
    ecall

    mv  a0,s3
    li  a7,1 
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,low
    li  a7,4 
    ecall

    mv  a0,s4
    li  a7,1 
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,big
    li  a7,4 
    ecall

    mv  a0,s5
    li  a7,1 
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    j   end_op

# --[[ Iteração Loop ]]--
#   [INOP]: Aplicar regra de endereçamento na stack corretamente depois
loop_it:
    addi t0,t0,1
    addi t1,t1,4

    ret

# --[[ Retorno loop: TUI ]]-- 
end_op:
    li  a0,'\n' 
    li  a7,11
    ecall

    # Retorna para o menu
    j   main

end:
    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
