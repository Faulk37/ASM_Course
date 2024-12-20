global main
extern prinf, scanf

section .text 
main:

    push rbp
    mov rbp, rsp
    sub rsp, 16

; printf

    xor eax, eax 
    lea rdi, [msg]
    call printf

; scanf

    mov eax, 0 
    lea rdi, [format]
    lea rsi [number] 
    call scanf

; i=0 for the do Looping

move DWORD      [rbp-4  ],0                 ; our local varibale i (i=0 at this point)

loop:                                       ; set our loop block with the loop keyword

    mov edx, [number]                   ; move the number var into the edx reg
    mov rsi, [rbp -4]                   ; move the i var into the rsi reg
    lea rdi, [meg2]                     ; leave the rdi value to the display for the user 
    xor eax, eax                        ; zero out the eax reg
    call printf                         ; call the printf to display

    mov ecx, DWORD [number]             ; move the number value to the ecx reg
    add DWORD [rbp -4], 1               ; and then increment that vaule by 1 each pass

    cmp [rbp - 4] , ecx                     ; compare i [rbp - 4] with ecx [number]
    jle loop                                ; jump back to the start - if i is less than the number held in ecx

; this is the ending }
    add rsp, 16
    leave
    ret

section .data  

    msg: db "Enter a number: ",0
    msg2: db "Looping %d of %d\n",10,0
    format: db "%d",0

section .bss

    number resb 4
