# Q9: Ordenação de Vetor
.data
# Vetor
vet:    .word   0
n:      .word   10

# Input
askV:   .asciz  "Elemento para inserir: "

# Output
outv:   .asciz  "Original: ["
outord: .asciz  "Ordenado: ["
endv:   .asciz  "]\n"
trocas: .asciz  "Trocas realizadas: "
segundo:.asciz  "Segundo maior elemento: "

# Formatação e auxiliar
dnewl:  .asciz  "\n\n"
spcv:   .asciz  ", "
resp:   .asciz  "\n===== RESPOSTAS =====\n"

.text
.globl main
main:
    # ===== TABELA DE DADOS =====
    #       REG     |   CONTEÚDO 
    # ---------------------------
    #       s0      |      n   
    # ---------------------------
    #       s1      |    bytes 
    # ---------------------------
    #       s2      |  2º maior
    # ---------------------------
    #       s3      |  nº trocas
    # ---------------------------
    #       a1      |  ptr pilha
    # ---------------------------
    #       t0      |  iterador 
    # ---------------------------

    la  t0,n
    lw  s0,0(t0)
    li  t0,4
    mul s1,t0,s0
    neg t0,s1

    add sp,sp,t0 # Alocar pilha

    # ponteiros e iteradores
    mv  t0,s0   # iterador n
    mv  a1,sp   # ponteiro inicio pilha

    # func: Preencher vetor
    call fillV

    # Impressão TUI para respostas
    la  a0,resp
    li  a7,4
    ecall

    # func: imprimir original
    la  a0,outv
    li  a7,4
    ecall
    call printV

    # func: ordenar vetor
    call bubble_sort

    # func: imprimir ordenado
    # Não é necessário redirecionamento de ponteiros
    # pois ordenação in-place, sendo a1 ponteiro válido
    # para início da pilha (sp)
    la  a0,outord
    li  a7,4
    ecall
    call printV

    # func: imprimir soluções
    j   end

fillV:
    beqz t0,end_fill

    la  a0,askV
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(a1)

    addi t0,t0,-1
    addi a1,a1,4

    j   fillV

end_fill:
    # Reestabelecer ponteiros e iteradores
    mv  t0,s0
    mv  a1,sp
    ret

printV:
    beqz t0,end_print

    lw  a0,0(a1)
    li  a7,1
    ecall

    addi t0,t0,-1
    addi a1,a1,4

    beqz t0,end_print

    la  a0,spcv
    li  a7,4
    ecall

    j   printV

end_print:
    la  a0,endv
    li  a7,4
    ecall

    # Reestabelecer ponteiros e iteradores
    mv  t0,s0
    mv  a1,sp
    ret

bubble_sort:
    li  t0,0
    addi t2,s0,-1

    # a3 -> contador de iterações: será salvo em s3 para fim
    li  a3,0

loop_i:
    # Condição de parada: i < n - 1
    bge  t0,t2,fim_sort

    li   t1,0
    sub  t3,t2,t0
    mv   t4,sp

loop_j:
    bge t1,t3,fim_j

    lw  t5,0(t4)
    lw  t6,4(t4)

    ble t5,t6,prox_j

    sw  t6,0(t4)
    sw  t5,4(t4)

    # Incrementa quantidade de trocas
    addi a3,a3,1

prox_j:
    addi t1,t1,1
    addi t4,t4,4

    j    loop_j

fim_j:
    addi t0,t0,1

    j    loop_i

fim_sort:
    # Coletar o segundo maior elemento (penúltimo elemento)
    addi t0,s0,-2
    slli t0,t0,2
    add  t0,sp,t0
    lw   s2,0(t0)   # Salvar 2º maior em s2 (registrador final)
    mv   s3,a3      # Salvar nº trocas em s3 (registrador final)

    # Reestabelecer ponteiros e iteradores
    mv  t0,s0
    mv  a1,sp

    ret

end:
    # Desalocar pilha
    add sp,sp,s1

    # Imprimir Soluções
    #   Solução 1: Segundo maior elemento
    la  a0,segundo
    li  a7,4
    ecall

    mv  a0,s2
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    #   Solução 2: Número de trocas
    la  a0,trocas
    li  a7,4
    ecall

    mv  a0,s3
    li  a7,1
    ecall

    la  a0,dnewl
    li  a7,4
    ecall

    # C-like: return 0
    li  a0,0
    li  a7,93
    ecall
