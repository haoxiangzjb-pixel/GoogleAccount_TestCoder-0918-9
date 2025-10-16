section .data
    hello db 'Hello', 0xA  ; String with newline character
    hello_len equ $ - hello ; Length of the string

section .text
    global _start

_start:
    ; Write system call
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout file descriptor
    mov ecx, hello      ; message to write
    mov edx, hello_len  ; length of message
    int 0x80            ; call kernel

    ; Exit system call
    mov eax, 1          ; sys_exit
    mov ebx, 0          ; exit status
    int 0x80            ; call kernel