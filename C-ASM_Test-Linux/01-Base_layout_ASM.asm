global main
extern prinf, scanf         ; we set the parameters here (much like the #include | import) that will be used in our main

section .text               ; we have multiple section need to write in asm - .text | .data | symbol | .bss - here we set the main for our .text
main:
                            ; 1st we need to use a block to tell our process which 'prolog' to use e.g {} seen below
; this is tyhet syarting {
    push rbp                ; keep the stack aligned
    mov rbp, rsp
    sub rsp, 16             ; // must be 16 byte increments to maintain


; // code block here == body of the int main() block of code in the Code.cpp program


; this is the ending }
    add rsp, 16
    leave                   ; mov rsp, rbp,  pop rbp    // this is moving the rbp back into the rsp and then poping the rbp back value back into base pointer
    ret                     ; then return