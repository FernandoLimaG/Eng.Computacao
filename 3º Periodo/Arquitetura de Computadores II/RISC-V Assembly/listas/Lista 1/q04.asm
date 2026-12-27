# 4) Operações Sequenciais
.data
askN:   .asciz  "Digite um numero inteiro positivo: "
resp:   .asciz  "===== RESPOSTAS =====\n"
outA:   .asciz  "A) Somatório Total: "
outB:   .asciz  "B) Somatório Pares: "
outC:   .asciz  "C) Somatório Ímpares: "
outD:   .asciz  "D) Quantidade de múltiplos de 3: "
end:    .asciz  "FIM DO PROGRAMA\n"
err_in: .asciz  "Entrada inválida, tente novamente\n\n"

# Auxiliares e formatos
dnewl:  .asciz  "\n\n"

.text
.globl main
main:
    # ===== Tabela Consulta =====
    # 1. s0 = N (user entry)
    # 2. s1 = Soma total 1 a N
    # 3. s2 = Soma par 1 a N
    # 4. s3 = Soma ímpar 1 a N
    # 5. t0 = iterador 0 <-> N

    la  a0,askN
    li  a7,4
    ecall

    li  a7,5
    ecall

    # ===== Validação de entrada =====
    # SE:
    #   1. N < 0, imprime erro e retorna main
    #   2. N > 0, continua execução normal
    blez a0,erro

    # Execução normal
    li  s1,0
    li  s2,0
    li  s3,0
    mv  s0,a0

    # Iteradores e auxiliares
    mv  t0,a0
    li  t1,1

    j   a

erro:
    la  a0,err_in
    li  a7,4
    ecall

    j   main

a:
    beqz t0,fim_a

    add  s1,s1,t1
    addi t0,t0,-1
    addi t1,t1,1

    j   a

fim_a:
    # Salvar somatório 'A'
    mv  t0,s0
    li  t1,1
    li  t2,2

b_c:
    beqz t0,fim_bc

    rem t3,t1,t2

    bgtz t3,impar
    beqz t3,par

par:
    add s2,s2,t1
    addi t0,t0,-1
    addi t1,t1,1

    j   b_c

impar:
    add s3,s3,t1
    addi t0,t0,-1
    addi t1,t1,1

    j   b_c

fim_bc:
    mv  t0,s0
    li  t1,1
    li  t2,3

d:
    beqz t0,fim

    rem t3,t1,t2

    beqz t3,multiplo

    addi t0,t0,-1
    addi t1,t1,1

    j   d

multiplo:
    addi s4,s4,1
    addi t0,t0,-1
    addi t1,t1,1

    j   d

fim:
    # Impressão de Resultados
    la  a0,dnewl
    li  a7,4
    ecall

    la  a0,resp
    li  a7,4
    ecall

    la  a0,outA
    li  a7,4
    ecall

    mv  a0,s1
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,outB
    li  a7,4
    ecall

    mv  a0,s2
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,outC
    li  a7,4
    ecall

    mv  a0,s3
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,outD
    li  a7,4
    ecall

    mv  a0,s4
    li  a7,1
    ecall

    la  a0,dnewl
    li  a7,4
    ecall

    la  a0,end
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
