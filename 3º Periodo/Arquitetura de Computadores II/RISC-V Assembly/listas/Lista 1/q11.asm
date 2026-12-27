# Q11) Inteiros na stack (pilha) - 5 inteiros

.data
# --[[ INPUT ]]--
askN:       .asciz  "ª entrada: "

# --[[ OUTPUT ]]--
ord_out:    .asciz  "Elementos em ordem de inserção: ["
rev_out:    .asciz  "Elementos em ordem de inversa: ["
sum_out:    .asciz  "Somatório dos elementos: "
out_end:    .asciz  "]\n"

# --[[ Auxiliares e formatação ]]--
dnewl:      .asciz  "\n\n"
spcv:       .asciz  ", "
resp:       .asciz  "\n===== RESPOSTAS =====\n"
fim:        .asciz  "FIM DO PROGRAMA\n"

.text
.globl main
main:
    li  t0,4
    li  s0,5    # s0: Nº de inteiros = 5
    mul t0,t0,s0
    mv  s1,t0   # s1: Tamanho da pilha (5 inteiros) = 20 bytes.

    # Reserva da pilha (-20 bytes)
    neg t0,t0
    add sp,sp,t0

    # Preencher a stack + soma dos elementos lidos
    call fill_stack

    # TUI: Explicitação do campo de respostas
    la  a0,resp
    li  a7,4
    ecall

    # Imprimir em ordem
    call print_ord

    # Imprimir inverso
    call print_rev

    # Reestabelecer pilha + FIM DO PROGRAMA
    j   end

fill_stack:
    # t0: iterador 0 -> N, onde N = 5 inteiros lidos
    # t1: ponteiro para posição na stack (inicial em sp + 0)
    # t2: temporário para somatório das entradas
    add t0,x0,x0
    add t1,sp,x0
    add t2,x0,x0

loop_fill:
    beq t0,s0,end_fill

    # Print string de solicitação de entrada (t0+1 => string: "Nª entrada: ")
    addi a0,t0,1
    li  a7,1
    ecall

    la  a0,askN
    li  a7,4
    ecall

    # Coleta da entrada e armazenamento na stack
    li  a7,5
    ecall
    sw  a0,0(t1)
    add t2,t2,a0

    # Caminhamento de ponteiro e iterador
    addi t0,t0,1    # i++
    addi t1,t1,4    # (t1+4) = (sp+4): próximo elemento na stack

    j   loop_fill

end_fill:
    # Fim:
    #   1.  Salvar valor final do somatório de entradas em s2.
    mv  s2,t2

    # Retorno para chamador
    ret

print_ord:
    # Ponteiro para pilha
    # Estabelecer iterador t0 = 0
    # t2 = 4 -> Caminhamento ascendente
    add t0,x0,x0
    add t1,sp,x0
    li  t2,4

    la  a0,ord_out
    li  a7,4
    ecall

loop:
    beq t0,s0,end_loop

    # Impressão formatada:
    #   1. Número na stack
    #   2. Fomatação ", " SE aplicável
    lw  a0,0(t1)
    li  a7,1
    ecall

    # Caminhamento de ponteiro e iterador
    addi t0,t0,1    # i++
    add t1,t1,t2    # (t1 +- 4) = (sp +- 4): próximo elemento na stack

    beq t0,s0,end_loop

    la  a0,spcv
    li  a7,4
    ecall

    j   loop

end_loop:
    # Formatação final dos elementos
    la  a0,out_end
    li  a7,4
    ecall

    ret

print_rev:
    # t0: iterador 0 -> N
    # t1: sp+(N - 4 bytes) = ultimo elemento
    # t2 = -4 -> Caminhamento descendente
    li  t0,0
    li  t1,4
    neg t2,t1
    mul t1,t1,s0
    add t1,t1,t2
    add t1,t1,sp

    la  a0,rev_out
    li  a7,4
    ecall

    j   loop_out

end:
    # Liberar pilha: Retornar os 20 bytes alocados.
    add sp,sp,s1

    # Imprimir somatório
    la  a0,sum_out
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
