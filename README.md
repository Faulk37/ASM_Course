# ASM_Course
ASM coding for Linux and Windows using reverse engineering of C++ where possible.
Using the NASM syntax for both the the Linux env ELF and Windows env PE.
There are differnce with CPU instructions and syscall between the 2 AMD and INTELL CPU's
However, NASM can create the files needed for the .asm to .exe - just with diffence instructions sets

# Building the executable
We can build th executable using nasm -fwin64/elf64 -g file.asm and then gcc -o file.o 
Or if this outputs error on windows use - nasm -fwin64 file.exe - then gcc file.obj -o file.exe
