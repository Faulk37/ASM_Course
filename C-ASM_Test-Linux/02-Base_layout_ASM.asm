global main
extern prinf, scanf

section .text 
main:

    push rbp
    mov rbp, rsp
    sub rsp, 16



; body (the code block inbetween the {} - below is the block for the printf)

    xor eax, eax                   ; // This will ZERO out th eax reg - must do this before our call printf
    lea rdi, [msg]                 ; load param - 1st parameter is stored in rdi (2nd in rsi - 3rd in rdx 4th in rcx)
    call printf

; body for our scanf

    mov eax, 0                      ; clear all args in the XMM registries
    lea rdi, [format]               ; load 1st string
    lea rsi [number]                ; load 2nd - set storage address of x
    call scanf



; this is the ending }
    add rsp, 16
    leave
    ret

section .data                   ; // this is where we set the gobal varibles set inour Code.cpp porgram (char* meg's etc)

    msg: db "Enter a number: ",0
    msg2: db "Looping %d of %d\n",10,0
    format: db "%d",0

section .bss

    number resb 4               ; // this registry will hold the user's value entered