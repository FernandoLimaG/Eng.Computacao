# Q10: Operações com Matrizes Quadradas
.data
# Matriz [3x3]
m_lin:  .word   0
m_col:  .word   0
tamM:   .word   3

# Input
askM:   .asciz  "Elemento para inserir: "

# Output
resp:   .asciz  "\n===== RESPOSTAS ======\n"
outM:   .asciz  "M[3x3]:\n"
outD:   .asciz  "Diagonal principal: "
sumL:   .asciz  "Somatório dos elementos de cada linha:\n"
outL:   .asciz  "ª linha: "
sumDs:  .asciz  "Somatório diagonal secundária: "

# Formatação e auxiliares
l_wall: .asciz  "| "
cur_lin:.asciz  "ª linha:\n--------\n"
dnewl:  .asciz  "\n\n"
fim:    .asciz  "FIM DO PROGRAMA\n"

.text
.globl main
main:
    # ===== TABELA DE CONSULTA =====
    # 1. reg s
    #   1.1. s0: Tamanho linha e coluna
    #   1.2. s1: Bytes total para pilha
    #   1.3. s2: Ponteiro para sp + 0
    #   1.4. s3: Soma diagonal secundária
    #   1.4. s4: Maior elemento da matriz
    #
    # 2. reg t
    #   2.1. t0: Iterador = 0
    #   2.2. t1: Macro = usado em call | Mini = definido no método
    #   2.3. t2: Ponteiro para sp + 0


    la  t0,tamM
    lw  t0,0(t0)
    mv  s0,t0

    mul t0,t0,t0
    li  t2,4
    mul t0,t0,t2
    mv  s1,t0
    neg t0,t0

    # Alocar pilha
    add sp,sp,t0

    li  t0,0
    mv  t2,sp
    mv  s2,sp

    li  s3,0

    # Coleta de dados: Preencher matriz
    call fill_mat

    # Cálculos: Soma Digonal secundaria + Soma Linha separada
    #call sum_diagonal_secundaria
    #call sum_lin

    # Impressão TUI: Seção de respostas
    la  a0,resp
    li  a7,4
    ecall

    # Imprimir matriz
    la  a0,outM
    li  a7,4
    ecall
    call print_mat

    # Imprimir diagonal principal
    la  a0,outD
    li  a7,4
    ecall
    call print_diagonal

    # Imprimir somatório de cada linha
    la  a0,sumL
    li  a7,4
    ecall
    call sum_lin

    j   end

fill_mat:
    # Matriz como vetor: mat_v[0..(lin*col)-1]
    mv  t1,s0
    mul t1,t1,t1

    # Melhoria visual TUI: Apresentar linha atual para preenchimento
    li  t5,1
    li  t6,0

fill_loop:
    beq t0,t1,end_fill

    beq t6,s0,add_lin

    # Impressão organizada:
    #   1. Indicador de linha
    mv  a0,t5
    li  a7,1
    ecall

    la  a0,cur_lin
    li  a7,4
    ecall

    #   2. Solicitar entrada
    la  a0,askM
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(t2)

    #   3. Separados visual durante salto de linha
    #la  a0,dnewl
    li  a0,'\n' 
    li  a7,11
    ecall

    addi t0,t0,1
    addi t2,t2,4
    addi t6,t6,1

    j   fill_loop

add_lin:
    addi t5,t5,1
    li   t6,0

    j    fill_loop

end_fill:
    li  t0,0
    mv  t2,sp
    ret

soma_diagonal_secundaria:
    sub  t4,t1,s0
    bgt  t3,t4,print_mat_elemento

    lw   t4,0(t2)
    add  s3,s3,t4

    addi t4,s0,-1
    add  t3,t3,t4

    j    print_mat_elemento

print_mat:
    mv  t1,s0
    mul t1,t1,t1

    # Cálculo soma diagonal secundária
    mv  t3,s0
    addi t3,t3,-1   # Primeira posição da diagonal
    li  t6,0

    la  a0,l_wall
    li  a7,4
    ecall

loop_print:
    beq t0,t1,end_print

    beq t6,s0,quebra_linha

    beq t3,t0,soma_diagonal_secundaria

print_mat_elemento:
    lw  a0,0(t2)
    li  a7,1
    ecall

    li  a0,' ' 
    li  a7,11
    ecall

    addi t0,t0,1
    addi t2,t2,4
    addi t6,t6,1

    j   loop_print

quebra_linha:
    li  t6,0

    li  a0,'|' 
    li  a7,11
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,l_wall
    li  a7,4
    ecall

    j   loop_print

end_print:
    li  a0,'|' 
    li  a7,11
    ecall

    la  a0,dnewl
    li  a7,4
    ecall

    li  t0,0
    mv  t2,sp

    ret

print_diagonal:
    mv  t1,s0
    mul t1,t1,t1
    li  t3,0

    la  a0,l_wall
    li  a7,4
    ecall

loop_print_diagonal:
    beq t0,t1,fim_diagonal

    beq t3,t0,print_elemento

    addi t0,t0,1
    addi t2,t2,4

    j   loop_print_diagonal

print_elemento:
    lw  a0,0(t2)
    li  a7,1
    ecall

    li  a0,' ' 
    li  a7,11
    ecall

    addi t4,s0,1

    add  t3,t3,t4
    addi t0,t0,1
    addi t2,t2,4

    j   loop_print_diagonal

fim_diagonal:
    li  t0,0
    mv  t2,sp

    li  a0,'|' 
    li  a7,11
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    ret

sum_lin:
    li  t0,0
    mv  t2,sp

loop_lin:
    beq t0,s0,fim_sum_lin

    li  t1,0
    li  t3,0

loop_col:
    beq t1,s0,print_sum_lin

    lw  t4,0(t2)
    add t3,t3,t4

    addi t1,t1,1
    addi t2,t2,4

    j   loop_col

print_sum_lin:
    # Imprimir número da linha
    addi a0,t0,1
    li   a7,1
    ecall

    la  a0,outL
    li  a7,4
    ecall

    # Imprimir somatório da linha
    mv  a0,t3
    li  a7,1
    ecall

    li  a0,'\n'
    li  a7,11
    ecall

    addi t0,t0,1

    j   loop_lin

fim_sum_lin:
    li  t0,0
    mv  t2,sp

    ret

end:
    # Desalocar pilha
    add sp,sp,s1

    # Impressão da soma da diagonal secundária
    la  a0,sumDs
    li  a7,4
    ecall

    mv  a0,s3
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    # FIM
    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
