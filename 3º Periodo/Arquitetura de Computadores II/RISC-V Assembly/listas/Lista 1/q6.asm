# Lista e Análise de valor
.data

# Vetor
vetor:  .word   0
n:      .word   10

# Input
askVi:  .asciz  "º Termo: "

# Output
resp:   .asciz "===== RESPOSTAS =====\n"
outV:   .asciz  "Vetor: ["
spcV:   .asciz  ", "
endV:   .asciz  "]\n"
sumV:   .asciz  "Somatório dos elementos: "
medV:   .asciz  "Média: "
bigV:   .asciz  "Maior elemento: "
lowV:   .asciz  "Menor elemento: "
bigMed: .asciz  "Quantidade de elementos maiores que a média: "
dnewl:  .asciz  "\n\n"
fim:    .asciz  "FIM DO PROGRAMA\n"

.text
.globl main
main:
    # Vetor na pilha
    li  t0,4
    la  t1,n
    lw  s0,0(t1)    # s0: 10 -> Quantidade de elementos do vetor
    mul s1,s0,t0    # s1: 40 -> Espaço para reservar e liberar da pilha

    neg t2,s1
    add sp,sp,t2    # Reservado 40 bytes na pilha
    mv  t0,sp       # t0: Ponteiro para começo da pilha
    li  s4,0        # s4: Somatório dos elementos do vetor

    li  t1,10
    li  t2,1

fillV:
    beqz t1,end_fill

    mv  a0,t2
    li  a7,1
    ecall

    la  a0,askVi
    li  a7,4
    ecall

    li  a7,5
    ecall
    sw  a0,0(t0)

    addi t0,t0,4
    addi t1,t1,-1
    addi t2,t2,1

    j   fillV

end_fill:
    # Reestabelecer ponteiros
    mv  t0,sp
    mv  t1,s0

    # Maior e menor elemento (condição inicial pré processamento)
    lw  s2,0(t0)    # s2: v[0] -> Maior elemento
    lw  s3,0(t0)    # s3: v[0] -> Menor elemento

    li  a0,'\n' 
    li  a7,11
    ecall

    # Impressão das respostas.
    la  a0,resp
    li  a7,4
    ecall

    # Impressão dos elementos. Formatação inicial
    la  a0,outV
    li  a7,4
    ecall

percorrer:
    beqz t1,end_a

    # Imprimir vetor: Letra A
    lw  a0,0(t0)
    li  a7,1
    ecall

    # Somatório de elementos: Letra C
    add s4,s4,a0

    # Maior e menor elemento: Letra B
    mv  a1,s2
    mv  a2,s3

    jal ra,verificar

    mv  s2,a0
    mv  s3,a1

    # Caminhar iteradores e ponteiros
    addi t0,t0,4
    addi t1,t1,-1

    bgtz t1,formatV

    la  a0,endV
    li  a7,4
    ecall

    j   percorrer

verificar:
    bgt a0,a1,maior
    blt a0,a2,menor
    j   fim_verificar

maior:
    mv  a1,a0
    j   fim_verificar

menor:
    mv  a2,a0

fim_verificar:
    mv  a0,a1
    mv  a1,a2
    ret

formatV:
    la  a0,spcV
    li  a7,4
    ecall

    j   percorrer

end_a:
    mv  t0,sp       # t0: Ponteiro para começo da pilha (v[0])
    div s5,s4,s0    # s5: Média inteira dos elementos do vetor
    li  s6,0        # s6: Quantidade de elementos MAIORES que a média

    mv  t1,s0

media:
    beqz t1,end

    lw  a0,0(t0)

    bgt a0,s5,add_maior_media

prox_media:
    addi t1,t1,-1
    addi t0,t0,4

    j   media

add_maior_media:
    addi s6,s6,1
    j   prox_media

end:
    # B)
    #   B.1) Maior
    la  a0,bigV
    li  a7,4
    ecall

    mv  a0,s2
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    #   B.2) Menor
    la  a0,lowV
    li  a7,4
    ecall

    mv  a0,s3
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    # C: Somatório dos elementos
    la  a0,sumV
    li  a7,4
    ecall

    mv  a0,s4
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    # D: Valor inteiro da média
    la  a0,medV
    li  a7,4
    ecall

    mv  a0,s5
    li  a7,1
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    # E: Elementos maiores que a média
    la  a0,bigMed
    li  a7,4
    ecall

    mv  a0,s6
    li  a7,1
    ecall

    la  a0,dnewl
    li  a7,4
    ecall

    # Reestabelecer valor da pilha
    add sp,sp,s1

    # FIM
    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
