# Inversão de vetor + Palíndromo
.data
vet:    .word   0
n:      .word   8

# Input
askVi:  .asciz  "Valor: "

# Output
resp:   .asciz  "===== RESPOSTAS =====\n"
outV:   .asciz  "Vet: ["
endV:   .asciz  "]\n"
outR:   .asciz  "Rev: ["
yespal:  .asciz  "Vetor PALÍNDROMO\n"
notpal: .asciz  "Vetor NÃO é palíndromo\n"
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
    #    s1   |   sp
    # ------------------
    #    s2   |   32
    # ------------------
    #    t0   |    8
    # ------------------
    #    t2   |    sp
    # ------------------
    #    t3   |  32(sp)
    # ------------------

    li  s0,8
    
    li  t0,4
    mul s2,t0,s0
    neg t0,s2

    li  s3,1        # Arbitramos qualquer valor como palíndromo até verificação

    add sp,sp,t0    # Alocar pilha
    mv  t0,s0       # Iterador
    mv  s1,sp       # Começo da pilha
    mv  t2,sp       # Ponteiro para começo da pilha -> iterador

    # Preencher vetor
    call fillV      
    
    li  a0,'\n' 
    li  a7,11
    ecall

    # Impressão de respostas
    la  a0,resp
    li  a7,4
    ecall

    # Imprimir vetor original
    la  a0,outV
    li  a7,4
    ecall
    call printV

    # Inversão do vetor
    mv  t3,sp
    add t3,t3,s2
    addi t3,t3,-4

    # Inverter vetor
    call inverter

    # Imprimir vetor invertido
    la  a0,outR
    li  a7,4
    ecall
    call printV

    # Conferir se vetor original era palindromo
    li  t6,2
    div t0,t0,t6
    call palindromo

    j   end

fillV:
    beqz t0,end_fill

    la  a0,askVi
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
    ret

printV:
    beqz t0,fim_print

    lw  a0,0(t2)
    li  a7,1
    ecall

    addi t0,t0,-1
    addi t2,t2,4

    beqz t0,fim_print

    la  a0,spcV
    li  a7,4
    ecall

    j   printV

fim_print:
    mv  t0,s0
    mv  t2,sp

    la  a0,endV
    li  a7,4
    ecall

    ret

inverter:
    bge t2,t3,fim_inverter

    lw  t4,0(t3)
    lw  t5,0(t2)

    sw  t4,0(t2)
    sw  t5,0(t3)

    addi t2,t2,4
    addi t3,t3,-4

    j   inverter

fim_inverter:
    mv  t0,s0
    mv  t2,sp

    mv  t3,sp
    add t3,t3,s2
    addi t3,t3,-4

    ret

palindromo:
    beqz t0,sim_palindromo

    lw  t4,0(t2)
    lw  t5,0(t3)

    bne t4,t5,nao_palindromo

    addi t0,t0,-1
    addi t2,t2,4
    addi t3,t3,-4

    j   palindromo

sim_palindromo:
    la  a0,yespal
    li  a7,4
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

    j   fim_palindromo

nao_palindromo:
    la  a0,notpal
    li  a7,4
    ecall

    li  a0,'\n' 
    li  a7,11
    ecall

fim_palindromo:
    mv  t0,s0
    mv  t2,sp

    ret

end:
    add sp,sp,s2    # Desalocar pilha

    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
