/*
 *  Programa para demostrar cómo sumar un número de 64 bits a uno de
 *  128 bits, manejando correctamente el acarreo (carry/overflow).
 */

    .section .data
    // Definimos nuestra variable de 128 bits.
    // El primer .quad es la parte BAJA (least significant), el segundo es la parte ALTA (most significant).
    // Valor inicial: 0x112233445566778899AABBCCDDEEFF00
numero_128bit:
    .quad 0x99AABBCCDDEEFF00  // Parte baja (64 bits)
    .quad 0x1122334455667788  // Parte alta (64 bits)

    // Número de 64 bits que vamos a sumar.
    // Elegimos un valor que garantice un desbordamiento en la parte baja.
numero_a_sumar:
    .quad 0x7777777777777777

    .section .rodata
    // Cadena de formato para mostrar los tres números.
format_string:
    .string "Numero original: 0x%016lx%016lx\nNumero a sumar:      0x%016lx\nResultado:       0x%016lx%016lx\n"

    .text
    .type main, %function
    .global main
main:
    stp x29, x30, [sp, #-32]!   // Prólogo: guardar registros y reservar espacio.
    mov x29, sp

    // --- INICIO DE LA LÓGICA DE SUMA ---

    // 1. Cargar los operandos desde memoria.
    ldr x19, =numero_128bit     // Dirección del número de 128 bits.
    ldp x2, x1, [x19]           // x2 = parte baja, x1 = parte alta del número original.

    ldr x20, =numero_a_sumar    // Dirección del número de 64 bits.
    ldr x3, [x20]               // x3 = número a sumar.

    // 2. Realizar la suma de la parte baja y guardar el acarreo (carry).
    //    'adds' actualiza los flags de condición (NZCV). Nos interesa el flag C (Carry).
    adds x5, x2, x3             // x5 = x2 + x3. Si hay overflow, el flag C se pone a 1.

    // 3. Sumar la parte alta, incluyendo el acarreo de la suma anterior.
    //    'adc' suma x1 + xzr (registro cero) + el valor del flag C.
    adc x4, x1, xzr             // x4 = x1 + 0 + C.

    // --- FIN DE LA LÓGICA DE SUMA ---

    // Ahora, preparamos los argumentos para llamar a printf y mostrar todo.
    ldr x0, =format_string      // x0: formato. Los demás registros (x1-x5) ya están listos.
    bl printf                   // Llamamos a printf.

    mov w0, #0                  // Valor de retorno: 0
    ldp x29, x30, [sp], #32     // Epílogo: restaurar registros.
    ret                         // Retornar.
    .size main, (. - main)