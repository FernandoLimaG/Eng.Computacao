# Stack como LIFO - N inteiros
.data

# --[[ INPUT ]]--
maxn:   .asciz  "Digite um valor N inteiro entre 1 e 10: "
askn:   .asciz  "º elemento: "

# --[[ OUTPUT ]]--
outn:   .asciz  "º elemento: "
bign:   .asciz  "Maior elemento = "

# --[[ Auxiliar e Formatação ]]--
push:   .asciz  "\n===== EMPILHAR =====\n"
pop:    .asciz  "\n===== DESEMPILHAR =====\n"
err:    .asciz  "Entrada inválida, tente novamente\n\n"
dnewl:  .asciz  "\n\n"
fim:    .asciz  "FIM DO PROGRAMA\n"

.text
.globl main
main:
    # ===== Registradores FINAIS =====
    #   s0: N
    #   s1: Maior elemento
    #   s2: 4 bytes

    li  t0,1
    li  t1,10

    # Leitura de N
    la  a0,maxn
    li  a7,4
    ecall

    li  a7,5
    ecall

    bgt a0,t1,erro
    blt a0,t0,erro

    # Execução normal
    add s0,a0,x0

    # Empilhar
    li  t0,0
    call empilhar

    # Desempilhar
    li  t0,0
    call desempilhar

    j   end

erro:
    la  a0,err
    li  a7,4
    ecall

    j   main

fim_loop:
    ret

empilhar:
    li  t0,0
    
    la  a0,push
    li  a7,4
    ecall

loop_emp:
    beq t0,s0,fim_loop

    addi a0,t0,1
    li  a7,1
    ecall

    la  a0,askn
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(sp)

    addi t0,t0,1
    addi sp,sp,-4

    j   loop_emp

desempilhar:
    li  t0,0
    addi sp,sp,4

    lw  t2,0(sp)

    la  a0,pop
    li  a7,4
    ecall

loop_des:
    beq t0,s0,end

    lw  a0,0(sp)

    bgt a0,t2,update_maior

    li  a7,1
    ecall

    beq t0,s0,fim_loop

    li  a0,'\n' 
    li  a7,11
    ecall

    addi t0,t0,1
    addi sp,sp,4

    j   loop_des

update_maior:
    mv t2,a0

    j   loop_des

end:
    mv  s2,t2

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,bign
    li  a7,4
    ecall

    mv  a0,s2
    li  a7,1
    ecall

    la  a0,dnewl
    li  a7,4
    ecall

    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
