# Fatorial e Fibonacci
.data
askN:   .asciz  "Digite um número maior ou igual a 0 (zero): "
resp:   .asciz  "===== RESPOSTAS =====\n"
outA:   .asciz  "Fatorial: "
outB:   .asciz  "Fibonacci: "
outC:   .asciz  "Soma da sequência de Fibonacci: "
iniB:   .asciz  "Fibonacci: ["
endB:   .asciz  "]\n"
form:   .asciz  ", "
dnewl:  .asciz  "\n\n"
err_in: .asciz  "Entrada inválida, tente novamente\n\n"
end:    .asciz  "FIM DO PROGRAMA\n"

.text
.globl main
main:
    # ===== Tabela de Consulta =====
    #   s0: Valor do usuário
    #   s1: Letra 'A' - Fatorial
    #   s2: Letra 'C' - Fibonacci

    la  a0,askN
    li  a7,4
    ecall

    li  a7,5
    ecall

    # Validação de entrada
    bltz a0,erro

    # Funcionamento normal
    mv  s0,a0
    mv  t0,a0
    li  s1,1
    li  s2,1

    j   a

erro:
    la  a0,err_in
    li  a7,4
    ecall

    j   main

a:
    beqz t0,fim_a

    mul s1,s1,t0

    addi t0,t0,-1

    j   a

fim_a:
    li  a0,'\n' 
    li  a7,11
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

    mv  t0,s0
    li  t1,0
    li  t2,1
    add t3,t1,t2

    la  a0,iniB
    li  a7,4
    ecall

    li  a0,0
    li  a7,1
    ecall

    la  a0,form
    li  a7,4
    ecall

    li  a0,1
    li  a7,1
    ecall

    mv  t1,t2
    mv  t2,t3

    addi t0,t0,-2

    j   format

b:
    beqz t0,fim_b

    mv  a0,t3
    li  a7,1
    ecall

    addi t0,t0,-1

    add t3,t1,t2
    mv  t1,t2
    mv  t2,t3
    
    bgtz t0,format

    j   b

format:
    la  a0,form
    li  a7,4
    ecall

    j   b

fim_b:
    la  a0,endB
    li  a7,4
    ecall

    mv  t0,s0
    li  t1,0
    li  t2,1

    addi t0,t0,-2

c:
    beqz t0,fim

    add t3,t1,t2
    add s2,s2,t3

    mv  t1,t2
    mv  t2,t3

    addi t0,t0,-1

    j    c

fim:
    la  a0,outC
    li  a7,4
    ecall

    mv  a0,s2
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
