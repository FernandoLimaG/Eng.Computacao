# Q15) Máximo Divisor Comum com Recursividade
.data
# INPUT
askA:   .asciz  "Digite o 1º elemento: "
askB:   .asciz  "Digite o 2º elemento: "

# OUTPUT
outA:   .asciz  "A = "
outB:   .asciz  "B = "
outMdc: .asciz  "MDC = "
outMmc: .asciz  "MMC = "

# Formatação e Auxiliares
err:    .asciz  "Opção inválida - Saindo do programa\n"
fim:    .asciz  "FIM DO PROGRAMA\n"
resp:   .asciz  "\n===== RESPOSTAS =====\n"
dados:  .asciz  "===== Entrada de Dados =====\n"
nLoop:  .asciz  "1. Nova entrada\n0. Sair\nEscolha: "

.text
.globl main
main:
    # Entrada de Dados
    la  a0,dados
    li  a7,4
    ecall

    # 1. Coletar 'A'
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s0,a0

    # 2. Coletar 'B'
    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s1,a0

    # Cálculo do MDC
    # Pilha alocada e desalocada no método
    mv  a0,s0
    mv  a1,s1
    jal ra,mdc
    mv  s2,a0

    # Cálculo do MMC
    # Pilha alocada e desalocada no método
    jal ra,mmc
    mv  s3,a0

    # Impressão das respostas
    #   1. TUI: Separação visual para impressão de respostas
    #   2. Impressão dos elementos 'A' e 'B'
    #   3. Impressão do MDC e MMC
    la  a0,resp
    li  a7,4
    ecall

    la  a0,outA
    mv  t0,s0
    jal ra,print_int

    la  a0,outB
    mv  t0,s1
    jal ra,print_int

    la  a0,outMdc
    mv  t0,s2
    jal ra,print_int

    la  a0,outMmc
    mv  t0,s3
    jal ra,print_int

    li  a0,'\n' 
    li  a7,11
    ecall

    # TUI: Permanecer no programa ou sair
    la  a0,nLoop
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  t0,a0

    li  a0,'\n' 
    li  a7,11
    ecall

    # 1. Input = 0 -> Sair
    beq t0,x0,end

    # 2. Input = 1 -> Loop main
    li  t1,1
    beq t0,t1,main

    # 3. Input < 0 || Input > 1 -> ERRO: Sáida com flag
    j   end_err 

mdc: 
    # Empilhar
    addi sp,sp,-4
    sw  ra,0(sp)

    # Caso base
    beq a1,x0,mdc_base

    # Recursividade
    rem t0,a0,a1
    mv  a0,a1
    mv  a1,t0

    jal ra,mdc

    j   fim_mdc

mdc_base:
    bgez a0,fim_mdc
    neg  a0,a0

fim_mdc:
    # Desempilhar
    lw   ra,0(sp)
    addi sp,sp,4

    ret

mmc:
    # Verificação de zero
    beqz s2,mmc_base
    beqz s1,mmc_base

    div  a0,s0,s2
    mv   a1,s1

    # Garantir operandos positivos
    bgez a0,mmc_abs_b
    neg  a0,a0

mmc_abs_b:
    bgez a1,mmc_rec
    neg  a1,a1

mmc_rec:
    # Caso base
    beqz a0,mmc_base

    # Empilhar
    addi sp,sp,-4
    sw   ra,0(sp)

    # Recursividade
    addi a0,a0,-1
    jal  ra,mmc_rec

    add  a0,a0,a1

    # Desempilhar
    lw   ra,0(sp)
    addi sp,sp,4

    ret

mmc_base:
    li   a0,0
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

end_err:
    la  a0,err
    li  a7,4
    ecall

    li  a0,1
    li  a7,93
    ecall

end:
    la  a0,fim
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
