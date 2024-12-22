; Win32 program to print hello world    -   Testing the use of the order of the sections and the 28h hook (16 byte alignment)

    global main                ; Declare the mian() method
    extern printf              ; link to external library

    section .data

    message: db 'Hello World!', 0

    section .text
    
    main:                          ; create our entry point (void main())
        
        sub     rsp, 28h
        mov     rcx, message          ; save the var to the stack
        call    printf                ; call the 1st vaule of the stack | we can use either the puts or printf func calls (both tests seem to work fine)
        add     rsp, 28h
        ret                         ; return
        