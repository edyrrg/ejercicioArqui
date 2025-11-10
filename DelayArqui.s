.data
    msg: .ascii "Ingrese el delay del 1-9: "
    str1: .asciz "Aqui empieza el delay."
    str2: .asciz "Aqui termina el delay."
    constante: .quad 539560940

.bss
    delay: .skip 8

.text
.type main, %function
.global main
    
main:
    bl menu
    bl bucle_delay
    bl imprimir_fin
    
    mov X0, #0 
    mov X8, #93  
    svc 0

menu:
    stp X29, X30, [sp, #-16]!
    
    mov X0, #1
    ldr X1, =msg
    mov X2, #25
    mov X8, #64
    svc 0

    mov X0, #0
    ldr X1, =delay
    mov X2, #8
    mov X8, #63
    svc 0

    ldr X0, =delay
    ldrb w1, [X0]
    sub w1, w1, #48

    ldr X3, =constante
    ldr X3, [X3]
    mul X3, X3, X1

    mov X0, #1
    ldr X1, =str1
    mov X2, #23
    mov X8, #64
    svc 0
    
    ldp X29, X30, [sp], #16
    ret

bucle_delay:
    stp X29, X30, [sp, #-16]!

delay_loop:
    nop
    nop
    nop
    nop
    subs X3, X3, #1
    bne delay_loop
    
    ldp X29, X30, [sp], #16
    ret

imprimir_fin:
    stp X29, X30, [sp, #-16]!
    
    mov X0, #1
    ldr X1, =str2
    mov X2, #22
    mov X8, #64
    svc 0
    
    ldp X29, X30, [sp], #16
    ret
