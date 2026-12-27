# Soma de inteiros
.data

# Seletor
prntOp: .asciz  "===== Seletor de Métodos =====\n"
askOp:  .asciz  "1. Soma\n2. Subtração\n3. Multiplicação\n4. Divisão (Quociente)\n5. Divisão (Resto)\n0. Sair\nEscolha: "

# Varíaveis de Operação
askA:   .asciz  "Primeiro elemento: "
askB:   .asciz  "Segundo elemento: "

# Respostas
resp:   .asciz  "Resposta: "

# Formatação e auxiliares
nline:  .asciz  "\n"
dnline: .asciz  "\n\n"
end:    .asciz  "FIM DO PROGRAMA\n"

# Erros
err_op: .asciz "Entrada inválida, tente novamente\n\n"
err_d:  .asciz "\nDivisão por zero encontrada!\nRetornando ao menu principal\n\n"

.text
.globl main
main:
    # Tabela de Dados (FIXOS) - [INOP]
    # -----------------------
    #     VAR    |   REG
    # -----------------------
    #      A     |    t0
    # -----------------------
    #      B     |    t1
    # -----------------------
    #     Resp   |    s0
    # -----------------------

    la  a0,prntOp
    li  a7,4
    ecall

    la  a0,askOp
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv t0,a0

    la  a0,nline
    li  a7,4
    ecall

    # 0. Sair
    beqz t0,fim

    # A
    li  t1,1
    beq t1,t0,soma

    # B
    li  t1,2
    beq t1,t0,subtracao
    
    # C
    li  t1,3
    beq t1,t0,multiplicacao
    
    # D
    li  t1,4
    beq t1,t0,quociente
    
    # E
    li  t1,5
    beq t1,t0,resto

    # Opção inválida
    la  a0,err_op
    li  a7,4
    ecall

    j   main

soma:
    # Realiza operação, imprime e retorna ao globl main
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t0,a0

    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t1,a0

    add s0,t0,t1

    j   print

subtracao:
    # Realiza operação, imprime e retorna ao globl main
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t0,a0

    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t1,a0

    sub s0,t0,t1

    j   print

multiplicacao:
    # Realiza operação, imprime e retorna ao globl main
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t0,a0

    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t1,a0

    mul s0,t0,t1

    j   print

quociente:
    # Realiza operação, imprime e retorna ao globl main
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t0,a0

    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t1,a0

    # Validar: Se B = 0 -> Retorna ao menu principal
    beqz t1,div_zero

    # Divisão válida
    div s0,t0,t1

    j   print

resto:
    # Realiza operação, imprime e retorna ao globl main
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t0,a0

    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t1,a0

    # Validar: Se B = 0 -> Retorna ao menu principal
    beqz t1,div_zero

    # Divisão válida
    rem s0,t0,t1

    j   print

print:
    la  a0,resp
    li  a7,4
    ecall

    mv  a0,s0
    li  a7,1
    ecall

    la  a0,dnline
    li  a7,4
    ecall

    j   main

div_zero:
    la  a0,err_d
    li  a7,4
    ecall

    j   main

fim:
    # FIM DO PROGRAMA -> saida return 0
    la  a0,end
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
