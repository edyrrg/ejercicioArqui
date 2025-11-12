/*
 *  Programa para demostrar cómo imprimir un número de 128 bits
 *  utilizando printf en ensamblador AArch64.
 */

    .section .data
    // Definimos nuestra variable de 128 bits.
    // Usamos dos directivas .quad, cada una para 64 bits.
    // El primer .quad es la parte BAJA (least significant), el segundo es la parte ALTA (most significant).
    // Valor: 0x112233445566778899AABBCCDDEEFF00
numero_128bit:
    .quad 0x99AABBCCDDEEFF00  // Parte baja (64 bits)
    .quad 0x1122334455667788  // Parte alta (64 bits)

    .section .rodata
    // La cadena de formato para printf.
    // "%016lx" imprime un long (64 bits) en hexadecimal, con 16 dígitos y relleno de ceros.
    // Usamos dos para imprimir las dos mitades del número de 128 bits.
format_string:
    .string "El numero de 128 bits es: 0x%016lx%016lx\n"

    .text
    .type main, %function
    .global main
main:
    stp x29, x30, [sp, #-16]!   // Prólogo: guardar registros de frame y enlace.

    // Cargar los argumentos para printf(format, arg_alta, arg_baja)
    ldr x0, =format_string      // 1er argumento (x0): la dirección de la cadena de formato.

    ldr x19, =numero_128bit     // Cargamos la dirección base de nuestro número en un registro temporal.
    ldp x2, x1, [x19]           // Cargamos los 128 bits en dos registros.
                                // x2 <- [x19]      (parte baja)
                                // x1 <- [x19, #8]  (parte alta)

    bl printf                   // Llamamos a printf.

    mov w0, #0                  // Valor de retorno: 0
    ldp x29, x30, [sp], #16     // Epílogo: restaurar registros.
    ret                         // Retornar.
    .size main, (. - main)