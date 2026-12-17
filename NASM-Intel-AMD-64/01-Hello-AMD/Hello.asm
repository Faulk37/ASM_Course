; NASM test script to test NASM on Windows using gcc and make and to test the NASM highlighter

section .data

    msg db 'Hello, World', 0           ; Null-terminated string (0)

section .text

    global _start

_start:

    ; write 'Hello World' to the stdout (file descriptor 1)
    mov     rax, 1                      ; syscall number for sys_write
    mov     rdi, 1                      ; file descriptor for (stdout)
    mov     rsi, msg                    ; pointer to our string varibale in .data
    mov     rdx, 13                     ; the length of the string in bytes == number of charactors + any null terminators/r etc... (so 12+1 == 13 bytes)
    syscall

    ; exit the program
    mov     rax, 60                     ; 60 is the exit call for the kernel
    xor     rdi, rdi                    ; we use xor on rdi, against itself here to 0000 outt the register (much quicker)
    syscall

