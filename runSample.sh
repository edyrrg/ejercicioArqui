#!/bin/bash

# Pasar parametro de ruta de archivo ensamblador

if [ -z "$1" ]; then
    echo "Error: Debes proporcionar la ruta a un archivo .s"
    echo "Uso: $0 <archivo.s>"
    exit 1
fi

ASM_FILE=$1

# Compilar el código en ensamblador
aarch64-linux-gnu-as -o ${ASM_FILE%.s}.o $ASM_FILE

# Enlazar el archivo objeto para crear el ejecutable
aarch64-linux-gnu-ld -o build/${ASM_FILE%.s} ${ASM_FILE%.s}.o

# Ejecutar el programa en QEMU
qemu-aarch64 build/${ASM_FILE%.s}