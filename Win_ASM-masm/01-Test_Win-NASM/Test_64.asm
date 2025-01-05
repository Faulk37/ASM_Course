; Tesing the 32 byte shadow interrupt hook for Windows USED BEFORE AND AFTER THE CALL   
; make the file exe with                == nasm -f win64 Test_64.asm && gcc Test_64.obj && a


        global  main
        extern  puts                                    ; INTELL allows the global directive outside of the .text block (linux - must be inside)

section .text

main:

        sub     rsp, 28h                                ; Reserve the shadow space (the 32 byte padding or intereupt needed for windows)
        mov     rcx, message                            ; 1st args is the addr pf the message variable
        call    puts                                    ; call (puts)
        add     rsp, 28h                                ; Remove the shadow space (make sure to always remove after the call)
        ret                                             ; return

message:

    db      'Hello World!', 0