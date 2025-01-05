; nasm syntax used from the linux AMD syscall funcions (1==exit, 10 == \n, 60 ==exit) etc.
; This will stil build with gcc and nasm but will not run on INTELL CPU as instructed
; We must use the i386 intell syntax and not use the syscall codes!

section .data                               ; .data is used to store our variables and string values

    hello db 'Hello world!', 0              ; Null-terminated string (we reset with the 0 or end) - var data-bytes 'string' exit

section .text

    global main                           ; .text is for our src code - global is for the enrty point for our program


main:

    ; Write message to stdout (file descriptor 1)

    ;sub     rsp, 28h           ; even calling and reserving the shadow space with AMD WILL NOT WORK!!!!!
    mov     rax, 1              ; syscall number for sys_write (1)
    mov     rdi, 1              ; file descriptor 1 (stdout)
    mov     rsi, hello          ; point to the string to write (our variable)
    mov     rdx, 12             ; length of our string (starting at 1 NOT 0)
    syscall                     ; Invoke the system call 
    ;add     rsp, 28h

    ; exit the program   

    mov     rax, 60             ; syscall number for sys_exit
    xor     rdi, rdi            ; return code 0 (0 out the reg)
    syscall                     ; invoke the system call