# Makefile for ASM code

03-Base_layout_ASM: 03-Base_layout_ASM.o
    gcc -o 03-Base_layout_ASM 03-Base_layout_ASM.o

03-Base_layout_ASM: 03-Base_layout_ASM.asm
    nasm -f elf64 03-Base_layout_ASM.asm -l 03-Base_layout_ASM.lst