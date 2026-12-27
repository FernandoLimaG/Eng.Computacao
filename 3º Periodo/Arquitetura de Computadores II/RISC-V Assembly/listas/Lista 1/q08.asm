# Busca linear + contagem
.data
vet:    .word   0
n:      .word   10

# Input
askV:  .asciz  "Elemento: "
askN:  .asciz  "Elemento para buscar: "

# Output
resp:   .asciz  "===== RESPOSTAS =====\n"
outV:   .asciz  "Índices de ocorrência: ["
endV:   .asciz  "]\n"
found:  .asciz  "Elemento encontrado\n"
nfound: .asciz  "Elemento não encontrado\nÍndice = "
zeroi:  .asciz  "Primeiro índice de ocorrência: "
fim:    .asciz  "FIM DO PROGRAMA\n"

# Formatação e Auxiliares
spcV:   .asciz  ", "

.text
.globl main
main:
    # ===== TABELA =====
    #   Reg   | Conteúdo
    # ------------------
    #    s0   |    8
    # ------------------
    #    s1   |   80
    # ------------------
    #    s2   |    n
    # ------------------
    #    s3   | sp + 40
    # ------------------
    #    s4   | n-índices
    # ------------------
    #    s5   | i ou -1
    # ------------------
    #    t0   |    8
    # ------------------
    #    t2   |    sp
    # ------------------

    la  t0,n
    lw  t0,0(t0)
    mv  s0,t0
    
    li  t0,4
    mul s1,t0,s0    # Tamanho (bytes) da pilha
    mv  t1,s1
    li  t6,2
    mul s1,s1,t6     # Vetor de índices em sp + n
    neg t0,s1

    add sp,sp,t0    # Alocar pilha
    mv  t0,s0       # Iterador
    mv  t2,sp       # Ponteiro para começo da pilha -> iterador
    mv  s3,sp
    add s3,s3,t1    # Ponteiro para começo do vetor de índices

    li  s4,0        # Tamanho vetor inicial em 0

    # Preencher vetor
    call fillV      

    # Coletar alvo de busca
    call alvo

    # Impressão de respostas
    la  a0,resp
    li  a7,4
    ecall

    # Busca linear + salvar índice primeira ocorrência
    call buscar

    # Vetor de índices
    mv  t4,s3
    call vetor_indices

    # Imprimir índices
    mv  t0,s4

    la  a0,outV
    li  a7,4
    ecall

    call printV

    j   end

fillV:
    beqz t0,end_fill

    la  a0,askV
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(t2)

    addi t0,t0,-1
    addi t2,t2,4

    j   fillV

end_fill:
    mv  t0,s0
    mv  t2,sp
    
    li  a0,'\n' 
    li  a7,11
    ecall

    ret

alvo:
    la  a0,askN
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s2,a0

    li  a0,'\n' 
    li  a7,11
    ecall

    ret

printV:
    beqz t0,fim_print

    lw  a0,0(t4)
    li  a7,1
    ecall

    addi t0,t0,-1
    addi t4,t4,4

    beqz t0,fim_print

    la  a0,spcV
    li  a7,4
    ecall

    j   printV

fim_print:
    la  a0,endV
    li  a7,4
    ecall

    ret

buscar:
    beqz t0,nao_achou

    lw  t3,0(t2)

    beq t3,s2,achou

    addi t0,t0,-1
    addi t2,t2,4

    j   buscar

nao_achou:
    la  a0,nfound
    li  a7,4
    ecall

    li  a0,-1
    li  a7,1
    ecall

    j   fim_buscar

achou:
    sub s5,s0,t0   # Salvar índice da primeira ocorrência

    la  a0,found
    li  a7,4
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    la  a0,zeroi
    li  a7,4
    ecall

    mv  a0,s5
    li  a7,1
    ecall

fim_buscar:
    mv  t0,s0
    mv  t2,sp

    li  a0,'\n' 
    li  a7,11
    ecall

    ret

vetor_indices:
    beqz t0,fim_indices

    lw  t3,0(t2)

    beq t3,s2,add_indice

    addi t0,t0,-1
    addi t2,t2,4

    j   vetor_indices

add_indice:
    sw  t3,0(t4)

    addi t0,t0,-1
    addi t2,t2,4
    addi t4,t4,4
    addi s4,s4,1

    j   vetor_indices

fim_indices:
    mv  t0,s0
    mv  t2,sp
    mv  t4,s3

    ret

end:
    add sp,sp,s1    # Desalocar pilha

    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
