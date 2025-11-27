; Executable name : crt0
; Author : Paschal Ahanmisi
; Date : 22-Dec-2024
; Purpose : Fun project to create a startup libary from scratch

SECTION .bss ; this section contains uninitialized data
section .data ; this section contains the initialized data 
SECTION .text ; this section contains the code 
    global _start ; for linker to find the entry point of the file 
    extern main ; Declare taht main is defined in an external file 

_start : 
    call main

    ; Exit the program calling the system exit call 
    mov rdi , rax ; Move main return value (rax) to exit argument rdi 
    mov rax, 0x3C; set syscall value to 60 for sys_exit 
    syscall ; make system call to os