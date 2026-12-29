# Q13) Procedimento e Passagem de parâmetros
.data

# INPUT
askA:   .asciz  "Digite o valor de A: "
askB:   .asciz  "Digite o valor de B: "
askL:   .asciz  "1. Novas entradas\n0. Sair\nEscolha: "

# OUTPUT
sum:    .asciz  "Soma: "
pot:    .asciz  "Potência: "
big:    .asciz  "Maior elemento: "

# Fomatação e Auxiliares
fim:    .asciz  "FIM DO PROGRAMA\n"
ini:    .asciz  "===== Operações com Inteiros =====\n"
eql:    .asciz  "'A' e 'B' possuem mesmo valor!\n"
resp:   .asciz  "\n===== RESPOSTAS =====\n"
dnewl:  .asciz  "\n\n"

# Erros
l_err:  .asciz  "Opção inválida, tente novamente\n\n"

.text
.globl main
main:
    # ===== Dados =====
    #   s0: A [int]
    #   s1: B [int]

    # TUI
    la  a0,ini
    li  a7,4
    ecall

    # 1. Coleta dos inteiros
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s0,a0

    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s1,a0

    # 2. Chamada das funções + impressão do resultado por retorno
    la  a0,resp
    li  a7,4
    ecall

    # 2.1. Soma
    la  a0,sum
    li  a7,4
    ecall

    jal ra,soma
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    # 2.2. Potência
    # - Para preservar lógica do enunciado de jal, mesmo após impressão de mensagem
    #   de erro chamaremos funcão e coletaremos flag de erro no retorno
    la  a0,pot
    li  a7,4
    ecall

    jal ra,potencia
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    # 2.3. Maior elemento
    la  a0,big
    li  a7,4
    ecall

    jal ra,maior
    li  a7,1
    ecall

    la  a0,dnewl
    li  a7,4
    ecall

    # Loop TUI ou FIM
    li  t1,1

    la  a0,askL
    li  a7,4
    ecall

    li  a7,5
    ecall

    blt a0,x0,op_err
    bgt a0,t1,op_err
    beq a0,t1,repetir

    j   end

op_err:
    la  a0,l_err
    li  a7,4
    ecall

    j   end

repetir:
    li  a0,'\n' 
    li  a7,11
    ecall

    j   main

soma:
    add a0,s0,s1

    ret

maior:
    bgt s0,s1,a_maior
    blt s0,s1,b_maior

    la  a0,eql
    li  a7,4
    ecall

    mv  t0,s0

    j   op_end

a_maior:
    mv  t0,s0

    j   op_end

b_maior:
    mv  t0,s1

    j   op_end

potencia:
    # [ERRO]: Potência apenas para B >= 0
    ble s1,x0,invalido

    add t0,s0,x0
    add t1,s1,x0
    add t2,s0,x0
    addi t1,t1,-1

pot_loop:
    # Multiplicações sucessivas
    beq t1,x0,op_end

    mul t0,t0,t2

    addi t1,t1,-1

    j   pot_loop

op_end:
    # Atribuindo ao registrador de retorno valor da operação
    add a0,t0,x0

    ret

invalido:
    li  a0,-1

    ret

end:
    # FIM: TUI
    la  a0,fim
    li  a7,4
    ecall

    # Return 0
    li  a0,0
    li  a7,93
    ecall
