section .data                      ; Section declaration
    hello db 'Hello, world!',0     ; Null-terminated string to be printed

section .text                      ; Code section begins here
    global _start                  ; Linker needs this to know where to start

_start:                            ; CORRIGIDO: era '*start:' agora é '_start:'
    mov eax,4                      ; Specify sys_write system call
    mov ebx,1                      ; Specify file descriptor 1 is stdout
    mov ecx,hello                  ; Pass offset of string to print
    mov edx,13                     ; String length
    int 0x80                       ; Call kernel
    mov eax,1                      ; Specify sys_exit system call
    xor ebx,ebx                    ; Exit code is 0
    int 0x80                       ; Call kernel
