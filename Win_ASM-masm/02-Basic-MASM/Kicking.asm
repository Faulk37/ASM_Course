; Based on the NASM and compiled with gcc on linux to test and debug with gdb
; DataBytes in NASM are db (8bit), dw (16 bit), dd (32bit), ddq/do (64bit), dq (double-quard)

section .data

    msg db "Hello, World!", 10, 0                       ; Byte (db=8 bit) store the string in msg, while using the AMD (Linux) stack codes (10 = NL, 0=exit)
    msg_len equ $-msg-1                                 ; here we create a a var to measure the length of our (db)msg and then minus 1

    msg2 db "Kicking the tires!!!", 10 ,0               ; DataByte or size stated again for our string, new line and exit code given
    msg2_len equ $-msg2-1                               ; equ = equates to and is use with formulars for len etc

    radius dq 357                                       ; Double (dq=double) size allocation for our var sum
    pi dq 3.14                                          ; we tell the stack to expect no more than 128bit (double) memory size
    
section .bss                                            ; .bss is for size and memory allocation etc - this would be the shadow space on INTEL output

section .text

    global main

main:

    push    rbp                                         ; func prologue - prep the stack
    mov     rbp, rsp                                    ; func prologue - move in to register
    mov     rax, 1                                      ; 1 = Write
    mov     rdi, 1                                      ; 1 = to stdOut
    mov     rsi, msg                                    ; string to display - moves our message into register
    mov     rdx, msg_len                                ; length of string  - reservse space for the message on the stack
    syscall                                             ; display the string - This is the reg order needed to call our variable to stdout (we need this for each var)

    mov     rax, 1
    mov     rdi, 1
    mov     rsi, msg2
    mov     rdx, msg2_len
    syscall

    mov     rsp, rbp                                    ; func epilogue - move rdp back into rsp
    pop     rbp                                         ; func epilogue - pop (relocate instruction and decrease stack size)
    mov     rax, 60                                     ; 60 = exit code
    mov     rdi, 0                                      ; success exit code | return
    syscall