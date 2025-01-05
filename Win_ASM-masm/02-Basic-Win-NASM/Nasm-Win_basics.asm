; masm course

section .data                               ; .data is used to store our variables and string values

    hello db 'Hello world!', 0              ; Null-terminated string (we reset with the 0 or end) - var data-bytes 'string' exit

section .text

    global main                           ; .text is for our src code - global is for the enrty point for our program


main:

    ; Write message to stdout (file descriptor 1)

    mov     rax, 1              ; syscall number for sys_write (1)
    mov     rdi, 1              ; file descriptor 1 (stdout)
    mov     rsi, hello          ; point to the string to write (our variable)
    mov     rdx, 12             ; length of our string (starting at 1 NOT 0)
    syscall                     ; Invoke the system call 

    ; exit the program   

    mov     rax, 60             ; syscall number for sys_exit
    xor     rdi, rdi            ; return code 0 (0 out the reg)
    syscall                     ; invoke the system call