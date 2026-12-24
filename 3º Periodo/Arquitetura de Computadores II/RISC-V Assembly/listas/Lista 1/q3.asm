# Maior, menor e intermediário entre 3 inteiros
.data

# Entradas
askA:   .asciz  "Digite o primeiro elemento: "
askB:   .asciz  "Digite o segundo elemento: "
askC:   .asciz  "Digite o terceiro elemento: "

# Saídas
resp:   .asciz  "===== Respostas =====\n"
maior:  .asciz  "Maior: "
menor:  .asciz  "Menor: "
inter:  .asciz  "Intermediário: "

# formatação e auxiliares
newl:   .asciz  "\n"
dnewl:  .asciz  "\n\n"
sair:   .asciz  "FIM DO PROGRAMA\n"

.text
.globl main
main:
    la  a0,askA
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s0,a0

    la  a0,askB
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s1,a0

    la  a0,askC
    li  a7,4
    ecall

    li  a7,5
    ecall
    mv  s2,a0

comparar:
    bgt s1,s2,trocar
    bgt s0,s2,novo_maior
    blt s1,s0,novo_menor

    j   continuar

trocar:
    mv  t0,s1
    mv  s1,s2
    mv  s2,t0

    j comparar

novo_maior:
    mv  t0,s0
    mv  s0,s2
    mv  s2,t0

    j comparar
    
novo_menor:
    mv  t0,s0
    mv  s0,s1
    mv  s1,t0

continuar:
    la  a0,dnewl
    li  a7,4
    ecall

    la  a0,resp
    li  a7,4
    ecall

    la  a0,maior
    li  a7,4
    ecall

    mv  a0,s2
    li  a7,1 
    ecall
    
    la  a0,newl
    li  a7,4
    ecall

    la  a0,inter
    li  a7,4
    ecall

    mv  a0,s1
    li  a7,1 
    ecall
    
    la  a0,newl
    li  a7,4
    ecall

    la  a0,menor
    li  a7,4
    ecall

    mv  a0,s0
    li  a7,1 
    ecall
    
    la  a0,dnewl
    li  a7,4
    ecall

    la  a0,sair
    li  a7,4
    ecall

    li  a0,0
    li  a7,93
    ecall
