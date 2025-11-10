#!/bin/bash

# Compilar el código en ensamblador
aarch64-linux-gnu-as -o DelayArqui.o DelayArqui.s

# Enlazar el archivo objeto para crear el ejecutable
aarch64-linux-gnu-ld -o DelayArqui DelayArqui.o

# Ejecutar el programa en QEMU
qemu-aarch64 DelayArqui