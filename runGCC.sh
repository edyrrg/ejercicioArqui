#!/bin/bash

# Este script compila y ejecuta un archivo de ensamblador AArch64.
# Utiliza 'gcc' para el enlazado, lo que permite usar funciones de la
# biblioteca estándar de C (como printf) en el código de ensamblador.

# 1. Verificar que se ha pasado un archivo como argumento.
if [ -z "$1" ]; then
    echo "Error: Debes proporcionar la ruta a un archivo .s"
    echo "Uso: $0 <archivo.s>"
    exit 1
fi

ASM_FILE=$1
BASE_NAME=${ASM_FILE%.s}

# 2. Ensamblar: convertir el código ensamblador (.s) a un archivo objeto (.o).
echo "Ensamblando '$ASM_FILE'..."
aarch64-linux-gnu-as -o ${BASE_NAME}.o $ASM_FILE

# 3. Enlazar: crear el ejecutable a partir del archivo objeto.
#    Usamos gcc con -static para que las bibliotecas se incluyan en el
#    ejecutable, facilitando su ejecución en qemu-user.
echo "Enlazando '${BASE_NAME}.o' con gcc..."
aarch64-linux-gnu-gcc -static -o build/$BASE_NAME ${BASE_NAME}.o

# 4. Ejecutar el programa con QEMU.
echo "Ejecutando '$BASE_NAME' con QEMU..."
echo "--- Salida del programa ---"
qemu-aarch64 build/$BASE_NAME
