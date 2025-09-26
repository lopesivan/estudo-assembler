# hello_world.s - Sintaxe AT&T para GAS (GNU Assembler)

.section .data                     # Section declaration
    hello: .ascii "Hello, world!\n"  # String sem null terminator
    hello_len = . - hello          # Comprimento da string

.section .text                     # Code section begins here
    .global _start                 # Linker needs this to know where to start

_start:                            # Start of our program
    # sys_write system call (64-bit)
    movq $1, %rax                  # System call number for sys_write (64-bit)
    movq $1, %rdi                  # File descriptor 1 is stdout
    movq $hello, %rsi              # Message to write
    movq $hello_len, %rdx          # Message length
    syscall                        # Call kernel (64-bit)

    # sys_exit system call  
    movq $60, %rax                 # System call number for sys_exit (64-bit)
    xorq %rdi, %rdi                # Exit status
    syscall                        # Call kernel (64-bit)
