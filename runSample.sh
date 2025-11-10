#!/bin/bash

# Pasar parametro de ruta de archivo ensamblador

ASM_FILE=$1

# Compilar el código en ensamblador
aarch64-linux-gnu-as -o ${ASM_FILE%.s}.o $ASM_FILE

# Enlazar el archivo objeto para crear el ejecutable
aarch64-linux-gnu-ld -o ${ASM_FILE%.s} ${ASM_FILE%.s}.o

# Ejecutar el programa en QEMU
qemu-aarch64 ${ASM_FILE%.s}