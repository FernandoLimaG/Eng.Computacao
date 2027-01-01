.data
# Input
askN:   .asciz  "Digite a capacidade dos vetores: "
askV:   .asciz  "º termo: "

# Output
outv:   .asciz  "Vetor "
iniv:   .asciz  ": ["
endv:   .asciz  "]\n"

# Auxiliares e Formatação
spcv:   .asciz  ", "
resp:   .asciz  "\n===== Respostas =====\n"
prod:   .asciz  "A • B = "
fim:    .asciz  "\nFIM DO PROGRAMA\n"

# Erros
capErr: .asciz  "Capacidade inválida.\nValor deve ser MAIOR que 0 (zero)!\n\n"

.text
.globl main
main:
    # ===== Dados =====
    #   s0: N
    #   s1: ponteiro para V1 na heap.
    #   s2: ponteiro para V2 na heap.
    #   s3: ponteiro para V3 na heap.
    #   s4: Produto Escalar A * B

    # --[[ TUI: Entrada de Dados ]]--
    la  a0,askN
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s0,a0

    # --[[ Alocação da heap ]]--
    # 3 vetores
    li  t1,3

    # A:
    slli a0,a0,2
    mv  t0,a0   # Tamanho de cada vetor para caminhamento de referência
    mul a0,a0,t1
    li  a7,9
    ecall
    mv  s1,a0   # Ponteiro para A (começo da heap)

    # B:
    add s2,s1,t0 # Ponteiro para B.

    # C:
    add s3,s2,t0 # Ponteiro para C.

    # Entrada de dados: Preencher os vetores
    # A
    la  a0,outv
    li  a7,4
    ecall

    li  a0,'A' 
    mv  t1,s1
    jal ra,fill_v

    # B
    la  a0,outv
    li  a7,4
    ecall

    li  a0,'B' 
    mv  t1,s2
    jal ra,fill_v

    # C: Soma C[i] = A[i] + B[i]
    jal ra,fill_c

    # --[[ TUI: Saída de Dados ]]--
    la  a0,resp
    li  a7,4
    ecall

    # Impressão dos vetores
    # A
    mv  t1,s1
    li  t6,'A' 
    jal ra,print_v

    # B
    mv  t1,s2
    li  t6,'B' 
    jal ra,print_v

    # C
    mv  t1,s3
    li  t6,'C' 
    jal ra,print_v

    # Produto escalar A * B
    jal ra,escalar

    j   end

fill_v:
    li  a7,11
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    li  t0,0

fill_loop:
    beq t0,s0,fim_fill

    addi a0,t0,1
    li  a7,1
    ecall

    la  a0,askV
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(t1)

    addi t0,t0,1
    addi t1,t1,4

    j   fill_loop

fim_fill:
    li  a0,'\n' 
    li  a7,11
    ecall

    ret

fill_c:
    mv  t0,x0
    mv  t1,s1
    mv  t2,s2
    mv  t3,s3

loop_fillc:
    beq t0,s0,end_fillc

    lw  t4,0(t1)
    lw  t5,0(t2)
    add t4,t4,t5
    sw  t4,0(t3)

    addi t0,t0,1
    addi t1,t1,4
    addi t2,t2,4
    addi t3,t3,4

    j   loop_fillc

end_fillc:
    ret

print_v:
    li  t0,0

    la  a0,outv
    li  a7,4
    ecall

    mv  a0,t6
    li  a7,11
    ecall

    la  a0,iniv
    li  a7,4
    ecall

print_loop:
    lw  a0,0(t1)
    li  a7,1
    ecall

    addi t0,t0,1
    addi t1,t1,4

    beq t0,s0,fim_print

    la  a0,spcv
    li  a7,4
    ecall

    j   print_loop

fim_print:
    la  a0,endv
    li  a7,4
    ecall

    ret

escalar:
    mv  t0,x0
    mv  t1,s1
    mv  t2,s2

escalar_loop:
    beq t0,s0,fim_escalar_loop

    lw  t4,0(t1)
    lw  t5,0(t2)
    mul t4,t4,t5

    add a1,a1,t4

    addi t0,t0,1
    addi t1,t1,4
    addi t2,t2,4

    j   escalar_loop

fim_escalar_loop:
    # Salvar escalar em s4 (registrador final)
    mv  s4,a1

    la  a0,prod
    li  a7,4
    ecall

    mv  a0,s4
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    ret

end:
    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
