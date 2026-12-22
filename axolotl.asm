; Linux x86-64
; nasm -f elf64 axolotl.asm -o axolotl.o && ld axolotl.o -o axolotl && ./axolotl

section .data
    msg db "Axolotl!", 10
    len equ $ - msg

section .text
    global _start

_start:
    mov rax, 1      ; write
    mov rdi, 1      ; stdout
    mov rsi, msg
    mov rdx, len
    syscall

    mov rax, 60     ; exit
    xor rdi, rdi
    syscall
