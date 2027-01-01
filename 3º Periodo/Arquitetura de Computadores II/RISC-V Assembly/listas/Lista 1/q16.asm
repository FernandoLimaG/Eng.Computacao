# Q16) Vetor dinâmico na heap
.data
# Input
askN:   .asciz  "Digite o tamanho do vetor: "
askV:   .asciz  "º elemento: "

# Output
outV:   .asciz  "Vetor: ["
endV:   .asciz  "]\n"
sum:    .asciz  "Somatório = "
med:    .asciz  "Média = "
big:    .asciz  "Maior = "
low:    .asciz  "Menor = "

# Auxiliares e formatação
fim:    .asciz  "FIM DO PROGRAMA\n"
resp:   .asciz  "\n===== Respostas =====\n"
dado:   .asciz  "===== Entrada de Dados =====\n"
spcV:   .asciz  ", "

.text
.globl main
main:
    # ===== REFERÊNCIA =====
    #   1. s0 = N
    #   2. s1 = Bytes heap
    #   3. s2 = Ponteiro para início da heap
    #   4. s3 = Soma
    #   5. s4 = Média
    #   6. s5 = Maior elemento
    #   7. s6 = Menor elemento

    la  a0,dado
    li  a7,4
    ecall

    la  a0,askN
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s0,a0

    # s1 = s0 * 4 (N * 4 bytes)
    slli s1,s0,2

    # a7 = 9 -> Alocação na heap
    mv  a0,s1
    li  a7,9
    ecall

    # Ponteiro pra heap
    mv  s2,a0

    # Preencher vetor
    call fill_v

    # Respostas
    j   respostas

fill_v:
    # t0 -> iterador
    # t1 -> somatório
    # t2 -> ponteiro heap
    add t0,x0,x0
    add t1,x0,x0
    add t2,s2,x0

fill_loop:
    beq t0,s0,fim_loop

    addi a0,t0,1
    li  a7,1
    ecall

    la  a0,askV
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(t2)

    add t1,t1,a0

    addi t0,t0,1
    addi t2,t2,4

    j   fill_loop

fim_loop:
    mv  s3,t1
    div s4,s3,s0

    ret

print_v:
    # t0 -> iterador
    # t1 -> ponteiro heap
    # t2 -> maior elemento
    # t3 -> menor elemento
    add t0,x0,x0
    add t1,x0,s2
    lw  t2,0(t1)
    lw  t3,0(t1)

loop_print:
    lw  a0,0(t1)
    li  a7,1
    ecall

    bgt a0,t2,trocar
    blt a0,t3,trocar_menor

it_loop:
    addi t0,t0,1
    addi t1,t1,4

    beq t0,s0,end_print

    la  a0,spcV
    li  a7,4
    ecall

    j   loop_print

trocar:
    mv  t2,a0

    blt a0,t3,trocar_menor

    j   it_loop

trocar_menor:
    mv  t3,a0

    j   it_loop

end_print:
    # Salvar nos registradores finais maior e menor elemento
    mv  s5,t2
    mv  s6,t3

    la  a0,endV
    li  a7,4
    ecall

    ret

print_int:
    li  a7,4
    ecall

    mv  a0,t0
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    ret

respostas:
    la  a0,resp
    li  a7,4
    ecall

    # 1. Impressão do vetor
    la  a0,outV
    li  a7,4
    ecall

    call print_v

    # 2. Impressão do somatório
    la  a0,sum
    mv  t0,s3
    jal ra,print_int

    # 3. Impressão do média
    la  a0,med
    mv  t0,s4
    jal ra,print_int

    # 4. Impressão do maior elemento
    la  a0,big
    mv  t0,s5
    jal ra,print_int

    # 5. Impressão do menor elemento
    la  a0,low
    mv  t0,s6
    jal ra,print_int

    li  a0,'\n' 
    li  a7,11
    ecall

end:
    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
