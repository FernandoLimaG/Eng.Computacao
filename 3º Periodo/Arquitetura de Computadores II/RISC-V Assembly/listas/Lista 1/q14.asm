# Q14) Fatorial recursivo na Stack
.data
# TIPO (bytes)
int:    .word   4

# INPUT
askN:   .asciz  "Digite um número natural (inteiro positivo): "

# OUTPUT
out:    .asciz  "Fatorial: "
fim:    .asciz  "FIM DO PROGRAMA\n"
dnl:    .asciz  "\n\n"
err:    .asciz  "Erro: Entrada menor que zero! Entre valor inteiro MAIOR ou IGUAL a 0 (zero)\n\n"

.text
.globl main
main:
    # Ler N
    jal ra,ler_int

    mv  s0,a0
    
    # Entrada inválida - retorna main
    blt a0,x0,invalido

    # Calcular Fatorial + Impressão
    la  a0,out
    li  a7,4
    ecall

    # Reestabelecer a0 com valor de entrada do usuário
    add a0,s0,x0
    jal ra,fatorial
    li  a7,1
    ecall

    # FIM + return 0
    j   end

invalido:
    la  a0,err
    li  a7,4
    ecall

    j   main

ler_int:
    la  a0,askN
    li  a7,4
    ecall

    li  a7,5
    ecall

    ret

fatorial:
    # Empilhar (8 bits a cada chamada)
    addi sp,sp,-8
    sw  a0,0(sp)    # Resultado da chamada (n)
    sw  ra,4(sp)    # Endereço da chamada

    # Caso base: 0! = 1
    beqz a0,caso_base

    # Chamada recursiva
    addi a0,a0,-1
    jal ra,fatorial

    # Multiplicação
    lw  t0,0(sp)
    mul a0,a0,t0

    j   fim_fat

caso_base:
    li  a0,1

fim_fat:
    # Desempilhar
    lw  ra,4(sp)
    addi sp,sp,8

    ret

end:
    la  a0,dnl
    li  a7,4
    ecall

    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
