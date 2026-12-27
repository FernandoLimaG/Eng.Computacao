# Classificação de Número Inteiro
.data
askN:   .asciz  "Digite um número inteiro: "
newl:   .asciz  "\n"
dnewl:  .asciz  "\n\n"
print:  .asciz  "===== Respostas =====\n"
respA:  .asciz  "A) "
respB:  .asciz  "B) "
respC:  .asciz  "C) "
respD:  .asciz  "D) "
newN:   .asciz  "1. Novo valor\n0. Sair\nEscolha: "
end:    .asciz  "FIM DO PROGRAMA\n"
err_op: .asciz  "Opção inválida, tente novamente\n\n"

# Respostas:
a_pos:  .asciz  "Positivo"
a_neg:  .asciz  "Negativo"
a_zero: .asciz  "Zero"

b_par:  .asciz  "Par"
b_imp:  .asciz  "Ímpar"

c_mul:  .asciz  "Múltiplo de 3"
c_not:  .asciz  "Não múltiplo de 3"

.text
.globl main
main:
    la  a0,askN
    li  a7,4
    ecall

    # s0 armazena número do usuário
    li  a7,5
    ecall
    mv  s0,a0

    la  a0,newl
    li  a7,4
    ecall

# ===== Métodos Principais =====
a:
    la  a0,respA
    li  a7,4
    ecall

    beqz s0,eq_zero
    bgtz s0,gt_zero
    bltz s0,lt_zero

    la  a0,respA
    li  a7,4

b:
    li  t0,2
    rem t0,s0,t0

    la  a0,respB
    li  a7,4
    ecall

    beqz t0,par
    bgtz t0,impar

c:
    li  t0,3
    rem t0,s0,t0

    la  a0,respC
    li  a7,4
    ecall

    beqz t0,multiplo
    bnez t0,nao_mult

d:
    la  a0,respD
    li  a7,4
    ecall

    mv  a0,s0
    li  a7,1
    ecall

    j   loop_fim

# ===== Métodos Auxiliares =====
eq_zero:
    la  a0,a_zero
    li  a7,4
    ecall
    
    la  a0,newl
    li  a7,4
    ecall
    
    j   b

gt_zero:
    la  a0,a_pos
    li  a7,4
    ecall
    
    la  a0,newl
    li  a7,4
    ecall
    
    j   b

lt_zero:
    la  a0,a_neg
    li  a7,4
    ecall
    
    la  a0,newl
    li  a7,4
    ecall

    # Coletar o módulo
    neg s0,s0
    
    j   b

par:
    la  a0,b_par
    li  a7,4
    ecall

    la  a0,newl
    li  a7,4
    ecall

    j   c

impar:
    la  a0,b_imp
    li  a7,4
    ecall

    la  a0,newl
    li  a7,4
    ecall

    j   c

multiplo:
    la  a0,c_mul
    li  a7,4
    ecall

    la  a0,newl
    li  a7,4
    ecall

    j   d

nao_mult:
    la  a0,c_not
    li  a7,4
    ecall

    la  a0,newl
    li  a7,4
    ecall

    j   d

loop_fim:
    la  a0,dnewl
    li  a7,4
    ecall

    la  a0,newN
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  a1,a0

    la  a0,newl
    li  a7,4
    ecall

    li  t0,1

    # Opções:
    #   0. Sair -> fim:
    #   1. Novo valor -> reinicia rotina do main:
    #   Qualquer outro valor: Opção inválida -> reinicia loop_fim
    beqz a1,fim
    beq a1,t0,main

    la  a0,err_op
    li  a7,4
    ecall

    j   loop_fim

fim:
    la  a0,newl
    li  a7,4
    ecall

    la  a0,end
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
