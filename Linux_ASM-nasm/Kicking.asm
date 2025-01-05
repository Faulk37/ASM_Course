; Based on the NASM and compiled with gcc on linux to test and debug with gdb
; DataBytes in NASM are db (8bit), dw (16 bit), dd (32bit dword), ddq/do (64bit quad), dq (double-quad)
; Push will push the value to the top of the memory stack each time - rsp will always point to the top of the stack sub 4 bytes to make room for the var).
; Pop will pull the top of the stack from memory into the register (adding 4 bytes back to the memory)
; 4 bytes for 32bit reg

section .data

    msg db "Hello, World!", 10, 0                       ; Byte (db=8 bit) store the string in msg, while using the AMD (Linux) stack codes (10 = NL, 0=exit)
    msg_len equ $-msg-1                                 ; here we create a a var to measure the length of our (db)msg and then minus 1

    msg2 db "Kicking the tires!!!", 10 ,0               ; DataByte or size stated again for our string, new line and exit code given
    msg2_len equ $-msg2-1                               ; equ = equates to and is use with formulars for len etc

    radius dq 357                                       ; Double (dq=double) size allocation for our var sum
    pi dq 3.14                                          ; we tell the stack to expect no more than 128bit (double) memory size
    
section .bss                                            ; .bss is for size and memory allocation etc - this would be the shadow space on INTEL output

section .text

    global main                                         ; must be within the .text block when create exec file with GCC

main:

    push    rbp                                         ; func prologue - prep the stack (push will -4, then push to the top of the stack == RAM)
    mov     rbp, rsp                                    ; func prologue - move in to register from the RAM location rsp will point too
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
    pop     rbp                                         ; func epilogue - pop (relocate instruction and increase stack size +4 == puts the original from RAM back into the reg)
    mov     rax, 60                                     ; 60 = exit code
    mov     rdi, 0                                      ; success exit code | return
    syscall