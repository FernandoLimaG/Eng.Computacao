# Q19) Ordenação com Heap e procedimentos
.data
# Constantes
min:    .word   2
max:    .word   10

# --Input
askn:   .asciz  "Digite a capacidade do vetor [MIN=2 ; MAX=10]: "
askv:   .asciz  "º elemento: "
alvo:   .asciz  "Elemento que deseja buscar: "

# --Output
outv:   .asciz  "Vetor ordenado: ["
endv:   .asciz  "]\n"
found:  .asciz  "Alvo encontrado no vetor\n"
nfound: .asciz  "Alvo não encontrado no vetor\n"

# --Auxiliar e formatação
fim:    .asciz  "FIM DO PROGRAMA\n"
spcv:   .asciz  ", "

# --Erros
err:    .asciz  "Capacidade inválida!\nDigite um número inteiro contido em [2,10]\n\n"

.text
.globl main
main:
    # ===== Referência =====
    #   s0. N
    #   s1. Ponteiro heap

    la  a0,askn
    call ler_int

    # Input < mínimo
    lw  t0,min
    blt a0,t0,err_in

    # Input > máximo
    lw  t0,max
    bgt a0,t0,err_in

    # --[[ STD workflow ]]--
    #   1. s0: N
    mv  s0,a0

    #   2. s1: Ponteiro para Heap
    slli a0,s0,2
    li  a7,9
    ecall
    mv  s1,a0

    #   3. Preencher vetor
    call fill

    # --[[ Ordenação ]]--
    call sort

    # --[[ Alvo ]]--
    la  a0,alvo
    call ler_int
    mv  a1,a0

    # --[[ Vetor ordenado + Busca ]]--
    li  a0,'\n' 
    li  a7,11
    ecall

    j   printv

err_in:
    la  a0,err
    li  a7,4
    ecall

    j   main

ler_int:
    li  a7,4
    ecall

    li  a7,5
    ecall

    ret

fill:
    mv  t0,x0
    mv  t1,s1

    addi sp,sp,-4
    sw  ra,0(sp)

loop_fill:
    beq t0,s0,end_fill

    addi a0,t0,1
    li  a7,1
    ecall

    la  a0,askv
    jal ra,ler_int
    sw  a0,0(t1)

    addi t0,t0,1
    addi t1,t1,4

    j   loop_fill

end_fill:
    li  a0,'\n' 
    li  a7,11
    ecall

    lw  ra,0(sp)
    addi sp,sp,4

    ret

sort:
    mv  t0,x0
    addi t2,s0,-1
    mv  t3,s1

loop_i:
    beq t0,t2,end_i

    # j
    addi t1,t0,1

    # menor: iterador
    mv  t4,t0

    # menor: elemento
    lw  t5,0(t3)

loop_j:
    beq t1,s0,end_j

    # v[j]
    slli a1,t1,2
    add  a1,s1,a1
    lw   t6,0(a1)

    blt t6,t5,novo_menor

iterar:
    addi t1,t1,1

    j   loop_j

novo_menor:
    mv  t4,t1
    mv  t5,t6

    j   iterar

end_j:
    slli a1,t4,2
    add  a1,s1,a1

    lw   a0,0(t3)
    sw   t5,0(t3)
    sw   a0,0(a1)

    addi t0,t0,1
    addi t3,t3,4

    j    loop_i

end_i:
    li  a0,'\n' 
    li  a7,11
    ecall

    ret

printv:
    la  a0,outv
    li  a7,4
    ecall

    mv  t0,x0
    mv  t1,s1
    mv  t2,x0

print_loop:
    beq t0,s0,end_print

    lw  a0,0(t1)
    li  a7,1
    ecall

    addi t0,t0,1
    addi t1,t1,4

    beq a0,a1,encontrado

saltar:
    beq t0,s0,end_print

    la  a0,spcv
    li  a7,4
    ecall

    j   print_loop

encontrado:
    li  t2,1

    j   saltar

end_print:
    la  a0,endv
    li  a7,4
    ecall

    bgtz t2,achou

    la  a0,nfound
    li  a7,4
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    j   end

achou:
    la  a0,found
    li  a7,4
    ecall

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
