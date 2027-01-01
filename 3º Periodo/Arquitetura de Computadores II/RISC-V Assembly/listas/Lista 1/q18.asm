.data
# Input
askL:   .asciz  "Número de linhas da matriz: "
askC:   .asciz  "Número de colunas da matriz: "
askM:   .asciz  "º Elemento: "

# Output
sum:    .asciz  "Somatório total: "
auxL:   .asciz  "ª linha: "
auxC:   .asciz  "ª coluna: "
sumLC:  .asciz  "Somatório "

# Auxiliar e Formatação
fim:    .asciz  "FIM DO PROGRAMA\n"
iniL:   .asciz  "| "
endL:   .asciz  "|\n"
dnewl:  .asciz  "\n\n"
fillM:  .asciz  "\n===== Preencher a Matriz =====\n"
sum_t:  .asciz  "--[[ TOTAL ]]--\n"
sum_l:  .asciz  "--[[ LINHAS ]]--\n"
sum_c:  .asciz  "--[[ COLUNAS ]]--\n"
resp:   .asciz  "===== Matriz Gerada =====\n"
sum_tui:.asciz  "===== Somatórios =====\n"

# Erros
lc_err: .asciz  "Capacidade inválida!\nValor deve ser MAIOR que 0 (zero)\n\n"

.text
.globl main
main:
    # ========== Dados ==========
    # Registradores 's':
    #  - s0: Linhas
    #  - s1: Colunas
    #  - s2: Tamanho total (Linhas * Colunas)
    #  - s3: Ponteiro para Heap
    #  - s4: Somatorio total

    # --[[ TUI: Entrada de Dados ]]--
    la  a0,askL
    li  a7,4
    ecall

    li  a7,5
    ecall

    blez a0,in_err

    mv  s0,a0

    la  a0,askC
    li  a7,4
    ecall

    li  a7,5
    ecall

    blez a0,in_err

    mv  s1,a0

    # Tamanho da matriz (LINHA * COLUNA)
    mul s2,s0,s1

    # Alocação da heap
    slli a0,s2,2
    li  a7,9
    ecall
    mv  s3,a0   # Endereço de início da heap

    # Preencher matriz + soma dos elementos
    jal ra,fill_m

    # Somatório linha

    # --[[ TUI: Saída de Dados ]]--
    la  a0,resp
    li  a7,4
    ecall

    # Impressão da matriz
    jal ra,print_m

    # --[[ TUI: Somatórios ]]--
    la  a0,sum_tui
    li  a7,4
    ecall

    # 1. Somatório TOTAL
    la  a0,sum_t
    li  a7,4
    ecall

    la  a0,sum
    li  a7,4
    ecall

    mv  a0,s4
    li  a7,1
    ecall

    la  a0,dnewl
    li  a7,4
    ecall

    # 2. Somatório das linhas
    la  a0,sum_l
    li  a7,4
    ecall

    mv  t1,s3
    li  t4,1
    mv  t5,s0
    jal ra,somatorio_lin

    # 3. Somatório das colunas
    la  a0,sum_c
    li  a7,4
    ecall

    mv  t1,s3
    li  t4,1
    slli t5,s1,2
    mv  t6,s1
    jal ra,somatorio_col

    j   end

in_err:
    la  a0,lc_err
    li  a7,4
    ecall

    j   main

fill_m:
    la  a0,fillM
    li  a7,4
    ecall

    # Preencher matriz em bloco contínuo de memória (MAT as VEC)
    mv  t0,x0
    mv  t1,s3
    mv  t2,x0   # Temp: Armazenar somatório das entradas

loop_fill:
    beq t0,s2,end_loop

    addi a0,t0,1
    li  a7,1
    ecall

    la  a0,askM
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(t1)

    add t2,t2,a0

    addi t0,t0,1
    addi t1,t1,4

    j   loop_fill

end_loop:
    # Mover somatório para o registrador final
    mv  s4,t2

    li  a0,'\n' 
    li  a7,11
    ecall

    ret

print_m:
    mv  t0,x0
    mv  t1,x0
    mv  t2,s3

loop_i:
    beq t0,s0,end_i

    la  a0,iniL
    li  a7,4
    ecall

loop_j:
    beq t1,s1,end_j

    lw  a0,0(t2)
    li  a7,1
    ecall

    li  a0,' ' 
    li  a7,11
    ecall

    addi t1,t1,1
    addi t2,t2,4

    j   loop_j

end_j:
    la  a0,endL
    li  a7,4
    ecall

    mv  t1,x0

    addi t0,t0,1

    j   loop_i

end_i:
    li  a0,'\n' 
    li  a7,11
    ecall

    ret

somatorio_lin:
    beqz t5,end_lin

soma_linha:
    # t0: iterador
    # t1: ponteiro heap
    # t2: elemento na heap
    # t3: somatorio temporário
    # t4: id linha (1ª, 2ª, ... , Nª)
    mv  t0,x0
    mv  t3,x0

loop_linha:
    beq t0,s1,end_linha

    lw  t2,0(t1)
    add t3,t3,t2

    addi t0,t0,1
    addi t1,t1,4

    j   loop_linha

end_linha:
    la  a0,sumLC
    li  a7,4
    ecall

    mv  a0,t4
    li  a7,1
    ecall

    la  a0,auxL
    li  a7,4
    ecall

    mv  a0,t3
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    addi t4,t4,1
    addi t5,t5,-1

    j   somatorio_lin

end_lin:
    li  a0,'\n' 
    li  a7,11
    ecall

    ret

somatorio_col:
    beqz t6,end_scol

    mv  a2,t1

soma_col:
    # t0: iterador
    # t1: ponteiro heap
    # t2: elemento na heap
    # t3: somatorio temporário
    # t4: id coluna (1ª, 2ª, ... , Nª)
    # t5: bytes salto
    mv  a1,x0
    mv  t0,x0
    mv  t3,x0

loop_col:
    beq t0,s0,end_col

    lw  t2,0(t1)
    add t3,t3,t2

    add t1,t1,t5
    addi t0,t0,1

    j   loop_col

end_col:
    la  a0,sumLC
    li  a7,4
    ecall

    mv  a0,t4
    li  a7,1
    ecall

    la  a0,auxC
    li  a7,4
    ecall

    mv  a0,t3
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    addi t4,t4,1
    addi t6,t6,-1

    addi t1,a2,4

    j   somatorio_col

end_scol:
    li  a0,'\n' 
    li  a7,11
    ecall
    
    ret

end:
    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
